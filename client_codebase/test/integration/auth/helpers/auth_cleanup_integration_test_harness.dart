import 'package:drift/drift.dart' show Value;
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/app/services/user_event_service.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/layers/domain/usecases/users/apply_remote_account_deletion_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/delete_account_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/delete_anonymous_account_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/reset_account_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/pending_post_reset_sync_holder.dart';
import 'package:scope_core/services/session_cleanup_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../helpers/test_helpers.dart';

class MockImageCacheRepository extends Mock implements ImageCacheRepository {}

// In-memory secure storage that tracks which keys are set and deleted. Flip
// failDelete or throwOnDelete toggles to simulate keychain-level failures.
class InMemorySecureStorage implements SecureStorageRepository {
  String? encryptionKey;
  String? hmacKey;
  String? databasePassphrase;

  bool failDeleteEncryptionKey = false;
  bool failDeleteHmacKey = false;
  bool failDeleteDatabasePassphrase = false;
  bool throwOnDeleteEncryptionKey = false;
  bool throwOnDeleteHmacKey = false;

  @override
  Future<Result<String>> getEncryptionKey() async =>
      encryptionKey != null ? Success(encryptionKey!) : const Success('');

  @override
  Future<Result<bool>> setEncryptionKey(String key) async {
    encryptionKey = key;
    return const Success(true);
  }

  @override
  Future<Result<bool>> deleteEncryptionKey() async {
    if (throwOnDeleteEncryptionKey) {
      throw Exception('simulated keychain exception on deleteEncryptionKey');
    }
    if (failDeleteEncryptionKey) {
      return const Failure('simulated keychain error on deleteEncryptionKey');
    }
    encryptionKey = null;
    return const Success(true);
  }

  @override
  Future<Result<String>> getHmacKey() async =>
      hmacKey != null ? Success(hmacKey!) : const Success('');

  @override
  Future<Result<bool>> setHmacKey(String key) async {
    hmacKey = key;
    return const Success(true);
  }

  @override
  Future<Result<bool>> deleteHmacKey() async {
    if (throwOnDeleteHmacKey) {
      throw Exception('simulated keychain exception on deleteHmacKey');
    }
    if (failDeleteHmacKey) {
      return const Failure('simulated keychain error on deleteHmacKey');
    }
    hmacKey = null;
    return const Success(true);
  }

  @override
  Future<Result<String>> getDatabasePassphrase() async =>
      databasePassphrase != null
      ? Success(databasePassphrase!)
      : const Success('');

  @override
  Future<Result<bool>> setDatabasePassphrase(String passphrase) async {
    databasePassphrase = passphrase;
    return const Success(true);
  }

  @override
  Future<Result<bool>> deleteDatabasePassphrase() async {
    if (failDeleteDatabasePassphrase) {
      return const Failure(
        'simulated keychain error on deleteDatabasePassphrase',
      );
    }
    databasePassphrase = null;
    return const Success(true);
  }
}

// In-memory settings repository, no SharedPreferences. Lets tests assert
// exactly what was cleared.
class InMemorySettingsRepository implements SettingsRepository {
  DateTime lastSyncTime = DateTime.fromMillisecondsSinceEpoch(0).toUtc();
  bool hasCompletedOnboarding = false;
  ThemeMode themeMode = ThemeMode.system;
  bool? analyticsConsent;
  String onboardingProfile = '';
  bool habitReminderEnabled = false;
  int habitReminderMinuteOfDay = 0;
  bool questNotificationsEnabled = false;
  bool retrospectionRemindersEnabled = false;
  final Map<String, bool> taskIndicatorSettings = {};
  DateTime? lastSeenWhatsNewAt;

  int resetSyncAndNotificationSettingsCallCount = 0;
  int resetOnboardingCompletionCallCount = 0;

  bool failResetSyncAndNotificationSettings = false;
  bool failResetOnboardingCompletion = false;
  bool throwOnResetSyncAndNotificationSettings = false;

  @override
  Future<Result<bool>> setLastSyncTime({required DateTime time}) async {
    lastSyncTime = time;
    return const Success(true);
  }

  @override
  Future<Result<DateTime>> getLastSyncTime() async => Success(lastSyncTime);

  @override
  Future<Result<bool>> setThemeSettings({required ThemeMode themeMode}) async {
    this.themeMode = themeMode;
    return const Success(true);
  }

  @override
  Future<Result<ThemeMode>> getThemeSettings() async => Success(themeMode);

  @override
  Future<Result<bool?>> getAnalyticsConsent() async =>
      Success(analyticsConsent);

  @override
  Future<Result<bool>> setAnalyticsConsent({required bool isEnabled}) async {
    analyticsConsent = isEnabled;
    return const Success(true);
  }

  @override
  Future<Result<bool>> getOnboardingCompleted() async =>
      Success(hasCompletedOnboarding);

  @override
  Future<Result<bool>> setOnboardingCompleted() async {
    hasCompletedOnboarding = true;
    return const Success(true);
  }

  @override
  Future<Result<bool>> saveOnboardingProfile({
    required String profileJson,
  }) async {
    onboardingProfile = profileJson;
    return const Success(true);
  }

  @override
  Future<Result<String>> getOnboardingProfile() async =>
      Success(onboardingProfile);

  @override
  Future<Result<bool>> clearOnboardingProfile() async {
    onboardingProfile = '';
    return const Success(true);
  }

  @override
  Future<Result<bool>> getHabitReminderEnabled() async =>
      Success(habitReminderEnabled);

  @override
  Future<Result<bool>> setHabitReminderEnabled({
    required bool isEnabled,
  }) async {
    habitReminderEnabled = isEnabled;
    return const Success(true);
  }

  @override
  Future<Result<int>> getHabitReminderMinuteOfDay() async =>
      Success(habitReminderMinuteOfDay);

  @override
  Future<Result<bool>> setHabitReminderMinuteOfDay({
    required int minuteOfDay,
  }) async {
    habitReminderMinuteOfDay = minuteOfDay;
    return const Success(true);
  }

  @override
  Future<Result<bool>> getQuestNotificationsEnabled() async =>
      Success(questNotificationsEnabled);

  @override
  Future<Result<bool>> setQuestNotificationsEnabled({
    required bool isEnabled,
  }) async {
    questNotificationsEnabled = isEnabled;
    return const Success(true);
  }

  @override
  Future<Result<bool>> getRetrospectionRemindersEnabled() async =>
      Success(retrospectionRemindersEnabled);

  @override
  Future<Result<bool>> setRetrospectionRemindersEnabled({
    required bool isEnabled,
  }) async {
    retrospectionRemindersEnabled = isEnabled;
    return const Success(true);
  }

  @override
  Future<Result<bool?>> getTaskIndicatorSetting({required String key}) async =>
      Success(taskIndicatorSettings[key]);

  @override
  Future<Result<bool>> setTaskIndicatorSetting({
    required String key,
    required bool value,
  }) async {
    taskIndicatorSettings[key] = value;
    return const Success(true);
  }

  @override
  Future<Result<DateTime?>> getLastSeenWhatsNewAt() async =>
      Success(lastSeenWhatsNewAt);

  @override
  Future<Result<bool>> setLastSeenWhatsNewAt({required DateTime time}) async {
    lastSeenWhatsNewAt = time;
    return const Success(true);
  }

  @override
  Future<Result<void>> resetSyncAndNotificationSettings() async {
    resetSyncAndNotificationSettingsCallCount += 1;
    if (throwOnResetSyncAndNotificationSettings) {
      throw Exception('simulated SharedPrefs exception on reset');
    }
    if (failResetSyncAndNotificationSettings) {
      return const Failure('simulated SharedPrefs error on reset');
    }
    lastSyncTime = DateTime.fromMillisecondsSinceEpoch(0).toUtc();
    habitReminderEnabled = false;
    habitReminderMinuteOfDay = 0;
    questNotificationsEnabled = false;
    retrospectionRemindersEnabled = false;
    onboardingProfile = '';
    lastSeenWhatsNewAt = null;
    return const Success(null);
  }

  @override
  Future<Result<void>> resetOnboardingCompletion() async {
    resetOnboardingCompletionCallCount += 1;
    if (failResetOnboardingCompletion) {
      return const Failure('simulated SharedPrefs error on resetOnboarding');
    }
    hasCompletedOnboarding = false;
    return const Success(null);
  }
}

// Harness for the six data-deleting auth flows. Real AppDatabase and
// SessionCleanupService, in-memory fakes for state surfaces tests inspect,
// mocktail mocks at the network and Firebase boundaries.
class AuthCleanupIntegrationTestHarness {
  static const String kTestUserId = 'test-user-id';
  static const String kEncryptionKey = 'test-encryption-key';
  static const String kHmacKey = 'test-hmac-key';
  static const String kDatabasePassphrase = 'test-db-passphrase';

  late AppDatabase database;
  late SessionCleanupService sessionCleanupService;
  late SettingsService settingsService;

  late InMemorySecureStorage secureStorage;
  late InMemorySettingsRepository settingsRepo;

  late MockAuthRepository mockAuth;
  late MockRemoteDbDataSource mockRemote;
  late MockUserRepository mockUserRepository;
  late MockNotificationRepository mockNotifications;
  late MockAnalyticsService mockAnalytics;
  late MockImageCacheRepository mockImageCache;
  late MockFirebaseAuth mockFirebaseAuth;

  late SignOutUseCase signOutUseCase;
  late DeleteAccountUseCase deleteAccountUseCase;
  late DeleteAnonymousAccountUseCase deleteAnonymousAccountUseCase;
  late ResetAccountUseCase resetAccountUseCase;
  late ApplyRemoteResetUseCase applyRemoteResetUseCase;
  late ApplyRemoteAccountDeletionUseCase applyRemoteAccountDeletionUseCase;

  Future<void> setUp() async {
    LoggerService.isTestMode = true;
    initTestEnvironment();

    database = AppDatabase.forTesting();
    await database.seedDefaultData();
    await _seedTestUser();

    _setUpFirebaseAuth();

    secureStorage = InMemorySecureStorage();
    settingsRepo = InMemorySettingsRepository();
    settingsService = SettingsService();
    mockAuth = MockAuthRepository();
    mockRemote = MockRemoteDbDataSource();
    mockNotifications = MockNotificationRepository();
    mockAnalytics = MockAnalyticsService();
    mockImageCache = MockImageCacheRepository();

    _stubMockDefaults();

    sessionCleanupService = SessionCleanupService(
      database,
      mockNotifications,
      secureStorage,
      settingsRepo,
      settingsService,
      mockAnalytics,
      PendingPostResetSyncHolder(),
      mockImageCache,
    );

    signOutUseCase = SignOutUseCase(
      mockAuth,
      mockAnalytics,
      sessionCleanupService,
    );
    deleteAccountUseCase = DeleteAccountUseCase(
      mockRemote,
      mockAuth,
      mockAnalytics,
      sessionCleanupService,
    );
    deleteAnonymousAccountUseCase = DeleteAnonymousAccountUseCase(
      mockAuth,
      mockAnalytics,
      sessionCleanupService,
    );
    mockUserRepository = MockUserRepository();
    resetAccountUseCase = ResetAccountUseCase(
      mockRemote,
      mockAuth,
      sessionCleanupService,
      mockAnalytics,
      mockUserRepository,
    );
    when(
      () => mockUserRepository.setCurrentUserLastResetAtUtc(any()),
    ).thenAnswer((_) async => const Success(null));
    applyRemoteResetUseCase = ApplyRemoteResetUseCase(
      sessionCleanupService,
      mockAnalytics,
      mockUserRepository,
    );
    applyRemoteAccountDeletionUseCase = ApplyRemoteAccountDeletionUseCase(
      mockAuth,
      mockAnalytics,
      sessionCleanupService,
    );
  }

  Future<void> tearDown() async {
    try {
      await database.close();
    } on Object {
      // Tests that wipe or replace the DB may have closed it already.
    }
    MockableDate.resetTestNow();
    CurrentUserService.testAuthOverride = null;

    // Static holders survive getIt.reset() in production, clear them so
    // tests don't leak state into each other.
    PendingPostResetSyncHolder().clearPendingFlag();

    if (GetIt.I.isRegistered<UserEventService>()) {
      GetIt.I.unregister<UserEventService>();
    }
  }

  // Inserts a populated test user: user row, rows across main tables,
  // secure-storage keys, prefs, and non-default theme and consent.
  Future<void> seedPopulatedUser() async {
    await secureStorage.setEncryptionKey(kEncryptionKey);
    await secureStorage.setHmacKey(kHmacKey);
    await secureStorage.setDatabasePassphrase(kDatabasePassphrase);

    settingsRepo.hasCompletedOnboarding = true;
    settingsRepo.themeMode = ThemeMode.dark;
    settingsRepo.analyticsConsent = true;
    settingsRepo.lastSyncTime = DateTime.utc(2026, 4);
    settingsRepo.habitReminderEnabled = true;
    settingsRepo.habitReminderMinuteOfDay = 480;
    settingsRepo.questNotificationsEnabled = true;
    settingsRepo.retrospectionRemindersEnabled = true;
    settingsRepo.onboardingProfile = '{"gender":"male","birthYear":1990}';
    settingsRepo.taskIndicatorSettings['show-streaks'] = true;

    // Progression and profile data that wipe flows should reset.
    await database
        .update(database.usersTable)
        .write(
          const UsersTableCompanion(
            goldAmount: Value(500),
            silverAmount: Value(20),
            expAmount: Value(1500),
            strength: Value(12),
            intelligence: Value(8),
            armor: Value(6),
            speed: Value(4),
            luck: Value(3),
            vitality: Value(10),
            realLifeStrength: Value(65),
            realLifeIntelligence: Value(70),
            hasCompletedChecklist: Value(true),
            profilePictureFilename: Value('profile_test.jpg'),
          ),
        );

    // One row in every main user-owned table so residue checks catch any
    // table missed by the wipe.
    await database
        .into(database.timePeriodsTable)
        .insert(
          TimePeriodsTableCompanion.insert(
            id: 'tp-seed',
            timeValue: DateTime.utc(2026, 4),
            timePeriodType: TimePeriodType.day,
            createdAt: Value(DateTime.utc(2026, 4)),
            updatedAtUtc: DateTime.utc(2026, 4),
          ),
        );
    await database
        .into(database.tasksTable)
        .insert(
          TasksTableCompanion.insert(
            id: 'task-seed',
            name: 'Seed task',
            description: '',
            timePeriodId: 'tp-seed',
            userId: kTestUserId,
            createdAt: Value(DateTime.utc(2026, 4)),
            updatedAtUtc: DateTime.utc(2026, 4),
          ),
        );
    await database
        .into(database.habitsTable)
        .insert(
          HabitsTableCompanion.insert(
            id: 'habit-seed',
            name: 'Seed habit',
            description: '',
            unitId: DefaultDbData.unitTimesId,
            userId: kTestUserId,
            categoryType: HabitCategoryType.health,
            iconCode: 'star',
            startDate: DateTime.utc(2026, 4),
            createdAt: Value(DateTime.utc(2026, 4)),
            updatedAtUtc: DateTime.utc(2026, 4),
          ),
        );
    await database
        .into(database.goalsTable)
        .insert(
          GoalsTableCompanion.insert(
            id: 'goal-seed',
            name: 'Seed goal',
            description: '',
            timePeriodId: 'tp-seed',
            userId: kTestUserId,
            started: DateTime.utc(2026, 4),
            createdAt: Value(DateTime.utc(2026, 4)),
            updatedAtUtc: DateTime.utc(2026, 4),
          ),
        );

    await _seedRemainingUserOwnedTables();
  }

  // Seeds one row in every remaining user-owned table so assertNoUserResidue
  // catches wipe-ordering bugs as either a residue leak or an FK violation.
  Future<void> _seedRemainingUserOwnedTables() async {
    final ts = DateTime.utc(2026, 4);
    final tsValue = Value(ts);

    await database
        .into(database.projectsTable)
        .insert(
          ProjectsTableCompanion.insert(
            id: 'project-seed',
            name: 'Seed project',
            description: const Value(''),
            userId: kTestUserId,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.habitIntervalsTable)
        .insert(
          HabitIntervalsTableCompanion.insert(
            id: 'interval-seed',
            goalIntervalType: GoalIntervalType.perDay,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            showHabitOnDays: '1,2,3,4,5,6,7',
            startDate: ts,
            completionGoal: 1,
            habitUnitId: DefaultDbData.unitTimesId,
            goalUnitId: DefaultDbData.unitTimesId,
            habitId: const Value('habit-seed'),
            userId: const Value(kTestUserId),
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.habitCompletionLogsTable)
        .insert(
          HabitCompletionLogsTableCompanion.insert(
            id: 'hcl-seed',
            habitId: 'habit-seed',
            logValue: 1,
            gainedExperience: 10,
            unitId: DefaultDbData.unitTimesId,
            intervalId: 'interval-seed',
            userId: kTestUserId,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.soldiersTable)
        .insert(
          SoldiersTableCompanion.insert(
            id: 'soldier-seed',
            userId: kTestUserId,
            habitId: 'habit-seed',
            name: 'Seed soldier',
            soldierClass: SoldierClassType.knight,
            armor: 1,
            strength: 1,
            intelligence: 1,
            speed: 1,
            luck: 1,
            vitality: 1,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.goalHabitConnectorsTable)
        .insert(
          GoalHabitConnectorsTableCompanion.insert(
            id: 'ghc-seed',
            goalId: 'goal-seed',
            habitId: 'habit-seed',
            userId: kTestUserId,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );
    await database
        .into(database.taskGoalConnectorsTable)
        .insert(
          TaskGoalConnectorsTableCompanion.insert(
            id: 'tgc-seed',
            goalId: 'goal-seed',
            taskId: 'task-seed',
            userId: kTestUserId,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.journalEntriesTable)
        .insert(
          JournalEntriesTableCompanion.insert(
            id: 'journal-seed',
            headline: 'Seed headline',
            content: 'Seed content',
            timePeriodId: 'tp-seed',
            userId: kTestUserId,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.infocardsTable)
        .insert(
          InfocardsTableCompanion.insert(
            id: 'infocard-seed',
            name: 'Seed card',
            content: 'Info',
            timePeriodId: 'tp-seed',
            goalId: 'goal-seed',
            userId: kTestUserId,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.userAchievementsTable)
        .insert(
          UserAchievementsTableCompanion.insert(
            id: 'ach-seed',
            achievementDefinitionId: 'ach-def-1',
            userId: kTestUserId,
            achievedAt: ts,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );
    await database
        .into(database.checklistItemsTable)
        .insert(
          ChecklistItemsTableCompanion.insert(
            id: 'checklist-seed',
            userId: kTestUserId,
            itemType: ChecklistItemType.createCustomHabit,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    // Inventory chain: ItemInstance, InventoryEntry, EquippedItem.
    await database
        .into(database.itemInstancesTable)
        .insert(
          ItemInstancesTableCompanion.insert(
            id: 'item-seed',
            userId: kTestUserId,
            name: 'Seed sword',
            description: '',
            imagePath: '/items/seed.png',
            itemType: ItemType.weapon,
            baseStats: '{}',
            bonusStats: '{}',
            itemLevel: 1,
            rarity: ItemRarity.common,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );
    await database
        .into(database.inventoryEntriesTable)
        .insert(
          InventoryEntriesTableCompanion.insert(
            id: 'inv-seed',
            itemId: 'item-seed',
            userId: kTestUserId,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );
    await database
        .into(database.equippedItemsTable)
        .insert(
          EquippedItemsTableCompanion.insert(
            id: 'equipped-seed',
            userId: kTestUserId,
            slot: EquipmentSlot.weapon,
            itemInstanceId: 'item-seed',
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.dailyShopItemsTable)
        .insert(
          DailyShopItemsTableCompanion.insert(
            id: 'shop-seed',
            userId: kTestUserId,
            name: 'Shop item',
            description: '',
            imagePath: '/shop/seed.png',
            itemType: ItemType.weapon,
            baseStats: '{}',
            bonusStats: '{}',
            itemLevel: 1,
            rarity: ItemRarity.common,
            templateId: 'tpl-1',
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );
    await database
        .into(database.wishlistItemsTable)
        .insert(
          WishlistItemsTableCompanion.insert(
            id: 'wish-seed',
            userId: kTestUserId,
            name: 'Wish item',
            silverPrice: 100,
            status: const Value(WishlistItemStatus.active),
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );

    await database
        .into(database.adventureQuestsTable)
        .insert(
          AdventureQuestsTableCompanion.insert(
            id: 'quest-seed',
            name: 'Seed quest',
            description: '',
            templateId: 'tpl-q',
            journeyImagePath: '/quests/seed.png',
            tier: AdventureQuestTier.bossFightOnly,
            timerMinutes: 30,
            revealAt: ts,
            userId: kTestUserId,
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );
    // AdventureQuestMonster needs a seeded premade monster.
    final premadeMonster = await database
        .select(database.premadeMonstersTable)
        .get();
    if (premadeMonster.isNotEmpty) {
      await database
          .into(database.adventureQuestMonstersTable)
          .insert(
            AdventureQuestMonstersTableCompanion.insert(
              id: 'aqm-seed',
              adventureQuestId: 'quest-seed',
              premadeMonsterId: premadeMonster.first.id,
              userId: kTestUserId,
              level: 1,
              position: 0,
              createdAt: tsValue,
              updatedAtUtc: ts,
            ),
          );
    }

    await database
        .into(database.arenaFightsTable)
        .insert(
          ArenaFightsTableCompanion.insert(
            id: 'arena-seed',
            userId: kTestUserId,
            opponentId: 'opponent-seed',
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );
    final premadeDungeon = await database
        .select(database.premadeDungeonsTable)
        .get();
    if (premadeDungeon.isNotEmpty) {
      await database
          .into(database.dungeonFightsTable)
          .insert(
            DungeonFightsTableCompanion.insert(
              id: 'df-seed',
              dungeonId: premadeDungeon.first.id,
              userId: kTestUserId,
              createdAt: tsValue,
              updatedAtUtc: ts,
            ),
          );
    }

    await database
        .into(database.userEventsTable)
        .insert(
          UserEventsTableCompanion.insert(
            id: 'event-seed',
            eventType: UserEventType.grantReward,
            eventData: '{"goldAmount":10}',
            createdAt: tsValue,
            updatedAtUtc: ts,
          ),
        );
  }

  // Asserts the users table is cleared, not just user-owned rows.
  Future<void> assertUserRowDeleted() async {
    final users = await database.select(database.usersTable).get();
    expect(users, isEmpty, reason: 'user row should be deleted');
  }

  // Asserts the identity-preserving wipe: user row stays, progression and
  // profile fields are zeroed to defaults.
  Future<void> assertUserRowPreservedWithProgressionZeroed() async {
    final users = await database.select(database.usersTable).get();
    expect(users, hasLength(1), reason: 'user row should be preserved');
    final u = users.single;
    expect(u.goldAmount, 0, reason: 'gold should be zeroed');
    expect(u.silverAmount, 0, reason: 'silver should be zeroed');
    expect(u.expAmount, 0, reason: 'xp should be zeroed');
    expect(u.strength, 0);
    expect(u.intelligence, 0);
    expect(u.armor, 0);
    expect(u.speed, 0);
    expect(u.luck, 0);
    expect(u.vitality, 0);
    expect(u.realLifeStrength, 50);
    expect(u.realLifeIntelligence, 50);
    expect(u.realLifeSocial, 50);
    expect(u.realLifeVitality, 50);
    expect(u.realLifeClarity, 50);
    expect(u.realLifeCharisma, 50);
    expect(u.realLifeWillpower, 50);
    expect(u.hasCompletedChecklist, isFalse);
    expect(u.profilePictureFilename, isNull);
    expect(u.avatarClass, isNull);
    expect(u.id, kTestUserId);
    expect(u.userName, isNotEmpty);
  }

  // Catalog tables should keep their seeded rows after any wipe or reset.
  Future<void> assertDriftCatalogTablesSeeded() async {
    final habitUnits = await database.select(database.habitUnitsTable).get();
    expect(
      habitUnits,
      isNotEmpty,
      reason: 'catalog habit_units should be seeded',
    );
  }

  // Row-count baseline of a fresh DB after seedDefaultData. Cached per
  // harness so residue checks stay fast.
  Map<String, int>? _catalogBaselineCache;

  Future<Map<String, int>> _catalogBaseline() async {
    if (_catalogBaselineCache != null) return _catalogBaselineCache!;
    final tmp = AppDatabase.forTesting();
    try {
      await tmp.seedDefaultData();
      final baseline = <String, int>{};
      for (final table in tmp.allTables) {
        final row = await tmp
            .customSelect(
              'SELECT COUNT(*) AS c FROM ${table.actualTableName}',
            )
            .getSingle();
        baseline[table.actualTableName] = row.read<int>('c');
      }
      _catalogBaselineCache = Map.unmodifiable(baseline);
      return _catalogBaselineCache!;
    } finally {
      await tmp.close();
    }
  }

  // Asserts the DB matches the catalog baseline, plus optionally the
  // preserved user row for reset flows. Any survivor shows up as a count
  // delta keyed by table name.
  Future<void> assertNoUserResidue({bool userRowPreserved = false}) async {
    final baseline = await _catalogBaseline();
    final leaks = <String, int>{};
    for (final table in database.allTables) {
      final name = table.actualTableName;
      final row = await database
          .customSelect('SELECT COUNT(*) AS c FROM $name')
          .getSingle();
      final actual = row.read<int>('c');
      var expected = baseline[name] ?? 0;
      if (userRowPreserved && name == 'users_table') {
        expected += 1;
      }
      if (actual > expected) {
        leaks[name] = actual - expected;
      }
    }
    expect(
      leaks,
      isEmpty,
      reason:
          'User residue detected, tables still hold rows that a wipe '
          'should have removed: $leaks',
    );
  }

  // Inserts a "next user" row with a different id to simulate a fresh
  // sign-in. Does not populate any data for that user.
  Future<void> seedNextUser({
    required String userId,
    String email = 'next@test.com',
  }) async {
    await database
        .into(database.usersTable)
        .insert(
          UsersTableCompanion.insert(
            id: userId,
            userName: 'next-user',
            isAnonymous: false,
            email: email,
            createdAt: Value(DateTime.utc(2026, 5)),
            updatedAtUtc: DateTime.utc(2026, 5),
          ),
        );
  }

  // For every table with a user_id column, count rows owned by userId.
  // Returns a tableName-to-count map. Empty means no residue.
  Future<Map<String, int>> countRowsForUser(String userId) async {
    final result = <String, int>{};
    for (final table in database.allTables) {
      final hasUserIdColumn = table.$columns.any(
        (c) => c.name == 'user_id',
      );
      if (!hasUserIdColumn) continue;
      final row = await database
          .customSelect(
            'SELECT COUNT(*) AS c FROM ${table.actualTableName} '
            "WHERE user_id = '$userId'",
          )
          .getSingle();
      final count = row.read<int>('c');
      if (count > 0) {
        result[table.actualTableName] = count;
      }
    }
    return result;
  }

  // Asserts no table has any row owned by userId. Used to verify a fresh
  // sign-in does not inherit data from a previous user.
  Future<void> assertNoRowsForUser(String userId) async {
    final violations = await countRowsForUser(userId);
    expect(
      violations,
      isEmpty,
      reason: 'User residue for $userId found in tables: $violations',
    );
  }

  // Pass only the flags you care about, others are not checked.
  void assertSecureStorage({
    bool? encryptionKeyPresent,
    bool? hmacKeyPresent,
    bool? databasePassphrasePresent,
  }) {
    if (encryptionKeyPresent != null) {
      expect(
        secureStorage.encryptionKey != null,
        encryptionKeyPresent,
        reason: 'encryption key presence mismatch',
      );
    }
    if (hmacKeyPresent != null) {
      expect(
        secureStorage.hmacKey != null,
        hmacKeyPresent,
        reason: 'HMAC key presence mismatch',
      );
    }
    if (databasePassphrasePresent != null) {
      expect(
        secureStorage.databasePassphrase != null,
        databasePassphrasePresent,
        reason: 'database passphrase presence mismatch',
      );
    }
  }

  // Pass only the flags you care about, others are not checked.
  void assertSettings({
    bool? onboardingCompleted,
    DateTime? lastSyncTime,
    ThemeMode? themeMode,
    bool? analyticsConsent,
    bool? habitReminderEnabled,
  }) {
    if (onboardingCompleted != null) {
      expect(
        settingsRepo.hasCompletedOnboarding,
        onboardingCompleted,
        reason: 'onboarding completion flag mismatch',
      );
    }
    if (lastSyncTime != null) {
      expect(
        settingsRepo.lastSyncTime,
        lastSyncTime,
        reason: 'lastSyncTime mismatch',
      );
    }
    if (themeMode != null) {
      expect(settingsRepo.themeMode, themeMode, reason: 'themeMode mismatch');
    }
    if (analyticsConsent != null) {
      expect(
        settingsRepo.analyticsConsent,
        analyticsConsent,
        reason: 'analyticsConsent mismatch',
      );
    }
    if (habitReminderEnabled != null) {
      expect(
        settingsRepo.habitReminderEnabled,
        habitReminderEnabled,
        reason: 'habitReminderEnabled mismatch',
      );
    }
  }

  void assertSyncSettingsReset() {
    expect(
      settingsRepo.resetSyncAndNotificationSettingsCallCount,
      greaterThanOrEqualTo(1),
      reason: 'resetSyncAndNotificationSettings was never called',
    );
  }

  void assertFirebaseSignedOut() {
    verify(() => mockAuth.firebaseSignOut()).called(greaterThanOrEqualTo(1));
  }

  void assertFirebaseAccountDeleted() {
    verify(() => mockAuth.deleteAccount()).called(greaterThanOrEqualTo(1));
  }

  void assertAnalyticsEventLogged(AnalyticsEvent event) {
    verify(() => mockAnalytics.logEvent(event)).called(greaterThanOrEqualTo(1));
  }

  void assertAnalyticsUserPropertiesCleared() {
    verify(
      () => mockAnalytics.clearOnboardingUserProperties(),
    ).called(greaterThanOrEqualTo(1));
  }

  // Reset flows keep onboarding user properties (same user, same device).
  void assertAnalyticsUserPropertiesPreserved() {
    verifyNever(() => mockAnalytics.clearOnboardingUserProperties());
  }

  void assertNotificationsCancelled() {
    verify(
      () => mockNotifications.cancelAllNotifications(),
    ).called(greaterThanOrEqualTo(1));
  }

  void assertNotificationsNotCancelled() {
    verifyNever(() => mockNotifications.cancelAllNotifications());
  }

  void assertAnalyticsResetDataCalled() {
    verify(() => mockAnalytics.resetData()).called(greaterThanOrEqualTo(1));
  }

  // Reset flows preserve the Firebase Analytics device identity.
  void assertAnalyticsResetDataNotCalled() {
    verifyNever(() => mockAnalytics.resetData());
  }

  void assertImageCacheCleared() {
    verify(() => mockImageCache.clearAll()).called(greaterThanOrEqualTo(1));
  }

  void _setUpFirebaseAuth() {
    final mockUser = MockUser(uid: kTestUserId, email: 'test@test.com');
    mockFirebaseAuth = MockFirebaseAuth(mockUser: mockUser, signedIn: true);
    CurrentUserService.testAuthOverride = mockFirebaseAuth;
  }

  // Defaults so tests only override what they care about.
  void _stubMockDefaults() {
    when(
      () => mockAuth.isSignedIn(),
    ).thenAnswer((_) async => const Success(true));
    when(mockAuth.isCurrentUserAnonymous).thenReturn(false);
    when(
      () => mockAuth.firebaseSignOut(),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockAuth.deleteAccount(),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockAuth.reauthenticateWithAppleIfNeeded(),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockAuth.reauthenticateWithGoogleIfNeeded(),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockAuth.revokeAppleTokenIfNeeded(),
    ).thenAnswer((_) async => const Success(null));

    when(
      () => mockRemote.deleteCurrentUserAccount(),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockRemote.resetCurrentUserAccount(),
    ).thenAnswer((_) async => const Success(null));

    when(
      () => mockNotifications.cancelAllNotifications(),
    ).thenAnswer((_) async {});

    when(() => mockAnalytics.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockAnalytics.clearOnboardingUserProperties(),
    ).thenAnswer((_) async {});
    when(() => mockAnalytics.resetData()).thenAnswer((_) async {});
    when(
      () => mockAnalytics.setUserProperty(
        name: any(named: 'name'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {});

    when(() => mockImageCache.clearAll()).thenAnswer((_) async {});
  }

  // Minimal test user row so user-owned FK constraints hold.
  Future<void> _seedTestUser() async {
    await database
        .into(database.usersTable)
        .insert(
          UsersTableCompanion.insert(
            id: kTestUserId,
            userName: 'test-user',
            isAnonymous: false,
            email: 'test@test.com',
            createdAt: Value(DateTime.utc(2026)),
            updatedAtUtc: DateTime.utc(2026),
          ),
        );
  }
}
