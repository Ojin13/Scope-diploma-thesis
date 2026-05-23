// Run:
// 'flutter packages pub run build_runner build'
// to generate the injectable.config.dart file.
// or:
// 'flutter packages pub run build_runner watch'
// to watch for changes and regenerate automatically.

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/di/injectable.config.dart';
import 'package:scope/app/services/user_event_service.dart';
import 'package:scope/app/sync/adapters/sync_adapter.dart';
import 'package:scope/app/sync/adapters/sync_adapters.dart';
import 'package:scope/app/sync/cleanup_ephemeral_entities_usecase.dart';
import 'package:scope/app/sync/helpers/local_repositories_factory.dart';
import 'package:scope/app/sync/sync_service.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_local_habits_from_premade_habits_usecase.dart';
import 'package:scope/features/habits/domain/usecases/refresh_user_real_life_stats_usecase.dart';
import 'package:scope_core/layers/data/remote/interceptors/sync_interceptor.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/performance/performance_service.dart';
import 'package:scope_core/services/settings_service.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(
  externalPackageModulesBefore: [ExternalModule(ScopeCorePackageModule)],
)
Future<void> configureDependencies() async {
  // Register external dependencies before initialization
  _registerExternalDependencies();

  await getIt.init();

  // Register SyncService and inject it into repositories
  _initializeSyncService();
}

void _registerExternalDependencies() {
  // Register Firebase instances to DI
  getIt
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<FirebaseAppCheck>(
      () => FirebaseAppCheck.instance,
    )
    ..registerLazySingleton<FirebaseRemoteConfig>(
      () => FirebaseRemoteConfig.instance,
    );
}

void _initializeSyncService() {
  final encryptionService = getIt<EncryptionService>();
  final secureStorageRepository = getIt<SecureStorageRepository>();
  final syncAdapters = _buildSyncAdapters();

  // TODO(dev): Try to refactor this to make it compatible with injectable
  getIt.registerLazySingleton<SyncService>(
    () => SyncService(
      localDataSources: LocalRepositoriesFactory.customLocalRepositories,
      remoteDataSource: getIt<RemoteDbDataSource>(),
      settingsService: getIt<SettingsService>(),
      settingsRepository: getIt<SettingsRepository>(),
      database: getIt<AppDatabase>(),
      encryptionService: encryptionService,
      secureStorageRepository: secureStorageRepository,
      userEventService: getIt<UserEventService>(),
      updateLocalHabitsFromPremadeHabitsUseCase:
          getIt<UpdateLocalHabitsFromPremadeHabitsUseCase>(),
      refreshUserRealLifeStatsUseCase: getIt<RefreshUserRealLifeStatsUseCase>(),
      performanceService: getIt<PerformanceService>(),
      authRepository: getIt<AuthRepository>(),
      userRepository: getIt<UserRepository>(),
      crashlyticsService: getIt<CrashlyticsService>(),
      syncAdapters: syncAdapters,
      cleanupEphemeralEntitiesUseCase: getIt<CleanupEphemeralEntitiesUseCase>(),
    ),
  );

  // Setup SyncInterceptor to call performSync
  getIt<SyncInterceptor>().performSyncFunction = () async {
    await getIt<SyncService>().performSync();
  };

  // Wire remote reset detection: sync/events 409 RESET_REQUIRED dispatches
  // the auth event that runs the local reset flow. The sync 409 body
  // carries the server's current `User.ResetAt` - passed through so the
  // handler can adopt it into the local user row (events path passes
  // null; post-reset sync picks up the authoritative value).
  getIt<SyncService>().onResetRequired = (serverResetAtUtc) {
    getIt<AuthBloc>().add(
      AuthBlocEvent.remoteResetDetected(serverResetAtUtc: serverResetAtUtc),
    );
  };

  // Wire remote account deletion detection: sync/events 409 ACCOUNT_DELETED
  // dispatches the auth event that runs a full sign-out.
  getIt<SyncService>().onAccountDeleted = () {
    getIt<AuthBloc>().add(const AuthBlocEvent.accountDeletedRemotely());
  };
}

// One per synced entity type.
List<SyncAdapter> _buildSyncAdapters() {
  return [
    TaskSyncAdapter(),
    TimePeriodSyncAdapter(),
    HabitUnitSyncAdapter(),
    HabitSyncAdapter(),
    HabitIntervalSyncAdapter(),
    HabitCompletionLogSyncAdapter(),
    HabitCompletionProjectionSyncAdapter(),
    SoldierSyncAdapter(),
    JournalEntrySyncAdapter(),
    GoalSyncAdapter(),
    GoalHabitConnectorSyncAdapter(),
    TaskGoalConnectorSyncAdapter(),
    ProjectSyncAdapter(),
    PremadeHabitSyncAdapter(),
    PremadeGoalSyncAdapter(),
    PremadeTaskSyncAdapter(),
    PremadeGoalHabitConnectorSyncAdapter(),
    PremadeInfocardSyncAdapter(),
    InfocardSyncAdapter(),
    GuidedJournalQuestionSetSyncAdapter(),
    PremadeGoalGuidedJournalSyncAdapter(),
    ChecklistItemSyncAdapter(),
    UserAchievementSyncAdapter(),
    UserSyncAdapter(),
    ItemInstanceSyncAdapter(),
    EquippedItemSyncAdapter(),
    PremadeMonsterSyncAdapter(),
    PremadeDungeonSyncAdapter(),
    PremadeDungeonEncounterSyncAdapter(),
    PremadeDungeonMonsterSyncAdapter(),
    DailyShopItemSyncAdapter(),
    WishlistItemSyncAdapter(),
    InventorySyncAdapter(),
    AdventureQuestSyncAdapter(),
    AdventureQuestMonsterSyncAdapter(),
    ArenaFightSyncAdapter(),
    DungeonFightSyncAdapter(),
    PremadeDungeonRequiredHabitSyncAdapter(),
  ];
}
