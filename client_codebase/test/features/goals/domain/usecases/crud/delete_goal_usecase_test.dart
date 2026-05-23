import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/usecases/crud/delete_goal_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late DeleteGoalUsecase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockInfocardRepository mockInfocardRepository;
  late MockGoalHabitConnectorRepository mockGoalHabitConnectorRepository;
  late MockTaskGoalConnectorRepository mockTaskGoalConnectorRepository;
  late MockTaskRepository mockTaskRepository;
  late MockJournalEntryRepository mockJournalEntryRepository;
  late MockReconcileRetrospectionNotificationsUseCase mockReconcile;
  late MockPremadeGoalRepository mockPremadeGoalRepository;
  late MockUserEventRepository mockUserEventRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockInfocardRepository = MockInfocardRepository();
    mockGoalHabitConnectorRepository = MockGoalHabitConnectorRepository();
    mockTaskGoalConnectorRepository = MockTaskGoalConnectorRepository();
    mockTaskRepository = MockTaskRepository();
    mockJournalEntryRepository = MockJournalEntryRepository();
    mockReconcile = MockReconcileRetrospectionNotificationsUseCase();
    mockPremadeGoalRepository = MockPremadeGoalRepository();
    mockUserEventRepository = MockUserEventRepository();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(() => mockReconcile()).thenAnswer((_) async {});

    usecase = DeleteGoalUsecase(
      mockGoalRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockInfocardRepository,
      mockGoalHabitConnectorRepository,
      mockTaskGoalConnectorRepository,
      mockTaskRepository,
      mockJournalEntryRepository,
      mockReconcile,
      mockPremadeGoalRepository,
      mockUserEventRepository,
    );
  });

  void stubSuccessfulCascade({
    List<String> goalIds = const ['goal-1'],
  }) {
    when(
      () => mockGoalRepository.getAllDescendantIds('goal-1'),
    ).thenAnswer((_) async => goalIds);
    when(
      () => mockGoalRepository.deleteWithSubGoals(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockInfocardRepository.deleteByGoalIds(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockGoalHabitConnectorRepository.removeAllByGoalIds(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockTaskGoalConnectorRepository.removeAllByGoalIds(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockTaskRepository.deleteByIdsWithSubtasks(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockTaskRepository.clearPremadeTaskIdForTasks(any()),
    ).thenAnswer((_) async => const Success(0));
    when(
      () => mockTaskRepository.getAllDescendantIds(any()),
    ).thenAnswer((_) async => const Success([]));
    when(
      () => mockTaskGoalConnectorRepository.removeAllByTaskIds(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockJournalEntryRepository.clearGoalIdForGoals(any()),
    ).thenAnswer((_) async => const Success(null));
  }

  group('DeleteGoalUsecase', () {
    test('returns Success when deleteWithSubGoals succeeds', () async {
      final goal = GoalBuilder().withId('goal-1').build();
      final dto = DeleteGoalDtoBuilder().withGoal(goal).build();
      stubSuccessfulCascade();

      final result = await usecase(dto);

      expect(result, isA<Success<void>>());
      verify(() => mockGoalRepository.deleteWithSubGoals(goal)).called(1);
    });

    test('cascade-deletes all related entities for all goal IDs', () async {
      final goal = GoalBuilder().withId('goal-1').build();
      final dto = DeleteGoalDtoBuilder().withGoal(goal).build();
      final allGoalIds = ['goal-1', 'sub-goal-1', 'sub-goal-2'];
      stubSuccessfulCascade(goalIds: allGoalIds);

      final result = await usecase(dto);

      expect(result, isA<Success<void>>());
      verify(
        () => mockInfocardRepository.deleteByGoalIds(allGoalIds),
      ).called(1);
      verify(
        () => mockGoalHabitConnectorRepository.removeAllByGoalIds(allGoalIds),
      ).called(1);
      verify(
        () => mockTaskGoalConnectorRepository.removeAllByGoalIds(allGoalIds),
      ).called(1);
      verify(
        () => mockJournalEntryRepository.clearGoalIdForGoals(allGoalIds),
      ).called(1);
    });

    test(
      'always deletes task-goal connectors even without deleteConnectedTasks',
      () async {
        final goal = GoalBuilder().withId('goal-1').build();
        final dto = DeleteGoalDtoBuilder().withGoal(goal).build();
        stubSuccessfulCascade();

        await usecase(dto);

        verify(
          () => mockTaskGoalConnectorRepository.removeAllByGoalIds(['goal-1']),
        ).called(1);
        verifyNever(() => mockTaskRepository.deleteByIdsWithSubtasks(any()));
      },
    );

    test('deletes connected tasks when deleteConnectedTasks is true', () async {
      final task1 = TaskBuilder().withId('task-1').build();
      final task2 = TaskBuilder().withId('task-2').build();
      final subGoalTask = TaskBuilder().withId('task-3').build();
      final subGoal = GoalBuilder().withId('sub-goal-1').withConnectedTasks([
        subGoalTask,
      ]).build();
      final goal = GoalBuilder()
          .withId('goal-1')
          .withConnectedTasks([task1, task2])
          .withSubGoals([subGoal])
          .build();
      final dto = DeleteGoalDtoBuilder()
          .withGoal(goal)
          .withDeleteConnectedTasks()
          .build();
      stubSuccessfulCascade();

      await usecase(dto);

      verify(
        () => mockTaskRepository.deleteByIdsWithSubtasks(
          ['task-1', 'task-2', 'task-3'],
        ),
      ).called(1);
    });

    test(
      'cleans task-goal connectors for tasks and their subtask descendants',
      () async {
        final task1 = TaskBuilder().withId('task-1').build();
        final task2 = TaskBuilder().withId('task-2').build();
        final goal = GoalBuilder().withId('goal-1').withConnectedTasks([
          task1,
          task2,
        ]).build();
        final dto = DeleteGoalDtoBuilder()
            .withGoal(goal)
            .withDeleteConnectedTasks()
            .build();
        stubSuccessfulCascade();

        when(
          () => mockTaskRepository.getAllDescendantIds(['task-1', 'task-2']),
        ).thenAnswer((_) async => const Success(['sub-1', 'sub-2']));

        await usecase(dto);

        verify(
          () => mockTaskGoalConnectorRepository.removeAllByTaskIds(
            ['task-1', 'task-2', 'sub-1', 'sub-2'],
          ),
        ).called(1);
      },
    );

    test(
      'does not delete tasks when deleteConnectedTasks is false but '
      'clears their premadeTaskId so they become regular custom tasks',
      () async {
        final task = TaskBuilder().withId('task-1').build();
        final goal = GoalBuilder().withId('goal-1').withConnectedTasks([
          task,
        ]).build();
        final dto = DeleteGoalDtoBuilder().withGoal(goal).build();
        stubSuccessfulCascade();

        await usecase(dto);

        verifyNever(() => mockTaskRepository.deleteByIdsWithSubtasks(any()));
        verify(
          () => mockTaskRepository.clearPremadeTaskIdForTasks(['task-1']),
        ).called(1);
      },
    );

    test('returns Failure when deleteWithSubGoals fails', () async {
      final goal = GoalBuilder().withId('goal-1').build();
      final dto = DeleteGoalDtoBuilder().withGoal(goal).build();

      when(
        () => mockGoalRepository.getAllDescendantIds('goal-1'),
      ).thenAnswer((_) async => ['goal-1']);
      when(
        () => mockGoalRepository.deleteWithSubGoals(any()),
      ).thenAnswer((_) async => const Failure('delete error'));

      final result = await usecase(dto);

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockInfocardRepository.deleteByGoalIds(any()));
      verifyNever(
        () => mockTaskGoalConnectorRepository.removeAllByGoalIds(any()),
      );
    });

    test('still succeeds when cascade deletion of infocards fails', () async {
      final goal = GoalBuilder().withId('goal-1').build();
      final dto = DeleteGoalDtoBuilder().withGoal(goal).build();
      stubSuccessfulCascade();
      when(
        () => mockInfocardRepository.deleteByGoalIds(any()),
      ).thenAnswer((_) async => const Failure('infocard error'));

      final result = await usecase(dto);

      expect(result, isA<Success<void>>());
    });

    test('reconciles retrospection notifications after deletion', () async {
      final goal = GoalBuilder().withId('goal-1').build();
      final dto = DeleteGoalDtoBuilder().withGoal(goal).build();
      stubSuccessfulCascade();

      await usecase(dto);

      verify(() => mockReconcile()).called(1);
    });

    test('returns Failure when unexpected exception occurs', () async {
      final goal = GoalBuilder().withId('goal-1').build();
      final dto = DeleteGoalDtoBuilder().withGoal(goal).build();

      when(
        () => mockGoalRepository.getAllDescendantIds('goal-1'),
      ).thenThrow(Exception('Unexpected'));

      final result = await usecase(dto);

      expect(result, isA<Failure<void>>());
    });
  });
}
