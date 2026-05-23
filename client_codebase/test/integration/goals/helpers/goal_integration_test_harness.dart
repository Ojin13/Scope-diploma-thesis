import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/goals/data/repository/goal_habit_connector_repository_impl.dart';
import 'package:scope/features/goals/data/repository/goal_repository_impl.dart';
import 'package:scope/features/goals/data/repository/infocard_repository_impl.dart';
import 'package:scope/features/goals/data/repository/premade_goal_guided_journal_repository_impl.dart';
import 'package:scope/features/goals/data/repository/premade_goal_repository_impl.dart';
import 'package:scope/features/goals/data/repository/premade_infocard_repository_impl.dart';
import 'package:scope/features/goals/data/repository/premade_task_repository_impl.dart';
import 'package:scope/features/goals/data/repository/task_goal_connector_repository_impl.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_habit_connector_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';
import 'package:scope/features/goals/domain/services/premade_task_creator_service.dart';
import 'package:scope/features/goals/domain/usecases/auto_complete_leaf_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/auto_unlock_sub_goals_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/clone_premade_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_next_sub_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/delete_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/crud/unlock_sub_goal_early_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/clone_premade_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/delete_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/goals/domain/usecases/handle_goal_post_completion_usecase.dart';
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart';
import 'package:scope/features/goals/domain/usecases/trigger_goal_completion_usecase.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/journal/data/repository/journal_entry_repository_impl.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/repository/guided_journal_question_set_repository.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_repository.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope/features/tasks/data/repository/task_repository_impl.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_habit_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/infocard_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_guided_journal_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_infocard_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_task_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/task_goal_connector_dao.dart';
import 'package:scope_core/layers/data/local/daos/journal/journal_entry_dao.dart';
import 'package:scope_core/layers/data/local/daos/tasks/task_dao.dart';
import 'package:scope_core/layers/data/local/daos/tasks/time_period_dao.dart';
import 'package:scope_core/layers/data/local/drift_unit_of_work.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/repository/time_period/time_period_repository_impl.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../helpers/test_helpers.dart';
import 'test_premade_goal_fixture.dart';

class _MockAnalyticsService extends Mock implements AnalyticsService {}

class _MockUserEventQueuer extends Mock implements UserEventQueuer {}

class _MockUserRepository extends Mock implements UserRepository {}

class _MockCompleteChecklistItemUseCase extends Mock
    implements CompleteChecklistItemUseCase {}

class _MockEncryptionService extends Mock implements EncryptionService {}

class _MockHabitRepository extends Mock implements HabitRepository {}

class _MockDungeonFightRepository extends Mock
    implements DungeonFightRepository {}

class _MockPremadeDungeonRepository extends Mock
    implements PremadeDungeonRepository {}

class _MockGuidedJournalQuestionSetRepository extends Mock
    implements GuidedJournalQuestionSetRepository {}

class _MockPremadeHabitRepository extends Mock
    implements PremadeHabitRepository {}

class _MockPremadeGoalHabitConnectorRepository extends Mock
    implements PremadeGoalHabitConnectorRepository {}

class _MockNotificationRepository extends Mock
    implements NotificationRepository {}

class _MockReconcileRetrospectionNotificationsUseCase extends Mock
    implements ReconcileRetrospectionNotificationsUseCase {}

class _MockProjectRepository extends Mock implements ProjectRepository {}

class _MockUserEventRepository extends Mock implements UserEventRepository {}

// Real repos, DAOs, and use-cases against an in-memory Drift DB.
// Only the external boundary is mocked.
class GoalIntegrationTestHarness {
  static const _testUserId = 'test-user-id';

  late AppDatabase database;

  late ClonePremadeGoalUseCase cloneGoalUseCase;
  late CreateNextSubGoalUseCase createNextSubGoalUseCase;
  late AutoUnlockSubGoalsUsecase autoUnlockUseCase;
  late TriggerGoalCompletionUsecase triggerCompletionUseCase;
  late UnlockSubGoalEarlyUseCase unlockSubGoalEarlyUseCase;
  late DeleteGoalUsecase deleteGoalUseCase;
  late CheckLeafGoalAutoCompletionUsecase checkAutoCompletionUseCase;

  late GoalRepository goalRepository;
  late PremadeGoalRepository premadeGoalRepository;
  late TaskRepositoryImpl _taskRepo;
  late InfocardRepositoryImpl _infocardRepo;

  late AnalyticsService mockAnalyticsService;
  late UserEventQueuer mockUserEventQueuer;
  late UserRepository mockUserRepository;
  late ReconcileRetrospectionNotificationsUseCase
  mockReconcileRetrospectionNotifications;
  late DungeonFightRepository _mockDungeonFightRepo;
  late PremadeDungeonRepository _mockPremadeDungeonRepo;

  Future<void> setUp() async {
    LoggerService.isTestMode = true;
    initTestEnvironment();

    database = AppDatabase.forTesting();
    await database.seedDefaultData();
    await TestPremadeGoalFixture.seed(database);
    await _seedTestUser();

    _setUpTestUser();
    _registerEncryptionService();
    _wireDependencies();
    _stubMockDefaults();
  }

  Future<void> tearDown() async {
    await database.close();
    MockableDate.resetTestNow();
    CurrentUserService.testAuthOverride = null;
    if (GetIt.I.isRegistered<EncryptionService>()) {
      GetIt.I.unregister<EncryptionService>();
    }
  }

  void setTime(DateTime dateTime) {
    MockableDate.setTestNow(dateTime);
  }

  Future<List<Goal>> getAllGoals() async {
    final streamResult = goalRepository.getHydratedStream();
    final allGoals = await streamResult.getValue()!.first;
    return allGoals.where((g) => g.parentGoal == null).toList();
  }

  Future<List<Goal>> getChildGoals(String parentGoalId) async {
    final goals = await getAllGoals();
    return _findById(goals, parentGoalId)?.subGoals ?? [];
  }

  Future<Goal?> findGoalByPremadeId(String premadeGoalId) async {
    final goals = await getAllGoals();
    return _findByPremadeId(goals, premadeGoalId);
  }

  Future<Goal?> findGoalById(String goalId) async {
    final goals = await getAllGoals();
    return _findById(goals, goalId);
  }

  Future<List<PremadeGoal>> getAllPremadeGoals() async {
    final streamResult = premadeGoalRepository.getHydratedStream();
    return streamResult.getValue()!.first;
  }

  Future<int> countAllGoals() async {
    final goals = await getAllGoals();
    return _countRecursively(goals);
  }

  Future<Result<void>> cloneTestGoal({DateTime? startDate}) async {
    final premadeGoals = await getAllPremadeGoals();
    final testGoal = premadeGoals.firstWhere(
      (pg) => pg.id == TestPremadeGoalFixture.rootId,
    );

    return cloneGoalUseCase(
      ClonePremadeGoalDto(
        premadeGoal: testGoal,
        startDate: startDate,
      ),
    );
  }

  Future<Result<void>> completeGoal(Goal goal) {
    return triggerCompletionUseCase(
      GoalCompletionDto(goal: goal, isCompleted: true),
    );
  }

  Future<Result<void>> uncompleteGoal(Goal goal) {
    return triggerCompletionUseCase(
      GoalCompletionDto(goal: goal, isCompleted: false),
    );
  }

  Future<Result<void>> deleteGoal(
    Goal goal, {
    bool deleteConnectedTasks = true,
  }) {
    return deleteGoalUseCase(
      DeleteGoalDto(goal: goal, deleteConnectedTasks: deleteConnectedTasks),
    );
  }

  Future<Result<void>> cloneUnorderedGoal({DateTime? startDate}) async {
    final premadeGoals = await getAllPremadeGoals();
    final testGoal = premadeGoals.firstWhere(
      (pg) => pg.id == TestPremadeGoalFixture.unorderedWeekId,
    );

    return cloneGoalUseCase(
      ClonePremadeGoalDto(
        premadeGoal: testGoal,
        startDate: startDate,
      ),
    );
  }

  Future<void> readAllInfocards(Goal goal) async {
    for (final infocard in goal.connectedInfocards) {
      await _infocardRepo.update(infocard.copyWith(isRead: true));
    }
  }

  Future<Result<void>> runAutoUnlock() {
    return autoUnlockUseCase(NoParams());
  }

  // Returns the auto-completed goal, or null if nothing auto-completed.
  Future<Goal?> completeTaskAndCheckAutoComplete(
    Task task, {
    required String goalId,
  }) async {
    final updatedTask = task.copyWith(isCompleted: true);
    final updateResult = await _taskRepo.update(updatedTask);
    if (updateResult is Failure) {
      throw Exception('Failed to complete task: ${task.name}');
    }

    final checkResult = await checkAutoCompletionUseCase(goalId);
    if (checkResult is Failure) return null;

    final goalToComplete = checkResult.getValue();
    if (goalToComplete == null) return null;

    await triggerCompletionUseCase(
      GoalCompletionDto(goal: goalToComplete, isCompleted: true),
    );

    return goalToComplete;
  }

  void _setUpTestUser() {
    final mockUser = MockUser(uid: 'test-user-id');
    final mockAuth = MockFirebaseAuth(mockUser: mockUser, signedIn: true);
    CurrentUserService.testAuthOverride = mockAuth;
  }

  // Satisfies foreign key constraints on userId columns.
  Future<void> _seedTestUser() async {
    await database.customStatement('''
      INSERT INTO users_table (
        id, user_name, email, is_anonymous, gold_amount, exp_amount,
        armor, strength, intelligence, speed, luck, vitality,
        real_life_strength, real_life_intelligence, real_life_social,
        real_life_vitality, real_life_clarity, real_life_charisma,
        real_life_willpower, has_completed_checklist,
        created_at, updated_at_utc, needs_sync, is_deleted
      ) VALUES (
        '$_testUserId', 'test-user', 'test@test.com', 0, 1000, 0,
        0, 0, 0, 0, 0, 0,
        50, 50, 50, 50, 50, 50, 50, 0,
        ${DateTime(2026).millisecondsSinceEpoch ~/ 1000},
        ${DateTime.utc(2026).millisecondsSinceEpoch ~/ 1000},
        0, 0
      )
    ''');
  }

  void _registerEncryptionService() {
    final mockEncryption = _MockEncryptionService();

    // Passthrough so source factories that resolve EncryptionService work.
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

  void _wireDependencies() {
    final goalDao = GoalDao(database);
    final taskDao = TaskDao(database);
    final timePeriodDao = TimePeriodDao(database);
    final taskGoalConnectorDao = TaskGoalConnectorDao(database);
    final infocardDao = InfocardDao(database);
    final goalHabitConnectorDao = GoalHabitConnectorDao(database);
    final premadeGoalDao = PremadeGoalDao(database);
    final premadeTaskDao = PremadeTaskDao(database);
    final premadeInfocardDao = PremadeInfocardDao(database);
    final premadeGuidedJournalDao = PremadeGoalGuidedJournalDao(database);
    final journalEntryDao = JournalEntryDao(database);

    mockAnalyticsService = _MockAnalyticsService();
    mockUserEventQueuer = _MockUserEventQueuer();
    mockUserRepository = _MockUserRepository();
    mockReconcileRetrospectionNotifications =
        _MockReconcileRetrospectionNotificationsUseCase();
    when(
      () => mockReconcileRetrospectionNotifications(),
    ).thenAnswer((_) async {});
    when(
      () => mockReconcileRetrospectionNotifications(),
    ).thenAnswer((_) async {});
    final mockChecklistUseCase = _MockCompleteChecklistItemUseCase();
    when(() => mockChecklistUseCase(any())).thenAnswer(
      (_) async => const Success(null),
    );

    // Empty BehaviorSubject streams keep the CombineLatest hydration alive
    // for features the test data doesn't exercise.
    final mockHabitRepo = _MockHabitRepository();
    when(mockHabitRepo.getStream).thenReturn(
      Success(BehaviorSubject.seeded(<Habit>[]).stream),
    );

    final mockQuestionSetRepo = _MockGuidedJournalQuestionSetRepository();
    when(mockQuestionSetRepo.getStream).thenReturn(
      Success(BehaviorSubject.seeded(<GuidedJournalQuestionSet>[]).stream),
    );

    final mockPremadeHabitRepo = _MockPremadeHabitRepository();
    when(mockPremadeHabitRepo.getStream).thenReturn(
      Success(BehaviorSubject.seeded(<PremadeHabit>[]).stream),
    );

    final mockPremadeGoalHabitConnectorRepo =
        _MockPremadeGoalHabitConnectorRepository();
    when(mockPremadeGoalHabitConnectorRepo.getStream).thenReturn(
      Success(BehaviorSubject.seeded(<PremadeGoalHabitConnection>[]).stream),
    );

    final timePeriodRepo = TimePeriodRepositoryImpl(
      timePeriodDao,
      GetIt.I<EncryptionService>(),
    );

    final taskGoalConnectorRepo = TaskGoalConnectorRepositoryImpl(
      taskGoalConnectorDao,
    );

    _infocardRepo = InfocardRepositoryImpl(infocardDao);
    final infocardRepo = _infocardRepo;

    final mockProjectRepo = _MockProjectRepository();
    when(
      mockProjectRepo.getStream,
    ).thenReturn(Success(BehaviorSubject<List<Project>>.seeded(const [])));

    _taskRepo = TaskRepositoryImpl(
      taskDao,
      timePeriodRepo,
      taskGoalConnectorRepo,
      mockProjectRepo,
    );

    final goalHabitConnectorRepo = GoalHabitConnectorRepositoryImpl(
      goalHabitConnectorDao,
    );

    final premadeTaskRepo = PremadeTaskRepositoryImpl(premadeTaskDao);
    final premadeInfocardRepo = PremadeInfocardRepositoryImpl(
      premadeInfocardDao,
    );
    final premadeGuidedJournalRepo = PremadeGoalGuidedJournalRepositoryImpl(
      premadeGuidedJournalDao,
      mockQuestionSetRepo,
    );

    final journalEntryRepo = JournalEntryRepositoryImpl(
      journalEntryDao,
      timePeriodRepo,
    );

    _mockDungeonFightRepo = _MockDungeonFightRepository();
    _mockPremadeDungeonRepo = _MockPremadeDungeonRepository();

    goalRepository = GoalRepositoryImpl(
      goalDao,
      timePeriodRepo,
      _taskRepo,
      taskGoalConnectorRepo,
      infocardRepo,
      mockHabitRepo,
      goalHabitConnectorRepo,
      premadeGuidedJournalRepo,
      journalEntryRepo,
      _mockDungeonFightRepo,
      _mockPremadeDungeonRepo,
    );

    premadeGoalRepository = PremadeGoalRepositoryImpl(
      premadeGoalDao,
      premadeTaskRepo,
      premadeInfocardRepo,
      premadeGuidedJournalRepo,
      mockPremadeHabitRepo,
      mockPremadeGoalHabitConnectorRepo,
    );

    final unitOfWork = DriftUnitOfWork(database);

    final earlySubGoalUnlockService = EarlySubGoalUnlockService(
      timePeriodRepo,
    );

    final premadeTaskCreatorService = PremadeTaskCreatorService(
      _taskRepo,
      taskGoalConnectorRepo,
      infocardRepo,
    );

    createNextSubGoalUseCase = CreateNextSubGoalUseCase(
      goalRepository,
      timePeriodRepo,
      premadeTaskCreatorService,
      unitOfWork,
      earlySubGoalUnlockService,
      mockReconcileRetrospectionNotifications,
      mockAnalyticsService,
    );

    final mockUserEventRepository = _MockUserEventRepository();
    when(() => mockUserEventRepository.create(any())).thenAnswer(
      (_) async => Success(
        UserEvent(
          id: 'evt',
          eventType: UserEventType.premadeGoalChange,
          eventData: '{}',
          isDeleted: false,
        ),
      ),
    );

    cloneGoalUseCase = ClonePremadeGoalUseCase(
      goalRepository,
      premadeGoalRepository,
      timePeriodRepo,
      unitOfWork,
      mockAnalyticsService,
      premadeTaskCreatorService,
      mockChecklistUseCase,
      createNextSubGoalUseCase,
      mockReconcileRetrospectionNotifications,
      mockUserEventRepository,
    );

    autoUnlockUseCase = AutoUnlockSubGoalsUsecase(
      goalRepository,
      premadeGoalRepository,
      createNextSubGoalUseCase,
      earlySubGoalUnlockService,
    );

    final mockNotificationRepo = _MockNotificationRepository();
    when(() => mockNotificationRepo.cancelNotification(any())).thenAnswer(
      (_) async {},
    );

    final handleGoalPostCompletionUseCase = HandleGoalPostCompletionUseCase(
      goalRepository,
      premadeGoalRepository,
      earlySubGoalUnlockService,
      createNextSubGoalUseCase,
    );

    triggerCompletionUseCase = TriggerGoalCompletionUsecase(
      goalRepository,
      mockUserRepository,
      mockUserEventQueuer,
      mockAnalyticsService,
      handleGoalPostCompletionUseCase,
      mockReconcileRetrospectionNotifications,
    );

    unlockSubGoalEarlyUseCase = UnlockSubGoalEarlyUseCase(
      mockUserRepository,
      mockUserEventQueuer,
      createNextSubGoalUseCase,
    );

    deleteGoalUseCase = DeleteGoalUsecase(
      goalRepository,
      unitOfWork,
      mockAnalyticsService,
      infocardRepo,
      goalHabitConnectorRepo,
      taskGoalConnectorRepo,
      _taskRepo,
      journalEntryRepo,
      mockReconcileRetrospectionNotifications,
      premadeGoalRepository,
      mockUserEventRepository,
    );

    checkAutoCompletionUseCase = CheckLeafGoalAutoCompletionUsecase(
      goalRepository,
    );
  }

  void _stubMockDefaults() {
    when(_mockDungeonFightRepo.getStream).thenReturn(
      Success(BehaviorSubject.seeded(<DungeonFight>[]).stream),
    );
    when(_mockPremadeDungeonRepo.getStream).thenReturn(
      Success(BehaviorSubject.seeded(<PremadeDungeon>[]).stream),
    );
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer(
      (_) async {},
    );
    when(
      () => mockUserRepository.grantExp(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockUserRepository.grantGold(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async => const Success(null));
  }

  Goal? _findById(List<Goal> goals, String goalId) {
    for (final goal in goals) {
      if (goal.id == goalId) return goal;
      final found = _findById(goal.subGoals, goalId);
      if (found != null) return found;
    }
    return null;
  }

  Goal? _findByPremadeId(List<Goal> goals, String premadeGoalId) {
    for (final goal in goals) {
      if (goal.premadeGoalId == premadeGoalId) return goal;
      final found = _findByPremadeId(goal.subGoals, premadeGoalId);
      if (found != null) return found;
    }
    return null;
  }

  int _countRecursively(List<Goal> goals) {
    var count = goals.length;
    for (final goal in goals) {
      count += _countRecursively(goal.subGoals);
    }
    return count;
  }
}
