import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/crud/add_goal_period_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/add_goal_period_dto.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late AddGoalPeriodUsecase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  late MockTaskGoalConnectorRepository mockTaskGoalConnectorRepository;
  late MockGoalHabitConnectorRepository mockGoalHabitConnectorRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockReconcileRetrospectionNotificationsUseCase mockReconcile;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    mockTaskGoalConnectorRepository = MockTaskGoalConnectorRepository();
    mockGoalHabitConnectorRepository = MockGoalHabitConnectorRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockReconcile = MockReconcileRetrospectionNotificationsUseCase();

    when(
      () => mockReconcile(),
    ).thenAnswer((_) async {});
    when(() => mockReconcile()).thenAnswer((_) async {});

    when(
      () => mockTimePeriodRepository.handleTimePeriodInitialization(
        timePeriodType: any(named: 'timePeriodType'),
        timePeriodValue: any(named: 'timePeriodValue'),
      ),
    ).thenAnswer((_) async => Success(TimePeriodBuilder().build()));
    when(
      () => mockGoalRepository.create(any()),
    ).thenAnswer((_) async => Success(GoalBuilder().build()));
    when(
      () => mockGoalRepository.update(any()),
    ).thenAnswer((_) async => Success(GoalBuilder().build()));

    usecase = AddGoalPeriodUsecase(
      mockGoalRepository,
      mockTimePeriodRepository,
      mockTaskGoalConnectorRepository,
      mockGoalHabitConnectorRepository,
      mockUnitOfWork,
      mockReconcile,
    );
  });

  group('Multi-period goal (isRootParent == true)', () {
    test('creates new sub-goal after last existing one', () async {
      final week1 = GoalBuilder()
          .withId('week-1')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 9))
                .build(),
          )
          .withSortOrder(0)
          .build();
      final week2 = GoalBuilder()
          .withId('week-2')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 16))
                .build(),
          )
          .withSortOrder(1)
          .build();
      final week3 = GoalBuilder()
          .withId('week-3')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 23))
                .build(),
          )
          .withSortOrder(2)
          .build();

      final rootGoal = GoalBuilder()
          .withId('root-id')
          .asRootParent()
          .withDeadline(DateTime(2026, 3, 29))
          .withSubGoals([week1, week2, week3])
          .build();

      when(
        () => mockGoalRepository.getHydratedById('root-id'),
      ).thenAnswer((_) async => Success(rootGoal));

      final result = await usecase(AddGoalPeriodDto(rootGoal: rootGoal));

      expect(result, isA<Success<void>>());

      final captured = verify(
        () => mockGoalRepository.create(captureAny()),
      ).captured;
      expect(captured, hasLength(1));
      final newSubGoal = captured.first as Goal;
      expect(newSubGoal.parentGoal?.id, 'root-id');
      expect(newSubGoal.sortOrder, 3);

      verify(() => mockGoalRepository.update(any())).called(1);
    });

    test('returns failure when goal not found', () async {
      final rootGoal = GoalBuilder()
          .withId('missing-id')
          .asRootParent()
          .build();

      when(
        () => mockGoalRepository.getHydratedById('missing-id'),
      ).thenAnswer((_) async => const Success(null));

      final result = await usecase(AddGoalPeriodDto(rootGoal: rootGoal));

      expect(result, isA<Failure<void>>());
    });

    test('returns failure when hydration fails', () async {
      final rootGoal = GoalBuilder().withId('fail-id').asRootParent().build();

      when(
        () => mockGoalRepository.getHydratedById('fail-id'),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await usecase(AddGoalPeriodDto(rootGoal: rootGoal));

      expect(result, isA<Failure<void>>());
    });

    test('returns failure when root has no sub-goals', () async {
      final rootGoal = GoalBuilder()
          .withId('empty-root')
          .asRootParent()
          .withSubGoals([])
          .build();

      when(
        () => mockGoalRepository.getHydratedById('empty-root'),
      ).thenAnswer((_) async => Success(rootGoal));

      final result = await usecase(AddGoalPeriodDto(rootGoal: rootGoal));

      expect(result, isA<Failure<void>>());
    });
  });

  group('Single-period goal (isRootParent == false)', () {
    test(
      'restructures root into container and creates two sub-goals',
      () async {
        final rootGoal = GoalBuilder()
            .withId('single-month-id')
            .withName('March Focus')
            .withDescription('Focus on March tasks')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .withDeadline(DateTime(2026, 3, 31))
            .build();

        when(
          () => mockGoalRepository.getHydratedById('single-month-id'),
        ).thenAnswer((_) async => Success(rootGoal));

        final result = await usecase(AddGoalPeriodDto(rootGoal: rootGoal));

        expect(result, isA<Success<void>>());

        verify(() => mockGoalRepository.create(any())).called(2);

        final rootUpdates = verify(
          () => mockGoalRepository.update(captureAny()),
        ).captured;
        final updatedRoot = rootUpdates.last as Goal;
        expect(updatedRoot.isRootParent, true);
        expect(updatedRoot.description, '');
      },
    );

    test('moves task connections from root to period 1', () async {
      final task1 = TaskBuilder().withId('task-1').build();
      final task2 = TaskBuilder().withId('task-2').build();

      final rootGoal = GoalBuilder()
          .withId('root-with-tasks')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 9))
                .build(),
          )
          .withConnectedTasks([task1, task2])
          .build();

      when(
        () => mockGoalRepository.getHydratedById('root-with-tasks'),
      ).thenAnswer((_) async => Success(rootGoal));
      when(
        () => mockTaskGoalConnectorRepository.removeConnection(any(), any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockTaskGoalConnectorRepository.addConnection(any(), any()),
      ).thenAnswer((_) async => const Success(null));

      final result = await usecase(AddGoalPeriodDto(rootGoal: rootGoal));

      expect(result, isA<Success<void>>());

      verify(
        () => mockTaskGoalConnectorRepository.removeConnection(
          'root-with-tasks',
          'task-1',
        ),
      ).called(1);
      verify(
        () => mockTaskGoalConnectorRepository.removeConnection(
          'root-with-tasks',
          'task-2',
        ),
      ).called(1);
      verify(
        () => mockTaskGoalConnectorRepository.addConnection(any(), 'task-1'),
      ).called(1);
      verify(
        () => mockTaskGoalConnectorRepository.addConnection(any(), 'task-2'),
      ).called(1);
    });

    test('re-parents existing container sub-goals under period 1', () async {
      final containerSubGoal = GoalBuilder()
          .withId('container-sub')
          .asContainer()
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.day)
                .withTimeValue(DateTime(2026, 3, 9))
                .build(),
          )
          .build();

      final rootGoal = GoalBuilder()
          .withId('root-with-containers')
          .withTimePeriod(
            TimePeriodBuilder()
                .withType(TimePeriodType.week)
                .withTimeValue(DateTime(2026, 3, 9))
                .build(),
          )
          .withSubGoals([containerSubGoal])
          .build();

      when(
        () => mockGoalRepository.getHydratedById('root-with-containers'),
      ).thenAnswer((_) async => Success(rootGoal));

      final result = await usecase(AddGoalPeriodDto(rootGoal: rootGoal));

      expect(result, isA<Success<void>>());

      verify(() => mockGoalRepository.update(any())).called(2);
    });

    test(
      'handles empty single-period goal with no tasks or sub-goals',
      () async {
        final rootGoal = GoalBuilder()
            .withId('empty-single')
            .withTimePeriod(
              TimePeriodBuilder()
                  .withType(TimePeriodType.month)
                  .withTimeValue(DateTime(2026, 3))
                  .build(),
            )
            .build();

        when(
          () => mockGoalRepository.getHydratedById('empty-single'),
        ).thenAnswer((_) async => Success(rootGoal));

        final result = await usecase(AddGoalPeriodDto(rootGoal: rootGoal));

        expect(result, isA<Success<void>>());

        verify(() => mockGoalRepository.create(any())).called(2);
        verify(() => mockGoalRepository.update(any())).called(1);

        verifyNever(
          () => mockTaskGoalConnectorRepository.removeConnection(any(), any()),
        );
        verifyNever(
          () => mockGoalHabitConnectorRepository.removeConnection(any(), any()),
        );
      },
    );
  });
}
