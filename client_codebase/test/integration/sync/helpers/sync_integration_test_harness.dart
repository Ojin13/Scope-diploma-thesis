import 'package:drift/drift.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/app/services/user_event_service.dart';
import 'package:scope/app/sync/adapters/sync_adapter.dart';
import 'package:scope/app/sync/adapters/sync_adapters.dart';
import 'package:scope/app/sync/cleanup_ephemeral_entities_usecase.dart';
import 'package:scope/app/sync/helpers/local_repositories_factory.dart';
import 'package:scope/app/sync/sync_service.dart';
import 'package:scope/features/achievements/data/data_source_factories/user_achievement_source_factory.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_monster_source_factory.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_source_factory.dart';
import 'package:scope/features/arena/data/data_source_factories/arena_fight_source_factory.dart';
import 'package:scope/features/battle/data/data_source_factories/dungeon_fight_source_factory.dart';
import 'package:scope/features/checklist/data/data_source_factories/checklist_item_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_habit_connector_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/infocard_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_guided_journal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_habit_connector_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_infocard_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_task_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/task_goal_connector_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_log_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_projection_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_interval_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_unit_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/premade_habit_source_factory.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_local_habits_from_premade_habits_usecase.dart';
import 'package:scope/features/habits/domain/usecases/refresh_user_real_life_stats_usecase.dart';
import 'package:scope/features/inventory/data/data_source_factories/equipped_item_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/inventory_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/item_instance_source_factory.dart';
import 'package:scope/features/journal/data/data_source_factories/guided_journal_question_set_source_factory.dart';
import 'package:scope/features/journal/data/data_source_factories/journal_entry_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_encounter_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_monster_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_required_habit_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_source_factory.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_monster_source_factory.dart';
import 'package:scope/features/projects/data/data_source_factories/project_source_factory.dart';
import 'package:scope/features/shop/data/data_source_factories/daily_shop_item_source_factory.dart';
import 'package:scope/features/soldiers/data/data_source_factories/soldier_source_factory.dart';
import 'package:scope/features/tasks/data/data_source_factories/task_source_factory.dart';
import 'package:scope/features/wishlist/data/data_source_factories/wishlist_item_source_factory.dart';
import 'package:scope_core/layers/data/local/daos/achievements/user_achievement_dao.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_dao.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/arena/arena_fight_dao.dart';
import 'package:scope_core/layers/data/local/daos/battle/dungeon_fight_dao.dart';
import 'package:scope_core/layers/data/local/daos/checklist/checklist_item_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_habit_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/infocard_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_guided_journal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_habit_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_infocard_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_task_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/task_goal_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_logs_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_projection_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_intervals_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_units_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/premade_habits_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/daily_shop_items_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/equipped_item_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/inventory_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/item_instances_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/wishlist_items_dao.dart';
import 'package:scope_core/layers/data/local/daos/journal/guided_journal_question_set_dao.dart';
import 'package:scope_core/layers/data/local/daos/journal/journal_entry_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_encounter_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_required_habit_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/projects/project_dao.dart';
import 'package:scope_core/layers/data/local/daos/soldiers/soldier_dao.dart';
import 'package:scope_core/layers/data/local/daos/tasks/task_dao.dart';
import 'package:scope_core/layers/data/local/daos/tasks/time_period_dao.dart';
import 'package:scope_core/layers/data/local/daos/users/user_dao.dart';
import 'package:scope_core/layers/data/local/data_source_factories/time_period_source_factory.dart';
import 'package:scope_core/layers/data/local/data_source_factories/user_source_factory.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/remote/dto/sync/request/sync_changes_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/sync/response/sync_response_dto.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/performance/performance_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../helpers/test_helpers.dart';

class MockRemoteDbDataSource extends Mock implements RemoteDbDataSource {}

class MockAuthRepository extends Mock implements AuthRepository {}

class MockSecureStorageRepository extends Mock
    implements SecureStorageRepository {}

class MockUserEventService extends Mock implements UserEventService {}

class MockUpdateLocalHabitsFromPremadeHabitsUseCase extends Mock
    implements UpdateLocalHabitsFromPremadeHabitsUseCase {}

class MockRefreshUserRealLifeStatsUseCase extends Mock
    implements RefreshUserRealLifeStatsUseCase {}

class MockPerformanceService extends Mock implements PerformanceService {}

class MockCrashlyticsService extends Mock implements CrashlyticsService {}

class MockEncryptionService extends Mock implements EncryptionService {}

class MockCleanupEphemeralEntitiesUseCase extends Mock
    implements CleanupEphemeralEntitiesUseCase {}

class MockFailingDataSource extends Mock
    implements LocalDbDataSource<BaseModel, dynamic> {}

class FakeSyncChangesRequestDto extends Fake implements SyncChangesRequestDto {}

class FakeNoParams extends Fake implements NoParams {}

// In-memory settings repository. Only lastSyncTime is exercised by sync,
// the rest return defaults so tests do not have to stub them.
class InMemorySettingsRepository implements SettingsRepository {
  DateTime _lastSyncTime = DateTime.fromMillisecondsSinceEpoch(0).toUtc();

  @override
  Future<Result<bool>> setLastSyncTime({required DateTime time}) async {
    _lastSyncTime = time;
    return const Success(true);
  }

  @override
  Future<Result<DateTime>> getLastSyncTime() async => Success(_lastSyncTime);

  @override
  Future<Result<bool>> setThemeSettings({required ThemeMode themeMode}) async =>
      const Success(true);

  @override
  Future<Result<ThemeMode>> getThemeSettings() async =>
      const Success(ThemeMode.system);

  @override
  Future<Result<bool?>> getAnalyticsConsent() async => const Success(null);

  @override
  Future<Result<bool>> setAnalyticsConsent({required bool isEnabled}) async =>
      const Success(true);

  @override
  Future<Result<bool>> getOnboardingCompleted() async => const Success(false);

  @override
  Future<Result<bool>> setOnboardingCompleted() async => const Success(true);

  @override
  Future<Result<bool>> saveOnboardingProfile({
    required String profileJson,
  }) async => const Success(true);

  @override
  Future<Result<String>> getOnboardingProfile() async => const Success('');

  @override
  Future<Result<bool>> clearOnboardingProfile() async => const Success(true);

  @override
  Future<Result<bool>> getHabitReminderEnabled() async => const Success(false);

  @override
  Future<Result<bool>> setHabitReminderEnabled({
    required bool isEnabled,
  }) async => const Success(true);

  @override
  Future<Result<int>> getHabitReminderMinuteOfDay() async => const Success(0);

  @override
  Future<Result<bool>> setHabitReminderMinuteOfDay({
    required int minuteOfDay,
  }) async => const Success(true);

  @override
  Future<Result<bool>> getQuestNotificationsEnabled() async =>
      const Success(false);

  @override
  Future<Result<bool>> setQuestNotificationsEnabled({
    required bool isEnabled,
  }) async => const Success(true);

  @override
  Future<Result<bool>> getRetrospectionRemindersEnabled() async =>
      const Success(false);

  @override
  Future<Result<bool>> setRetrospectionRemindersEnabled({
    required bool isEnabled,
  }) async => const Success(true);

  @override
  Future<Result<bool?>> getTaskIndicatorSetting({required String key}) async =>
      const Success(null);

  @override
  Future<Result<bool>> setTaskIndicatorSetting({
    required String key,
    required bool value,
  }) async => const Success(true);

  @override
  Future<Result<DateTime?>> getLastSeenWhatsNewAt() async =>
      const Success(null);

  @override
  Future<Result<bool>> setLastSeenWhatsNewAt({required DateTime time}) async =>
      const Success(true);

  @override
  Future<Result<void>> resetSyncAndNotificationSettings() async =>
      const Success(null);

  @override
  Future<Result<void>> resetOnboardingCompletion() async => const Success(null);
}

// SyncService harness with a real in-memory AppDatabase and real
// LocalDbDataSources from the sync adapters. RemoteDbDataSource is mocked
// so tests can stub canned server responses. Everything inside the client
// (mappers, DAOs, formatter, orchestration, conflict upsert) is real.
class SyncIntegrationTestHarness {
  static const String kTestUserId = 'test-user-id';

  // Standing fixture ids seeded in setUp so test cases can reference them
  // as FK targets without seeding prerequisites themselves.
  static const String kSeedTimePeriodId = 'seed-time-period';
  static const String kSeedHabitUnitId = 'seed-habit-unit';
  static const String kSeedHabitIntervalId = 'seed-habit-interval';
  static const String kSeedHabitId = 'seed-habit';
  static const String kSeedPremadeHabitId = 'seed-premade-habit';
  static const String kSeedGoalId = 'seed-goal';
  static const String kSeedTaskId = 'seed-task';
  static const String kSeedPremadeGoalId = 'seed-premade-goal';
  static const String kSeedPremadeMonsterId = 'seed-premade-monster';
  static const String kSeedPremadeDungeonId = 'seed-premade-dungeon';
  static const String kSeedPremadeDungeonEncounterId = 'seed-premade-encounter';
  static const String kSeedAdventureQuestId = 'seed-adventure-quest';
  static const String kSeedItemInstanceId = 'seed-item-instance';
  static const String kSeedProjectId = 'seed-project';
  static const String kSeedGuidedJournalQuestionSetId =
      'seed-guided-journal-qs';

  late AppDatabase database;
  late SyncService syncService;
  late LocalDataSourcesMap localDataSources;
  late SettingsService settingsService;

  late MockRemoteDbDataSource mockRemote;
  late InMemorySettingsRepository settingsRepo;
  late MockAuthRepository mockAuth;
  late MockUserRepository mockUserRepository;
  late MockSecureStorageRepository mockSecureStorage;
  late MockUserEventService mockUserEventService;
  late MockUpdateLocalHabitsFromPremadeHabitsUseCase
  mockUpdateLocalHabitsFromPremade;
  late MockRefreshUserRealLifeStatsUseCase mockRefreshRealLifeStats;
  late MockPerformanceService mockPerformance;
  late MockCrashlyticsService mockCrashlytics;
  late MockEncryptionService mockEncryption;
  late MockCleanupEphemeralEntitiesUseCase mockCleanupEphemeralEntities;

  final List<SyncChangesRequestDto> _capturedRequests = [];

  // Most recent request handed to RemoteDbDataSource.syncChanges. Null until
  // the first sync call.
  SyncChangesRequestDto? get lastSyncRequest =>
      _capturedRequests.isEmpty ? null : _capturedRequests.last;

  int get syncCallCount => _capturedRequests.length;

  Future<void> setUp() async {
    registerFallbackValue(FakeSyncChangesRequestDto());
    registerFallbackValue(FakeNoParams());
    LoggerService.isTestMode = true;
    initTestEnvironment();

    database = AppDatabase.forTesting();
    await database.seedDefaultData();
    await _seedTestUser();
    await _seedStandingFixtures();

    _setUpFirebaseAuth();
    _registerEncryptionService();

    mockRemote = MockRemoteDbDataSource();
    settingsRepo = InMemorySettingsRepository();
    settingsService = SettingsService();
    mockAuth = MockAuthRepository();
    mockUserRepository = MockUserRepository();
    when(
      () => mockUserRepository.setCurrentUserLastResetAtUtc(any()),
    ).thenAnswer((_) async => const Success(null));
    mockSecureStorage = MockSecureStorageRepository();
    mockUserEventService = MockUserEventService();
    mockUpdateLocalHabitsFromPremade =
        MockUpdateLocalHabitsFromPremadeHabitsUseCase();
    mockRefreshRealLifeStats = MockRefreshUserRealLifeStatsUseCase();
    mockPerformance = MockPerformanceService();
    mockCrashlytics = MockCrashlyticsService();
    mockCleanupEphemeralEntities = MockCleanupEphemeralEntitiesUseCase();

    _stubMockDefaults();
    _wireLocalDataSources();

    SyncService.resetInstance();
    syncService = SyncService(
      localDataSources: localDataSources,
      settingsService: settingsService,
      settingsRepository: settingsRepo,
      remoteDataSource: mockRemote,
      database: database,
      encryptionService: mockEncryption,
      secureStorageRepository: mockSecureStorage,
      userEventService: mockUserEventService,
      updateLocalHabitsFromPremadeHabitsUseCase:
          mockUpdateLocalHabitsFromPremade,
      refreshUserRealLifeStatsUseCase: mockRefreshRealLifeStats,
      performanceService: mockPerformance,
      authRepository: mockAuth,
      userRepository: mockUserRepository,
      crashlyticsService: mockCrashlytics,
      syncAdapters: _buildSyncAdapters(),
      cleanupEphemeralEntitiesUseCase: mockCleanupEphemeralEntities,
      logSyncProgress: false,
    )..retryDelayOverride = (_) => Duration.zero;
  }

  Future<void> tearDown() async {
    // Drain any in-flight retry chain before closing the database. A failed
    // sync may still be firing unawaited retries through the singleton, so
    // closing the DB now would crash unrelated tests. Stub a success that
    // drains quickly, then pump microtasks until the chain quiesces.
    when(() => mockRemote.syncChanges(any())).thenAnswer((_) async {
      return SyncChangesSucceeded(buildEmptyResponse());
    });
    for (var i = 0; i < 50; i++) {
      await Future<void>.delayed(Duration.zero);
    }

    SyncService.resetInstance();
    try {
      await database.close();
    } on Object {
      // Tests that closed the DB mid-run trip here.
    }
    MockableDate.resetTestNow();
    CurrentUserService.testAuthOverride = null;
    if (GetIt.I.isRegistered<EncryptionService>()) {
      GetIt.I.unregister<EncryptionService>();
    }
  }

  Future<Result<void>> runSync() => syncService.performSync();

  // Stubs syncChanges to return the response on every call. The incoming
  // request lands in lastSyncRequest.
  void stubSyncSuccess(SyncResponseDto response) {
    when(() => mockRemote.syncChanges(any())).thenAnswer((invocation) async {
      _capturedRequests.add(
        invocation.positionalArguments[0] as SyncChangesRequestDto,
      );
      return SyncChangesSucceeded(response);
    });
  }

  void stubSyncNetworkFailure(String message) {
    when(() => mockRemote.syncChanges(any())).thenAnswer((invocation) async {
      _capturedRequests.add(
        invocation.positionalArguments[0] as SyncChangesRequestDto,
      );
      return SyncChangesFailed(message);
    });
  }

  // Stubs syncChanges so concurrency tests can stall sync inside the
  // network phase, then complete the future to unblock it.
  void stubSyncWithFuture(Future<SyncChangesOutcome> future) {
    when(() => mockRemote.syncChanges(any())).thenAnswer((invocation) {
      _capturedRequests.add(
        invocation.positionalArguments[0] as SyncChangesRequestDto,
      );
      return future;
    });
  }

  void stubSyncException(Exception error) {
    when(() => mockRemote.syncChanges(any())).thenAnswer((invocation) async {
      _capturedRequests.add(
        invocation.positionalArguments[0] as SyncChangesRequestDto,
      );
      throw error;
    });
  }

  // Empty response with syncPerformedAtUtc defaulted to 2025-06-20 UTC.
  // Tests copyWith on it to add specific entity lists.
  SyncResponseDto buildEmptyResponse({DateTime? syncPerformedAt}) {
    return SyncResponseDto(
      syncedTasks: const [],
      syncedTimePeriods: const [],
      syncedHabitUnits: const [],
      syncedPremadeHabits: const [],
      syncedHabits: const [],
      syncedHabitIntervals: const [],
      syncedHabitCompletionLogs: const [],
      syncedHabitCompletionProjections: const [],
      syncedSoldiers: const [],
      syncedJournalEntries: const [],
      syncedGoals: const [],
      syncedUsers: const [],
      syncedGoalHabitConnectors: const [],
      syncedTaskGoalConnectors: const [],
      syncedPremadeGoals: const [],
      syncedPremadeTasks: const [],
      syncedPremadeGoalHabitConnectors: const [],
      syncedProjects: const [],
      syncPerformedAtUtc: syncPerformedAt ?? DateTime.utc(2025, 6, 20),
    );
  }

  Future<DateTime> getLastSyncTime() async {
    final result = await settingsRepo.getLastSyncTime();
    return (result as Success<DateTime>).value;
  }

  void clearCapturedRequests() => _capturedRequests.clear();

  void setTime(DateTime dateTime) => MockableDate.setTestNow(dateTime);

  // Replaces the data source at the given key with a mock whose
  // getPendingChanges returns a Failure. Lets tests simulate a collect-phase
  // failure without corrupting the DB.
  void substituteFailingDataSource({
    required String dataSourceKey,
    required String failureMessage,
  }) {
    final mock = MockFailingDataSource();
    when(mock.getPendingChanges).thenAnswer(
      (_) async => Failure(failureMessage),
    );
    localDataSources[dataSourceKey] = mock;
  }

  void _setUpFirebaseAuth() {
    final mockUser = MockUser(uid: kTestUserId);
    final mockAuth = MockFirebaseAuth(mockUser: mockUser, signedIn: true);
    CurrentUserService.testAuthOverride = mockAuth;
  }

  void _registerEncryptionService() {
    mockEncryption = MockEncryptionService();
    when(() => mockEncryption.encrypt(any())).thenAnswer(
      (inv) async => inv.positionalArguments[0] as String,
    );
    when(() => mockEncryption.decrypt(any())).thenAnswer(
      (inv) async => inv.positionalArguments[0] as String,
    );
    if (!GetIt.I.isRegistered<EncryptionService>()) {
      GetIt.I.registerSingleton<EncryptionService>(mockEncryption);
    }
  }

  // Defaults: non-anonymous user, valid encryption key, no pending user
  // events, no-op auxiliary use-cases. Tests override as needed.
  void _stubMockDefaults() {
    when(() => mockAuth.isCurrentUserAnonymous()).thenReturn(false);
    when(() => mockSecureStorage.getEncryptionKey()).thenAnswer(
      (_) async => const Success('test-encryption-key'),
    );
    when(() => mockUserEventService.syncPendingEvents()).thenAnswer(
      (_) async => const Success(0),
    );
    when(() => mockUpdateLocalHabitsFromPremade(any())).thenAnswer(
      (_) async => const Success(null),
    );
    when(() => mockRefreshRealLifeStats.call()).thenAnswer(
      (_) async => const Success(null),
    );
    when(() => mockCleanupEphemeralEntities(any())).thenAnswer(
      (_) async => const Success(null),
    );

    when(
      () => mockPerformance.startTrace(any()),
    ).thenAnswer((_) async => 'trace-id');
    when(
      () => mockPerformance.stopTrace(any()),
    ).thenAnswer((_) async {});
    when(
      () => mockPerformance.putAttribute(any(), any(), any()),
    ).thenAnswer((_) async {});
    when(
      () => mockPerformance.putMetric(any(), any(), any()),
    ).thenAnswer((_) async {});
    when(
      () => mockPerformance.incrementMetric(
        any(),
        any(),
        by: any(named: 'by'),
      ),
    ).thenAnswer((_) async {});

    when(
      () => mockCrashlytics.setLastSync(
        time: any(named: 'time'),
        success: any(named: 'success'),
      ),
    ).thenAnswer((_) async {});
  }

  // Mirrors LocalRepositoriesFactory.customLocalRepositories but wired
  // against the in-memory test DB and the identity encryption service.
  void _wireLocalDataSources() {
    localDataSources = {
      UserAchievementSourceFactory.dataSourceKey:
          UserAchievementSourceFactory.createSource(
            UserAchievementDao(database),
          ),
      TaskSourceFactory.dataSourceKey: TaskSourceFactory.createSource(
        TaskDao(database),
      ),
      TimePeriodSourceFactory.dataSourceKey:
          TimePeriodSourceFactory.createSource(TimePeriodDao(database)),
      HabitUnitSourceFactory.dataSourceKey: HabitUnitSourceFactory.createSource(
        HabitUnitsDao(database),
      ),
      PremadeHabitSourceFactory.dataSourceKey:
          PremadeHabitSourceFactory.createSource(PremadeHabitsDao(database)),
      HabitIntervalSourceFactory.dataSourceKey:
          HabitIntervalSourceFactory.createSource(
            HabitIntervalsDao(database),
          ),
      HabitSourceFactory.dataSourceKey: HabitSourceFactory.createSource(
        HabitDao(database),
      ),
      HabitCompletionLogSourceFactory.dataSourceKey:
          HabitCompletionLogSourceFactory.createSource(
            HabitCompletionLogsDao(database),
          ),
      HabitCompletionProjectionSourceFactory.dataSourceKey:
          HabitCompletionProjectionSourceFactory.createSource(
            HabitCompletionProjectionDao(database),
          ),
      ItemInstanceSourceFactory.dataSourceKey:
          ItemInstanceSourceFactory.createSource(ItemInstancesDao(database)),
      EquippedItemSourceFactory.dataSourceKey:
          EquippedItemSourceFactory.createSource(EquippedItemDao(database)),
      DailyShopItemSourceFactory.dataSourceKey:
          DailyShopItemSourceFactory.createSource(DailyShopItemsDao(database)),
      WishlistItemSourceFactory.dataSourceKey:
          WishlistItemSourceFactory.createSource(WishlistItemsDao(database)),
      InventorySourceFactory.dataSourceKey: InventorySourceFactory.createSource(
        InventoryDao(database),
      ),
      AdventureQuestSourceFactory.dataSourceKey:
          AdventureQuestSourceFactory.createSource(
            AdventureQuestDao(database),
          ),
      AdventureQuestMonsterSourceFactory.dataSourceKey:
          AdventureQuestMonsterSourceFactory.createSource(
            AdventureQuestMonsterDao(database),
          ),
      SoldierSourceFactory.dataSourceKey: SoldierSourceFactory.createSource(
        SoldierDao(database),
      ),
      JournalEntrySourceFactory.dataSourceKey:
          JournalEntrySourceFactory.createSource(JournalEntryDao(database)),
      GoalSourceFactory.dataSourceKey: GoalSourceFactory.createSource(
        GoalDao(database),
      ),
      GoalHabitConnectorSourceFactory.dataSourceKey:
          GoalHabitConnectorSourceFactory.createSource(
            GoalHabitConnectorDao(database),
          ),
      TaskGoalConnectorSourceFactory.dataSourceKey:
          TaskGoalConnectorSourceFactory.createSource(
            TaskGoalConnectorDao(database),
          ),
      PremadeGoalSourceFactory.dataSourceKey:
          PremadeGoalSourceFactory.createSource(PremadeGoalDao(database)),
      PremadeTaskSourceFactory.dataSourceKey:
          PremadeTaskSourceFactory.createSource(PremadeTaskDao(database)),
      PremadeGoalHabitConnectorSourceFactory.dataSourceKey:
          PremadeGoalHabitConnectorSourceFactory.createSource(
            PremadeGoalHabitConnectorDao(database),
          ),
      PremadeInfocardSourceFactory.dataSourceKey:
          PremadeInfocardSourceFactory.createSource(
            PremadeInfocardDao(database),
          ),
      InfocardSourceFactory.dataSourceKey: InfocardSourceFactory.createSource(
        InfocardDao(database),
      ),
      GuidedJournalQuestionSetSourceFactory.dataSourceKey:
          GuidedJournalQuestionSetSourceFactory.createSource(
            GuidedJournalQuestionSetDao(database),
          ),
      PremadeGoalGuidedJournalSourceFactory.dataSourceKey:
          PremadeGoalGuidedJournalSourceFactory.createSource(
            PremadeGoalGuidedJournalDao(database),
          ),
      ProjectSourceFactory.dataSourceKey: ProjectSourceFactory.createSource(
        ProjectDao(database),
      ),
      ChecklistItemSourceFactory.dataSourceKey:
          ChecklistItemSourceFactory.createSource(ChecklistItemDao(database)),
      UserSourceFactory.dataSourceKey: UserSourceFactory.createSource(
        UserDao(database),
      ),
      PremadeMonsterSourceFactory.dataSourceKey:
          PremadeMonsterSourceFactory.createSource(PremadeMonsterDao(database)),
      PremadeDungeonSourceFactory.dataSourceKey:
          PremadeDungeonSourceFactory.createSource(PremadeDungeonDao(database)),
      PremadeDungeonEncounterSourceFactory.dataSourceKey:
          PremadeDungeonEncounterSourceFactory.createSource(
            PremadeDungeonEncounterDao(database),
          ),
      PremadeDungeonMonsterSourceFactory.dataSourceKey:
          PremadeDungeonMonsterSourceFactory.createSource(
            PremadeDungeonMonsterDao(database),
          ),
      PremadeDungeonRequiredHabitSourceFactory.dataSourceKey:
          PremadeDungeonRequiredHabitSourceFactory.createSource(
            PremadeDungeonRequiredHabitDao(database),
          ),
      ArenaFightSourceFactory.dataSourceKey:
          ArenaFightSourceFactory.createSource(ArenaFightDao(database)),
      DungeonFightSourceFactory.dataSourceKey:
          DungeonFightSourceFactory.createSource(DungeonFightDao(database)),
    };
  }

  List<SyncAdapter> _buildSyncAdapters() => [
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

  Future<void> _seedTestUser() async {
    await database
        .into(database.usersTable)
        .insert(
          UsersTableCompanion.insert(
            id: kTestUserId,
            userName: 'test-user',
            isAnonymous: false,
            email: 'test@test.com',
            createdAt: Value(DateTime(2026)),
            updatedAtUtc: DateTime.utc(2026),
          ),
        );
  }

  // One row per ancestor table so test cases can reference these ids as
  // FK targets.
  Future<void> _seedStandingFixtures() async {
    await database
        .into(database.timePeriodsTable)
        .insert(
          TimePeriodsTableCompanion.insert(
            id: kSeedTimePeriodId,
            timeValue: DateTime.utc(2025, 6, 15),
            timePeriodType: TimePeriodType.day,
            createdAt: Value(DateTime(2025, 6, 15)),
            updatedAtUtc: DateTime.utc(2025, 6, 15),
          ),
        );

    await database
        .into(database.habitUnitsTable)
        .insert(
          HabitUnitsTableCompanion.insert(
            id: kSeedHabitUnitId,
            name: 'kg',
            unitType: UnitType.weight,
            isGlobal: const Value(true),
            isArchived: const Value(false),
            isTemplate: const Value(false),
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.habitIntervalsTable)
        .insert(
          HabitIntervalsTableCompanion.insert(
            id: kSeedHabitIntervalId,
            goalIntervalType: GoalIntervalType.perDay,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            showHabitOnDays: '1,2,3,4,5,6,7',
            startDate: DateTime.utc(2025),
            completionGoal: 1,
            isGlobal: const Value(true),
            habitUnitId: kSeedHabitUnitId,
            goalUnitId: kSeedHabitUnitId,
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.premadeHabitsTable)
        .insert(
          PremadeHabitsTableCompanion.insert(
            id: kSeedPremadeHabitId,
            name: 'Drink Water',
            description: 'Hydrate',
            acceptedUnitType: UnitType.volume,
            unitId: kSeedHabitUnitId,
            intervalId: kSeedHabitIntervalId,
            categoryType: HabitCategoryType.health,
            iconCode: 'water',
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.habitsTable)
        .insert(
          HabitsTableCompanion.insert(
            id: kSeedHabitId,
            name: 'Run',
            description: 'Daily run',
            unitId: kSeedHabitUnitId,
            userId: kTestUserId,
            categoryType: HabitCategoryType.fitness,
            iconCode: 'running',
            startDate: DateTime.utc(2025),
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.projectsTable)
        .insert(
          ProjectsTableCompanion.insert(
            id: kSeedProjectId,
            name: 'Seed project',
            description: const Value(''),
            userId: kTestUserId,
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.premadeGoalsTable)
        .insert(
          PremadeGoalsTableCompanion.insert(
            id: kSeedPremadeGoalId,
            name: 'Get Fit',
            description: 'Fitness challenge',
            difficulty: 5,
            categoryType: GoalCategoryType.fitness,
            timePeriodType: TimePeriodType.month,
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.goalsTable)
        .insert(
          GoalsTableCompanion.insert(
            id: kSeedGoalId,
            name: 'Run a 5k',
            description: 'Race goal',
            timePeriodId: kSeedTimePeriodId,
            userId: kTestUserId,
            started: DateTime.utc(2025),
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.tasksTable)
        .insert(
          TasksTableCompanion.insert(
            id: kSeedTaskId,
            name: 'Buy running shoes',
            description: 'Get new shoes',
            timePeriodId: kSeedTimePeriodId,
            userId: kTestUserId,
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.itemInstancesTable)
        .insert(
          ItemInstancesTableCompanion.insert(
            id: kSeedItemInstanceId,
            userId: kTestUserId,
            name: 'Seed Sword',
            description: '',
            imagePath: '/seed/sword.png',
            itemType: ItemType.weapon,
            baseStats: '{}',
            bonusStats: '{}',
            itemLevel: 1,
            rarity: ItemRarity.common,
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.premadeMonstersTable)
        .insert(
          PremadeMonstersTableCompanion.insert(
            id: kSeedPremadeMonsterId,
            name: 'Goblin',
            description: '',
            monsterClass: MonsterClassType.brawler,
            armorWeight: 1,
            strengthWeight: 1,
            intelligenceWeight: 1,
            speedWeight: 1,
            luckWeight: 1,
            vitalityWeight: 1,
            imagePath: '/monsters/goblin.png',
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.premadeDungeonsTable)
        .insert(
          PremadeDungeonsTableCompanion.insert(
            id: kSeedPremadeDungeonId,
            name: 'Test Dungeon',
            description: '',
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.premadeDungeonEncountersTable)
        .insert(
          PremadeDungeonEncountersTableCompanion.insert(
            id: kSeedPremadeDungeonEncounterId,
            premadeDungeonId: kSeedPremadeDungeonId,
            sortOrder: 0,
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.adventureQuestsTable)
        .insert(
          AdventureQuestsTableCompanion.insert(
            id: kSeedAdventureQuestId,
            name: 'Seed Quest',
            description: '',
            templateId: 'template-1',
            journeyImagePath: '/quests/seed.png',
            tier: AdventureQuestTier.bossFightOnly,
            timerMinutes: 30,
            revealAt: DateTime.utc(2025),
            userId: kTestUserId,
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );

    await database
        .into(database.guidedJournalQuestionSetsTable)
        .insert(
          GuidedJournalQuestionSetsTableCompanion.insert(
            id: kSeedGuidedJournalQuestionSetId,
            name: 'Weekly Reflection',
            questions: '["What went well?"]',
            createdAt: Value(DateTime(2025)),
            updatedAtUtc: DateTime.utc(2025),
          ),
        );
  }
}
