import 'package:drift/drift.dart' show Value;
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/goals/data/repository/goal_habit_connector_repository_impl.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope/features/habits/data/repository/habit_completion_log_repository_impl.dart';
import 'package:scope/features/habits/data/repository/habit_interval_repository_impl.dart';
import 'package:scope/features/habits/data/repository/habit_repository_impl.dart';
import 'package:scope/features/habits/data/repository/habit_unit_repository_impl.dart';
import 'package:scope/features/habits/data/repository/premade_habit_repository_impl.dart';
import 'package:scope/features/habits/data/repository/user_event_repository_impl.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_status.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope/features/habits/domain/usecases/complete_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/check_habit_slot_limit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/create_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/delete_habit_completion_log_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/reset_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/undo_habit_completion_log_deletion_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/unlink_premade_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_completion_log_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_completion_log_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_modification_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope/features/habits/domain/usecases/dto/undo_habit_completion_log_deletion_dto.dart';
import 'package:scope/features/habits/domain/usecases/notification/cancel_habit_reminder_usecase.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/soldiers/data/repository/soldier_repository_impl.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope_core/layers/data/local/daos/events/user_event_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_habit_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_logs_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_intervals_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_units_dao.dart';
import 'package:scope_core/layers/data/local/daos/habits/premade_habits_dao.dart';
import 'package:scope_core/layers/data/local/daos/soldiers/soldier_dao.dart';
import 'package:scope_core/layers/data/local/drift_unit_of_work.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../helpers/test_helpers.dart';

class _MockAnalyticsService extends Mock implements AnalyticsService {}

class _MockUserEventQueuer extends Mock implements UserEventQueuer {}

class _MockUserRepository extends Mock implements UserRepository {}

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockReconcileHabitNotificationsUseCase extends Mock
    implements ReconcileHabitNotificationsUseCase {}

class _MockCancelHabitReminderUseCase extends Mock
    implements CancelHabitReminderUseCase {}

class _MockCompleteChecklistItemUseCase extends Mock
    implements CompleteChecklistItemUseCase {}

class _MockCheckHabitSlotLimitUseCase extends Mock
    implements CheckHabitSlotLimitUseCase {}

class _MockEncryptionService extends Mock implements EncryptionService {}

class _MockJournalEntryRepository extends Mock
    implements JournalEntryRepository {}

// Habit harness with real DAOs, repos, and use-cases on an in-memory Drift
// DB. Only external boundaries are mocked: user and auth repos, analytics,
// event queuer, notifications, slot limit, journal repo, checklist, and
// pass-through encryption. Everything else is real.
class HabitIntegrationTestHarness {
  static const testUserId = 'test-user-id';
  static const testPremadeHabitId = 'test-premade-strength-training';
  static const testPremadeIntervalId = 'test-premade-strength-interval';
  static const testPremadeAuthorId = 'test-premade-author';

  late AppDatabase database;
  late DriftUnitOfWork unitOfWork;
  late DayChangeService dayChangeService;

  late HabitDao habitDao;
  late HabitIntervalsDao habitIntervalsDao;
  late HabitCompletionLogsDao habitCompletionLogsDao;
  late HabitUnitsDao habitUnitsDao;
  late PremadeHabitsDao premadeHabitsDao;
  late SoldierDao soldierDao;
  late UserEventsDao userEventsDao;
  late GoalHabitConnectorDao goalHabitConnectorDao;

  late HabitRepository habitRepository;
  late HabitIntervalRepository habitIntervalRepository;
  late HabitCompletionLogRepository habitCompletionLogRepository;
  late HabitUnitRepository habitUnitRepository;
  late PremadeHabitRepository premadeHabitRepository;
  late UserEventRepository userEventRepository;
  late SoldierRepository soldierRepository;
  late GoalHabitConnectorRepository goalHabitConnectorRepository;

  late HabitService habitService;
  late StreakService streakService;

  late CreateHabitUseCase createHabitUseCase;
  late UpdateHabitUseCase updateHabitUseCase;
  late CompleteHabitUseCase completeHabitUseCase;
  late UpdateHabitCompletionLogUseCase updateLogUseCase;
  late DeleteHabitCompletionLogUseCase deleteLogUseCase;
  late UndoHabitCompletionLogDeletionUseCase undoDeleteLogUseCase;
  late ResetHabitUseCase resetHabitUseCase;
  late UnlinkPremadeHabitUseCase unlinkPremadeUseCase;

  late UserRepository mockUserRepository;
  late AuthRepository mockAuthRepository;
  late AnalyticsService mockAnalyticsService;
  late UserEventQueuer mockUserEventQueuer;
  late ReconcileHabitNotificationsUseCase mockReconcileNotifs;
  late CancelHabitReminderUseCase mockCancelReminder;
  late CompleteChecklistItemUseCase mockCompleteChecklist;
  late CheckHabitSlotLimitUseCase mockSlotLimit;
  late JournalEntryRepository mockJournalRepository;
  late EncryptionService mockEncryptionService;

  Future<void> setUp() async {
    LoggerService.isTestMode = true;
    initTestEnvironment();

    database = AppDatabase.forTesting();
    // Drift's beforeOpen fires lazily, force seedDefaultData now so global
    // units are available.
    await database.customSelect('SELECT 1').get();

    _wireDaosAndUnitOfWork();
    _registerEncryptionService();
    _setUpTestUser();
    await _seedTestUserRow();
    _wireMocks();
    _wireRepositories();
    _wireUseCases();
    _stubMockDefaults();
    await _seedCustomPublishedPremadeHabit();
  }

  Future<void> tearDown() async {
    dayChangeService.dispose();
    await database.close();
    MockableDate.resetTestNow();
    CurrentUserService.testAuthOverride = null;
    if (GetIt.I.isRegistered<EncryptionService>()) {
      GetIt.I.unregister<EncryptionService>();
    }
  }

  void advanceTo(DateTime when) => MockableDate.setTestNow(when);

  // Adopts the seeded custom-published premade. The premade accepts weight
  // units, so chosenUnit must be grams or kg.
  Future<Habit> adoptPremade({
    required HabitUnit chosenUnit,
    required HabitUnit chosenGoalUnit,
    required double completionGoal,
    GoalIntervalType goalIntervalType = GoalIntervalType.perDay,
    ShowHabitIntervalType showHabitIntervalType = ShowHabitIntervalType.daily,
    String showHabitOnDays = '1,2,3,4,5,6,7',
    HabitCategoryType category = HabitCategoryType.fitness,
    DateTime? startDate,
  }) async {
    final result = await createHabitUseCase(
      HabitCreationDto(
        name: 'Strength Training',
        description: 'Lift heavy things.',
        isBadHabit: false,
        category: category,
        habitUnitChoice: ExistingHabitUnit(chosenUnit),
        goalUnitChoice: ExistingHabitUnit(chosenGoalUnit),
        goalIntervalType: goalIntervalType,
        showHabitIntervalType: showHabitIntervalType,
        showHabitOnDays: showHabitOnDays,
        completionGoal: completionGoal,
        iconCode: HabitIconKey.star.name,
        startDate: startDate ?? MockableDate.localNow(),
        premadeHabitId: testPremadeHabitId,
      ),
    );
    final id = _unwrap(result, 'adoptPremade');
    return getHabit(id);
  }

  Future<Habit> createCustomHabit({
    required HabitUnit habitUnit,
    required HabitUnit goalUnit,
    required double completionGoal,
    String name = 'Custom Habit',
    GoalIntervalType goalIntervalType = GoalIntervalType.perDay,
    ShowHabitIntervalType showHabitIntervalType = ShowHabitIntervalType.daily,
    String showHabitOnDays = '1,2,3,4,5,6,7',
    HabitCategoryType category = HabitCategoryType.fitness,
    bool isBadHabit = false,
    DateTime? startDate,
  }) async {
    final result = await createHabitUseCase(
      HabitCreationDto(
        name: name,
        description: 'Test habit',
        isBadHabit: isBadHabit,
        category: category,
        habitUnitChoice: ExistingHabitUnit(habitUnit),
        goalUnitChoice: ExistingHabitUnit(goalUnit),
        goalIntervalType: goalIntervalType,
        showHabitIntervalType: showHabitIntervalType,
        showHabitOnDays: showHabitOnDays,
        completionGoal: completionGoal,
        iconCode: HabitIconKey.star.name,
        startDate: startDate ?? MockableDate.localNow(),
      ),
    );
    final id = _unwrap(result, 'createCustomHabit');
    return getHabit(id);
  }

  Future<HabitCompletionLog> log({
    required Habit habit,
    required double value,
    required HabitUnit asUnit,
    DateTime? at,
    String? note,
  }) async {
    final when = at ?? MockableDate.localNow();
    final result = await completeHabitUseCase(
      HabitCompletionLogDto(
        habit: habit,
        habitUnit: asUnit,
        quantity: value,
        logTime: when,
        note: note,
      ),
    );
    _unwrap(result, 'log');
    final fresh = await getHabit(habit.id);
    return fresh.completionLogs.firstWhere(
      (l) =>
          l.logValue == value &&
          l.logTime.millisecondsSinceEpoch == when.millisecondsSinceEpoch,
      orElse: () => fresh.completionLogs.last,
    );
  }

  Future<void> editLog(
    HabitCompletionLog log, {
    required double newValue,
    String? newNote,
  }) async {
    final result = await updateLogUseCase(
      log.copyWith(
        logValue: newValue,
        logNote: newNote ?? log.logNote,
      ),
    );
    _unwrap(result, 'editLog');
  }

  Future<void> deleteLog(
    HabitCompletionLog log, {
    required bool isBadHabit,
  }) async {
    final result = await deleteLogUseCase(
      (logId: log.id, isBadHabit: isBadHabit),
    );
    _unwrap(result, 'deleteLog');
  }

  Future<void> undoDeleteLog({
    required String logId,
    required bool isBadHabit,
  }) async {
    final result = await undoDeleteLogUseCase(
      UndoHabitCompletionLogDeletionDto(
        logId: logId,
        isBadHabit: isBadHabit,
      ),
    );
    _unwrap(result, 'undoDeleteLog');
  }

  Future<Habit> updateHabit(HabitModificationDto dto) async {
    final result = await updateHabitUseCase(dto);
    _unwrap(result, 'updateHabit');
    return getHabit(dto.originalHabit.id);
  }

  Future<void> resetHabit(Habit habit) async {
    final result = await resetHabitUseCase(habit);
    _unwrap(result, 'resetHabit');
  }

  Future<void> unlinkPremade(Habit habit) async {
    final result = await unlinkPremadeUseCase(habit);
    _unwrap(result, 'unlinkPremade');
  }

  Future<Habit> getHabit(String id) async {
    final stream = habitRepository.getHydratedStream().getValue()!;
    final habits = await stream.first;
    return habits.firstWhere(
      (h) => h.id == id,
      orElse: () => throw StateError('Habit $id not found in hydrated stream'),
    );
  }

  Future<HabitInterval?> currentInterval(String habitId) async {
    final habit = await getHabit(habitId);
    return habit.getCurrentInterval();
  }

  Future<List<HabitInterval>> allIntervals(String habitId) async {
    final habit = await getHabit(habitId);
    return habit.habitIntervals;
  }

  Future<HabitStatus> statusForDay(String habitId, DateTime date) async {
    final habit = await getHabit(habitId);
    final result = habitService.getHabitStatusForDay(habit: habit, date: date);
    return switch (result) {
      Success(:final value) => value,
      Failure(:final message) => throw StateError(
        'statusForDay failed for $habitId on $date: $message',
      ),
    };
  }

  Future<int> streakNow(String habitId) async {
    final habit = await getHabit(habitId);
    final result = streakService.getCurrentStreak(habit);
    return switch (result) {
      Success(:final value) => value,
      Failure() => 0,
    };
  }

  Future<Soldier?> soldierForHabit(String habitId) async {
    final habit = await getHabit(habitId);
    return habit.soldier;
  }

  Future<PremadeHabit?> getPremadeHabit(String id) async {
    final result = await premadeHabitRepository.getById(id);
    return switch (result) {
      Success(:final value) => value,
      Failure() => null,
    };
  }

  Future<HabitUnit> unitById(String id) async {
    final result = await habitUnitRepository.getSnapshot();
    final units = switch (result) {
      Success(:final value) => value,
      Failure() => throw StateError('Failed to read units'),
    };
    return units.firstWhere(
      (u) => u.id == id,
      orElse: () => throw StateError('Unit $id not found'),
    );
  }

  void _wireDaosAndUnitOfWork() {
    habitDao = database.habitDao;
    habitIntervalsDao = database.habitIntervalsDao;
    habitCompletionLogsDao = database.habitCompletionLogsDao;
    habitUnitsDao = database.habitUnitsDao;
    premadeHabitsDao = PremadeHabitsDao(database);
    soldierDao = database.soldierDao;
    userEventsDao = database.userEventsDao;
    goalHabitConnectorDao = database.goalHabitConnectorDao;
    unitOfWork = DriftUnitOfWork(database);
    dayChangeService = DayChangeService();
  }

  void _registerEncryptionService() {
    final mock = _MockEncryptionService();
    when(() => mock.encrypt(any())).thenAnswer(
      (invocation) async => invocation.positionalArguments[0] as String,
    );
    when(() => mock.decrypt(any())).thenAnswer(
      (invocation) async => invocation.positionalArguments[0] as String,
    );
    mockEncryptionService = mock;
    if (GetIt.I.isRegistered<EncryptionService>()) {
      GetIt.I.unregister<EncryptionService>();
    }
    GetIt.I.registerSingleton<EncryptionService>(mockEncryptionService);
  }

  void _setUpTestUser() {
    final mockUser = MockUser(
      uid: testUserId,
      email: 'test@scope.test',
      displayName: 'Test User',
    );
    CurrentUserService.testAuthOverride = MockFirebaseAuth(
      mockUser: mockUser,
      signedIn: true,
    );
  }

  // Test user row in users_table so child-table FKs referencing userId work.
  Future<void> _seedTestUserRow() async {
    await database.customStatement('''
      INSERT INTO users_table (
        id, user_name, email, is_anonymous, gold_amount, exp_amount,
        silver_amount, armor, strength, intelligence, speed, luck, vitality,
        real_life_strength, real_life_intelligence, real_life_social,
        real_life_vitality, real_life_clarity, real_life_charisma,
        real_life_willpower, has_completed_checklist,
        created_at, updated_at_utc, needs_sync, is_deleted
      ) VALUES (
        '$testUserId', 'testuser', 'test@scope.test', 0, 100000, 1000000,
        0, 0, 0, 0, 0, 0, 0,
        50, 50, 50, 50, 50, 50, 50, 0,
        ${DateTime(2026).millisecondsSinceEpoch ~/ 1000},
        ${DateTime.utc(2026).millisecondsSinceEpoch ~/ 1000},
        0, 0
      )
    ''');
  }

  void _wireMocks() {
    mockUserRepository = _MockUserRepository();
    mockAuthRepository = _MockAuthRepository();
    mockAnalyticsService = _MockAnalyticsService();
    mockUserEventQueuer = _MockUserEventQueuer();
    mockReconcileNotifs = _MockReconcileHabitNotificationsUseCase();
    mockCancelReminder = _MockCancelHabitReminderUseCase();
    mockCompleteChecklist = _MockCompleteChecklistItemUseCase();
    mockSlotLimit = _MockCheckHabitSlotLimitUseCase();
    mockJournalRepository = _MockJournalEntryRepository();
  }

  void _wireRepositories() {
    habitUnitRepository = HabitUnitRepositoryImpl(habitUnitsDao);
    habitIntervalRepository = HabitIntervalRepositoryImpl(habitIntervalsDao);
    habitCompletionLogRepository = HabitCompletionLogRepositoryImpl(
      habitCompletionLogsDao,
      mockAuthRepository,
    );
    soldierRepository = SoldierRepositoryImpl(soldierDao);
    userEventRepository = UserEventRepositoryImpl(userEventsDao);
    goalHabitConnectorRepository = GoalHabitConnectorRepositoryImpl(
      goalHabitConnectorDao,
    );

    habitRepository = HabitRepositoryImpl(
      habitDao,
      mockEncryptionService,
      habitUnitRepository,
      habitIntervalRepository,
      habitCompletionLogRepository,
      soldierRepository,
      dayChangeService,
    );

    premadeHabitRepository = PremadeHabitRepositoryImpl(
      premadeHabitsDao,
      habitUnitRepository,
      habitIntervalRepository,
      mockUserRepository,
    );

    habitService = HabitService();
    streakService = StreakService();
  }

  void _wireUseCases() {
    createHabitUseCase = CreateHabitUseCase(
      habitRepository,
      habitUnitRepository,
      habitIntervalRepository,
      userEventRepository,
      premadeHabitRepository,
      soldierRepository,
      goalHabitConnectorRepository,
      unitOfWork,
      mockAnalyticsService,
      mockCompleteChecklist,
      mockReconcileNotifs,
      mockSlotLimit,
    );

    updateHabitUseCase = UpdateHabitUseCase(
      habitRepository,
      habitUnitRepository,
      habitIntervalRepository,
      habitCompletionLogRepository,
      unitOfWork,
      mockReconcileNotifs,
    );

    completeHabitUseCase = CompleteHabitUseCase(
      habitCompletionLogRepository,
      mockJournalRepository,
      mockUserRepository,
      mockAnalyticsService,
      mockUserEventQueuer,
      mockCancelReminder,
      mockReconcileNotifs,
      mockCompleteChecklist,
    );

    updateLogUseCase = UpdateHabitCompletionLogUseCase(
      habitCompletionLogRepository: habitCompletionLogRepository,
    );

    deleteLogUseCase = DeleteHabitCompletionLogUseCase(
      habitCompletionLogRepository: habitCompletionLogRepository,
      userRepository: mockUserRepository,
      completionEventService: mockUserEventQueuer,
    );

    undoDeleteLogUseCase = UndoHabitCompletionLogDeletionUseCase(
      habitCompletionLogRepository: habitCompletionLogRepository,
      userRepository: mockUserRepository,
      completionEventService: mockUserEventQueuer,
      unitOfWork: unitOfWork,
    );

    resetHabitUseCase = ResetHabitUseCase(
      habitIntervalRepository: habitIntervalRepository,
      habitCompletionLogRepository: habitCompletionLogRepository,
      unitOfWork: unitOfWork,
    );

    unlinkPremadeUseCase = UnlinkPremadeHabitUseCase(
      habitRepository: habitRepository,
      habitIntervalRepository: habitIntervalRepository,
      userEventRepository: userEventRepository,
      premadeHabitRepository: premadeHabitRepository,
      habitUnitRepository: habitUnitRepository,
      unitOfWork: unitOfWork,
    );
  }

  void _stubMockDefaults() {
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        silverAmount: any(named: 'silverAmount'),
        reason: any(named: 'reason'),
      ),
    ).thenAnswer((_) async {});

    when(() => mockReconcileNotifs()).thenAnswer((_) async {});
    when(() => mockCancelReminder()).thenAnswer((_) async {});

    when(
      () => mockCompleteChecklist(any()),
    ).thenAnswer((_) async => const Success(null));

    when(
      () => mockSlotLimit(any()),
    ).thenAnswer((_) async => const Success(true));

    // Empty hydrated stream so the stat daily cap reads 0.
    when(mockJournalRepository.getHydratedStream).thenReturn(
      Success(BehaviorSubject<List<JournalEntry>>.seeded(const []).stream),
    );

    when(
      () => mockAuthRepository.isSignedIn(),
    ).thenAnswer((_) async => const Success(true));
    when(
      mockAuthRepository.getCurrentUserId,
    ).thenReturn(const Success(testUserId));
    when(mockAuthRepository.getCurrentUserIdOrThrow).thenReturn(testUserId);

    // Plentiful gold so past-date affordability checks never fail, high XP
    // for level gating.
    final stubUser = AppUser(
      id: testUserId,
      userName: 'testuser',
      isAnonymous: false,
      email: 'test@scope.test',
      isDeleted: false,
      goldAmount: 100000,
      expAmount: 1000000,
      avatarClass: AvatarClass.knight,
    );
    when(
      () => mockUserRepository.getCurrentUser(),
    ).thenAnswer((_) async => Success(stubUser));
    when(
      () => mockUserRepository.grantGold(any()),
    ).thenAnswer((_) async => Success(stubUser));
    when(
      () => mockUserRepository.grantExp(any()),
    ).thenAnswer((_) async => Success(stubUser));
    when(
      () => mockUserRepository.grantSilver(any()),
    ).thenAnswer((_) async => Success(stubUser));
  }

  // Seeds the Strength Training premade. Author makes it custom-published,
  // which is the only kind that can be unlinked.
  Future<void> _seedCustomPublishedPremadeHabit() async {
    final kgUnit = await unitById(DefaultDbData.unitKgId);

    // Author user row, premade_habits_table.author_id FKs users_table.id.
    await database.customStatement('''
      INSERT INTO users_table (
        id, user_name, email, is_anonymous, gold_amount, exp_amount,
        silver_amount, armor, strength, intelligence, speed, luck, vitality,
        real_life_strength, real_life_intelligence, real_life_social,
        real_life_vitality, real_life_clarity, real_life_charisma,
        real_life_willpower, has_completed_checklist,
        created_at, updated_at_utc, needs_sync, is_deleted
      ) VALUES (
        '$testPremadeAuthorId', 'premade-author', 'author@scope.test', 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0,
        50, 50, 50, 50, 50, 50, 50, 0,
        ${DateTime(2026).millisecondsSinceEpoch ~/ 1000},
        ${DateTime.utc(2026).millisecondsSinceEpoch ~/ 1000},
        0, 0
      )
    ''');

    final fakeAuthor = AppUser(
      id: testPremadeAuthorId,
      userName: 'premade-author',
      isAnonymous: false,
      email: 'author@scope.test',
      isDeleted: false,
      goldAmount: 0,
      expAmount: 0,
    );

    // Template interval (isTemplate=true, habitId=null), referenced by the
    // premade via interval_id.
    final templateInterval = HabitInterval(
      id: testPremadeIntervalId,
      goalIntervalType: GoalIntervalType.perDay,
      showHabitIntervalType: ShowHabitIntervalType.daily,
      showHabitOnDays: '1,2,3,4,5,6,7',
      completionGoal: 2,
      habitUnitId: kgUnit.id,
      goalUnitId: kgUnit.id,
      isTemplate: true,
      isDeleted: false,
      startDate: DateTime(2025),
      createdAt: DateTime(2025),
    );
    await habitIntervalRepository.create(templateInterval);

    // habitIntervals must include the template, the mapper writes its id
    // into the non-nullable interval_id column.
    await premadeHabitRepository.create(
      PremadeHabit(
        id: testPremadeHabitId,
        name: 'Strength Training',
        description: 'Lift heavy things.',
        isBadHabit: false,
        categoryType: HabitCategoryType.fitness,
        habitUnit: kgUnit,
        habitIntervals: [templateInterval],
        acceptedUnitType: UnitType.weight,
        habitIcon: HabitIconKey.star,
        author: fakeAuthor,
        isDeleted: false,
      ),
    );
  }

  T _unwrap<T>(Result<T> result, String op) {
    return switch (result) {
      Success(:final value) => value,
      Failure(:final message) => throw StateError('$op failed: $message'),
    };
  }
}

// Builds a HabitModificationDto for an existing habit so tests do not have
// to repeat originalHabit.
HabitModificationDto modDto(
  Habit habit, {
  required bool fromNowOn,
  double? completionGoal,
  HabitUnitChoice? habitUnitChoice,
  HabitUnitChoice? goalUnitChoice,
  GoalIntervalType? goalIntervalType,
  ShowHabitIntervalType? showHabitIntervalType,
  String? showHabitOnDays,
  DateTime? endDate,
}) => HabitModificationDto(
  originalHabit: habit,
  fromNowOn: fromNowOn,
  completionGoal: completionGoal,
  habitUnitChoice: habitUnitChoice,
  goalUnitChoice: goalUnitChoice,
  goalIntervalType: goalIntervalType,
  showHabitIntervalType: showHabitIntervalType,
  showHabitOnDays: showHabitOnDays,
  endDate: endDate,
);

// Keeps the Drift Value import alive for future companion-based seeding.
// ignore: unused_element
Value<T> _keepValueAlive<T>(Value<T> v) => v;
