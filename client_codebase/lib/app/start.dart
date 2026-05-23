import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_performance/firebase_performance.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:scope/app/app.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/app_router.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/app_badge_service.dart';
import 'package:scope/app/services/connectivity/connectivity_bloc.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/services/version_check_service.dart';
import 'package:scope/app/sync/cleanup_ephemeral_entities_usecase.dart';
import 'package:scope/app/sync/sync_service.dart';
import 'package:scope/app/ui/loading_splash.dart';
import 'package:scope/features/achievements/presentation/global_bloc/achievement_bloc.dart';
import 'package:scope/features/adventure_board/domain/usecases/notification/schedule_quest_notification_usecase.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/checklist/presentation/global_bloc/checklist_bloc.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_reminder_constants.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope/features/habits/domain/usecases/notification/schedule_habit_reminder_usecase.dart';
import 'package:scope/features/habits/presentation/global_bloc/custom_habit_unit_bloc.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_timer/habit_timer_bloc.dart';
import 'package:scope/features/habits/presentation/pages/habit_list_page/bloc/habit_timeline_bloc.dart';
import 'package:scope/features/habits/presentation/services/habit_timer_service.dart';
import 'package:scope/features/key_transfer/presentation/bloc/key_transfer_bloc.dart';
import 'package:scope/features/leaderboard/presentation/global_bloc/user_rank_cubit.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope/features/timeline/presentation/global_bloc/timeline_bloc.dart';
import 'package:scope_core/layers/data/repository/remote_config/remote_config_initializer.dart';
import 'package:scope_core/layers/domain/usecases/settings/initialize_app_settings_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// App initialization, shutdown, and reset.
class AppStart {
  AppStart._();

  static Timer? _syncTimer;

  static Future<void> initialize() async {
    await dotenv.load();
    await LoggerService.initFileLogging();

    // Skip App Check in debug to avoid per-emulator token registration.
    if (!kDebugMode) {
      await FirebaseAppCheck.instance.activate(
        providerApple: const AppleAppAttestWithDeviceCheckFallbackProvider(),
      );
    }

    await _disableFirebaseTrackingInDebug();
    await GoogleSignIn.instance.initialize();

    // Fetch Remote Config before DI so SettingsBloc reads populated values.
    // Falls back to setDefaults() if fetch fails.
    final remoteConfig = FirebaseRemoteConfig.instance;
    await RemoteConfigInitializer.ensureInitialized(remoteConfig);
    try {
      await remoteConfig.fetchAndActivate();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to fetch Remote Config during startup, using defaults',
        e,
        stackTrace,
      );
    }

    await configureDependencies();
    await _initializePostDI();

    // Run before the first sync so an offline-recovered device can't
    // resurface ghost rows the backend already purged.
    await getIt<CleanupEphemeralEntitiesUseCase>()(NoParams());

    // Immediate sync so cold start doesn't wait 20s for the first tick.
    // performSync() guards anonymous/no-key internally.
    _startSyncTimer();
    unawaited(getIt<SyncService>().performSync());
  }

  // Full app reset: splash, teardown, rebuild, relaunch. Called from AuthBloc
  // on logout and account deletion.
  //
  // triggerImmediateSync fires a sync right after the timer restarts (skips
  // the 20s wait). Use for flows where the user stays authed on an empty DB
  // (remote reset).
  //
  // skipDatabaseReset skips database.resetToDefaults() in step 6. Use for
  // account-reset flows where SessionCleanupService has already done an
  // identity-preserving wipe - a full wipe would destroy the preserved user.
  static Future<void> reInitializeApp({
    String? successMessage,
    bool triggerImmediateSync = false,
    bool skipDatabaseReset = false,
  }) async {
    try {
      runApp(const LoadingSplash());

      // Dispose router first. Its refreshListenable subscribes to Firebase's
      // authStateChanges (which survives DI reset), so leaving it alive lets
      // a stale redirect run against half-initialized DI and bounce sign-out
      // to OnboardingRoute.
      AppRouter.routerConfig.dispose();

      await getIt<HabitTimerService>().resetAll();
      await Future.wait([
        getIt<AuthBloc>().close(),
        getIt<HabitBloc>().close(),
        getIt<HabitTimerBloc>().close(),
        getIt<HabitTimelineBloc>().close(),
        getIt<SettingsBloc>().close(),
        getIt<TimelineBloc>().close(),
        getIt<TasksBloc>().close(),
        getIt<GoalBloc>().close(),
        getIt<CustomHabitUnitBloc>().close(),
        getIt<ConnectivityBloc>().close(),
        getIt<ProjectBloc>().close(),
        getIt<AchievementBloc>().close(),
        getIt<ChecklistBloc>().close(),
        getIt<UserRankCubit>().close(),
      ]);
      if (getIt.isRegistered<KeyTransferBloc>()) {
        await getIt<KeyTransferBloc>().close();
      }

      await getIt<NotificationRepository>().cancelAllNotifications();
      await AppBadgeService.clearBadge();

      shutdown();

      // Account-reset flows pass skipDatabaseReset=true because
      // SessionCleanupService already did an identity-preserving wipe.
      final database = getIt<AppDatabase>();
      if (!skipDatabaseReset) {
        await database.resetToDefaults();
      }

      // Persists to SharedPreferences, unlike SettingsService.resetLastSyncTime.
      await getIt<SyncService>().resetLastSyncTime();

      // Stash so DatabaseModule reuses it instead of opening a new connection.
      AppDatabase.preserveForReset(database);

      await getIt.reset();

      await Future.wait([
        configureDependencies(),
        // Minimum splash duration to avoid a jarring flash.
        Future<void>.delayed(const Duration(milliseconds: 400)),
      ]);

      // Must complete before createRouter so the new router's first redirect
      // sees the real hasCompletedOnboarding, not the seeded default.
      await _initializePostDI();

      _startSyncTimer();

      if (triggerImmediateSync) {
        unawaited(getIt<SyncService>().performSync());
      }

      AppRouter.createRouter();

      runApp(const AppRoot());

      if (successMessage != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          try {
            getIt<SnackBarService>().showSnackBar(
              message: successMessage,
              type: SnackBarType.success,
            );
          } on Exception catch (_) {}
        });
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'AppStart: Failed to reinitialize app',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  // Call on app shutdown or during reset.
  static void shutdown() {
    try {
      _syncTimer?.cancel();
      _syncTimer = null;

      getIt<AnalyticsService>().dispose();
      getIt<CrashlyticsService>().dispose();
      getIt<VersionCheckService>().dispose();
    } on Exception catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'AppStart: Failed to shutdown cleanly',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  // Periodic background sync every 20 seconds.
  static void _startSyncTimer() {
    _syncTimer?.cancel();
    _syncTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      getIt<SyncService>().performSync();
    });
  }

  static Future<void> _initializePostDI() async {
    // Settings first so analytics sees the loaded consent.
    await getIt<InitializeAppSettingsUseCase>()(NoParams());

    // Used only for version check - Firebase SDKs auto-collect the rest.
    final packageInfo = await PackageInfo.fromPlatform();

    // Only environment needs passing - Firebase SDKs auto-collect the rest.
    const config = AnalyticsConfig(
      environment: kDebugMode ? 'debug' : 'production',
    );

    await initializeAnalytics(config);
    await initializeCrashlytics(config);
    await initializeVersionCheck(packageInfo);
    await _initializeNotifications();
  }

  static Future<void> initializeVersionCheck(PackageInfo packageInfo) async {
    final versionCheckService = getIt<VersionCheckService>();
    await versionCheckService.checkVersion(
      version: packageInfo.version,
      buildNumber: packageInfo.buildNumber,
    );
    versionCheckService.startListening();
  }

  static Future<void> _disableFirebaseTrackingInDebug() async {
    if (kDebugMode) {
      await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(false);
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false);
      await FirebasePerformance.instance.setPerformanceCollectionEnabled(false);
    }
  }

  static Future<void> initializeAnalytics(AnalyticsConfig config) async {
    await getIt<AnalyticsService>().initialize(config);
  }

  static Future<void> _initializeNotifications() async {
    try {
      await AppBadgeService.clearBadge();

      final notificationRepository = getIt<NotificationRepository>();
      await notificationRepository.initialize(
        onNotificationTap: (payload) {
          if (payload == questReadyNotificationPayload) {
            AppRouter.routerConfig.go(
              const AdventureBoardRoute().location,
            );
          } else if (payload == habitReminderPayload ||
              payload == perHabitConsolidatedPayload) {
            AppRouter.routerConfig.go(
              const HabitListRoute().location,
            );
          } else if (payload != null &&
              payload.startsWith(perHabitReminderPayloadPrefix)) {
            final habitId = payload.substring(
              perHabitReminderPayloadPrefix.length,
            );
            AppRouter.routerConfig.go(
              HabitDetailRoute(habitId: habitId).location,
            );
          } else if (payload == retrospectionConsolidatedPayload ||
              payload == premadeJournalConsolidatedPayload) {
            AppRouter.routerConfig.go(
              const GoalListRoute().location,
            );
          } else if (payload != null &&
              payload.startsWith(retrospectionReminderPayloadPrefix)) {
            final goalId = payload.substring(
              retrospectionReminderPayloadPrefix.length,
            );
            AppRouter.routerConfig.go(
              GoalDetailRoute(goalId: goalId).location,
            );
          } else if (payload != null &&
              payload.startsWith(premadeJournalReminderPayloadPrefix)) {
            final goalId = payload.substring(
              premadeJournalReminderPayloadPrefix.length,
            );
            AppRouter.routerConfig.go(
              GoalDetailRoute(goalId: goalId).location,
            );
          }
        },
      );

      // Cold-start launch from a notification.
      final launchPayload = await notificationRepository
          .getAppLaunchNotificationPayload();
      if (launchPayload == questReadyNotificationPayload) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          AppRouter.routerConfig.go(
            const AdventureBoardRoute().location,
          );
        });
      } else if (launchPayload == habitReminderPayload ||
          launchPayload == perHabitConsolidatedPayload) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          AppRouter.routerConfig.go(
            const HabitListRoute().location,
          );
        });
      } else if (launchPayload != null &&
          launchPayload.startsWith(perHabitReminderPayloadPrefix)) {
        final habitId = launchPayload.substring(
          perHabitReminderPayloadPrefix.length,
        );
        WidgetsBinding.instance.addPostFrameCallback((_) {
          AppRouter.routerConfig.go(
            HabitDetailRoute(habitId: habitId).location,
          );
        });
      } else if (launchPayload == retrospectionConsolidatedPayload ||
          launchPayload == premadeJournalConsolidatedPayload) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          AppRouter.routerConfig.go(
            const GoalListRoute().location,
          );
        });
      } else if (launchPayload != null &&
          launchPayload.startsWith(retrospectionReminderPayloadPrefix)) {
        final goalId = launchPayload.substring(
          retrospectionReminderPayloadPrefix.length,
        );
        WidgetsBinding.instance.addPostFrameCallback((_) {
          AppRouter.routerConfig.go(
            GoalDetailRoute(goalId: goalId).location,
          );
        });
      } else if (launchPayload != null &&
          launchPayload.startsWith(premadeJournalReminderPayloadPrefix)) {
        final goalId = launchPayload.substring(
          premadeJournalReminderPayloadPrefix.length,
        );
        WidgetsBinding.instance.addPostFrameCallback((_) {
          AppRouter.routerConfig.go(
            GoalDetailRoute(goalId: goalId).location,
          );
        });
      }

      await getIt<ScheduleHabitReminderUseCase>()();
      await getIt<ReconcileHabitNotificationsUseCase>()();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'AppStart: Failed to initialize notifications',
        e,
        stackTrace,
      );
    }
  }

  static Future<void> initializeCrashlytics(AnalyticsConfig config) async {
    try {
      final crashlyticsService = getIt<CrashlyticsService>();
      await crashlyticsService.initialize();

      // environment is the only custom key - SDK auto-collects the rest.
      await crashlyticsService.setCustomKey(
        AnalyticsConstants.paramEnvironment,
        config.environment,
      );

      LoggerService.logDebug('Crashlytics initialized successfully');
    } on Exception catch (e, stackTrace) {
      // Don't send Crashlytics init failure to Crashlytics.
      LoggerService.logError(
        'Failed to initialize Crashlytics',
        e,
        stackTrace,
      );
    }
  }
}
