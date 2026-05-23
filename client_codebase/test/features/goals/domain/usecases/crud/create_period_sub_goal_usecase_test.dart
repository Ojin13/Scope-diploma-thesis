import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_period_sub_goal_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_period_sub_goal_dto.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CreatePeriodSubGoalUsecase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  late MockReconcileRetrospectionNotificationsUseCase mockReconcile;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    mockReconcile = MockReconcileRetrospectionNotificationsUseCase();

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
      () => mockReconcile(),
    ).thenAnswer((_) async {});
    when(() => mockReconcile()).thenAnswer((_) async {});

    usecase = CreatePeriodSubGoalUsecase(
      mockGoalRepository,
      mockTimePeriodRepository,
      mockReconcile,
    );
  });

  test('creates a month sub-goal with the default calendar name and '
      'correct parent', () async {
    final dto = CreatePeriodSubGoalDto(
      parentGoalId: 'year-goal-id',
      periodType: TimePeriodType.month,
      periodStart: DateTime(2026, 3),
    );

    final result = await usecase(dto);

    expect(result, isA<Success<Goal>>());

    final captured = verify(
      () => mockGoalRepository.create(captureAny()),
    ).captured;
    expect(captured, hasLength(1));
    final createdGoal = captured.first as Goal;
    expect(createdGoal.parentGoal?.id, 'year-goal-id');
    expect(createdGoal.name, 'March 2026');
    expect(createdGoal.allowUnorderedCompletion, true);
  });

  test('creates a week sub-goal with the default calendar name', () async {
    final periodStart = DateTime(2026, 3, 9);
    final dto = CreatePeriodSubGoalDto(
      parentGoalId: 'month-goal-id',
      periodType: TimePeriodType.week,
      periodStart: periodStart,
    );

    final result = await usecase(dto);

    expect(result, isA<Success<Goal>>());

    final captured = verify(
      () => mockGoalRepository.create(captureAny()),
    ).captured;
    final createdGoal = captured.first as Goal;
    expect(createdGoal.parentGoal?.id, 'month-goal-id');
    expect(
      createdGoal.name,
      'Week ${periodStart.getWeekNumber()} of ${periodStart.year}',
    );
  });

  test('returns failure when time period initialization fails', () async {
    when(
      () => mockTimePeriodRepository.handleTimePeriodInitialization(
        timePeriodType: any(named: 'timePeriodType'),
        timePeriodValue: any(named: 'timePeriodValue'),
      ),
    ).thenAnswer((_) async => const Failure('DB error'));

    final dto = CreatePeriodSubGoalDto(
      parentGoalId: 'parent-id',
      periodType: TimePeriodType.month,
      periodStart: DateTime(2026, 3),
    );

    final result = await usecase(dto);

    expect(result, isA<Failure<Goal>>());
    verifyNever(() => mockGoalRepository.create(any()));
  });

  test('returns failure when goal creation fails', () async {
    when(
      () => mockGoalRepository.create(any()),
    ).thenAnswer((_) async => const Failure('Create failed'));

    final dto = CreatePeriodSubGoalDto(
      parentGoalId: 'parent-id',
      periodType: TimePeriodType.week,
      periodStart: DateTime(2026, 3, 9),
    );

    final result = await usecase(dto);

    expect(result, isA<Failure<Goal>>());
  });
}
