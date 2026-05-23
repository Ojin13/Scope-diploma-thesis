import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/app_router.dart';
import 'package:scope/app/services/app_badge_service.dart';
import 'package:scope/app/services/connectivity/connectivity_bloc.dart';
import 'package:scope/app/services/version_check_service.dart';
import 'package:scope/app/start.dart';
import 'package:scope/app/sync/sync_service.dart';
import 'package:scope/app/ui/modals/soft_update_dialog.dart';
import 'package:scope/features/achievements/presentation/global_bloc/achievement_bloc.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/checklist/presentation/global_bloc/checklist_bloc.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/habits/presentation/global_bloc/custom_habit_unit_bloc.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_timer/habit_timer_bloc.dart';
import 'package:scope/features/habits/presentation/pages/habit_list_page/bloc/habit_timeline_bloc.dart';
import 'package:scope/features/leaderboard/presentation/global_bloc/user_rank_cubit.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope/features/timeline/presentation/global_bloc/timeline_bloc.dart';
import 'package:scope/features/whats_new/presentation/pages/whats_new_page/bloc/whats_new_bloc.dart';
import 'package:scope_core/constants/global_keys.dart';
import 'package:scope_core/l10n/l10n.dart';
import 'package:scope_core/layers/domain/models/version_check/version_check_result.dart';
import 'package:scope_design/theme/app_theme.dart';

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});
  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  late final AppLifecycleListener _lifecycleListener;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: _onResume,
      onInactive: _onInactive,
      onHide: _onHide,
      onShow: _onShow,
      onPause: _onPause,
      onRestart: _onRestart,
      onDetach: _onDetach,
      onExitRequested: _onExitRequested,
    );

    _showSoftUpdateIfNeeded();
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    super.dispose();
  }

  void _onResume() {
    AppBadgeService.clearBadge();
    getIt<VersionCheckService>().recheckForForceUpdate();
    getIt<SyncService>().performSync();
  }

  void _onInactive() {
    // App is inactive (e.g., phone call, system dialog)
  }

  void _onHide() {
    // App is hidden but still in memory
  }

  void _onShow() {
    // App is shown again
  }

  void _onPause() {
    // App is paused (going to background)
  }

  void _onRestart() {
    // App is restarting
  }

  void _onDetach() {
    // App is detaching (closing) - proper cleanup time
    AppStart.shutdown();
  }

  Future<AppExitResponse> _onExitRequested() async {
    // System is requesting to exit - allow it and clean up
    AppStart.shutdown();
    return AppExitResponse.exit;
  }

  void _showSoftUpdateIfNeeded() {
    final result = getIt<VersionCheckService>().versionCheckResult;
    if (result != null && result.requirement == UpdateRequirement.softUpdate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        SoftUpdateDialog.show(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<AuthBloc>()),
        BlocProvider.value(value: getIt<HabitBloc>()),
        BlocProvider.value(value: getIt<HabitTimerBloc>()),
        BlocProvider.value(value: getIt<HabitTimelineBloc>()),
        BlocProvider.value(value: getIt<SettingsBloc>()),
        BlocProvider.value(value: getIt<TimelineBloc>()),
        BlocProvider.value(value: getIt<TasksBloc>()),
        BlocProvider.value(value: getIt<GoalBloc>()),
        BlocProvider.value(value: getIt<CustomHabitUnitBloc>()),
        BlocProvider.value(value: getIt<ConnectivityBloc>()),
        BlocProvider.value(value: getIt<ProjectBloc>()),
        BlocProvider.value(value: getIt<ChecklistBloc>()),
        BlocProvider.value(value: getIt<AchievementBloc>()),
        BlocProvider.value(value: getIt<UserRankCubit>()),
        BlocProvider.value(value: getIt<WhatsNewBloc>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AuthBloc, AuthBlocState>(
            listenWhen: (previous, current) =>
                previous.encryptionKeyStatus != EncryptionKeyStatus.ready &&
                current.encryptionKeyStatus == EncryptionKeyStatus.ready,
            listener: (context, state) {
              // Retry checklist seeding now that the user is authenticated.
              // This handles the case where ChecklistBloc was created during DI
              // before the user logged in.
              context.read<ChecklistBloc>().add(
                const ChecklistBlocEvent.retrySeeding(),
              );
            },
          ),
          BlocListener<ConnectivityBloc, ConnectivityBlocState>(
            listenWhen: (previous, current) =>
                !previous.isConnected && current.isConnected,
            listener: (context, state) {
              getIt<SyncService>().performSync();
            },
          ),
        ],
        child: BlocBuilder<SettingsBloc, SettingsBlocState>(
          builder: (context, state) {
            return _buildMaterialApp(state.settings.themeMode);
          },
        ),
      ),
    );
  }

  Widget _buildMaterialApp(ThemeMode themeMode) {
    return MaterialApp.router(
      title: 'Scope',
      routerConfig: AppRouter.routerConfig,
      scaffoldMessengerKey: scaffoldMessengerKey,
      themeMode: themeMode,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
