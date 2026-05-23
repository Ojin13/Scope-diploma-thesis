import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/crud/update_goal_settings_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_settings_update_dto.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateGoalSettingsUsecase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockReconcileRetrospectionNotificationsUseCase mockReconcile;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockReconcile = MockReconcileRetrospectionNotificationsUseCase();

    when(() => mockReconcile()).thenAnswer((_) async {});

    when(
      () => mockGoalRepository.update(any()),
    ).thenAnswer((_) async => Success(GoalBuilder().build()));

    usecase = UpdateGoalSettingsUsecase(
      mockGoalRepository,
      mockReconcile,
    );
  });

  Goal buildRootWithSubGoals() {
    final week1 = GoalBuilder()
        .withId('week-1')
        .withTimePeriod(
          TimePeriodBuilder()
              .withType(TimePeriodType.week)
              .withTimeValue(DateTime(2026, 3, 9))
              .build(),
        )
        .withDeadline(DateTime(2026, 3, 15))
        .withWeeklyRetrospectionEnabled(enabled: true)
        .withReflectionReminderMinuteOfDay(1200)
        .build();
    final week2 = GoalBuilder()
        .withId('week-2')
        .withTimePeriod(
          TimePeriodBuilder()
              .withType(TimePeriodType.week)
              .withTimeValue(DateTime(2026, 3, 16))
              .build(),
        )
        .withDeadline(DateTime(2026, 3, 22))
        .withWeeklyRetrospectionEnabled(enabled: true)
        .withReflectionReminderMinuteOfDay(1200)
        .build();

    return GoalBuilder()
        .withId('root-id')
        .withName('Test Goal')
        .asRootParent()
        .withMotivation('Stay healthy')
        .withDesiredOutcome('Run 5K')
        .withWeeklyRetrospectionEnabled(enabled: true)
        .withReflectionReminderMinuteOfDay(1200)
        .withSubGoals([week1, week2])
        .build();
  }

  test('updates root goal with new motivation and desired outcome', () async {
    final goal = GoalBuilder()
        .withId('root-id')
        .withMotivation('Old motivation')
        .withDesiredOutcome('Old outcome')
        .build();

    final dto = GoalSettingsUpdateDto(
      goal: goal,
      motivation: 'New motivation',
      desiredOutcome: 'New outcome',
      weeklyRetrospectionEnabled: false,
      monthlyRetrospectionEnabled: false,
    );

    final result = await usecase(dto);

    expect(result, isA<Success<void>>());

    final captured = verify(
      () => mockGoalRepository.update(captureAny()),
    ).captured;
    final updatedGoal = captured.first as Goal;
    expect(updatedGoal.motivation, 'New motivation');
    expect(updatedGoal.desiredOutcome, 'New outcome');
  });

  test('clears motivation when empty string is provided', () async {
    final goal = GoalBuilder()
        .withId('root-id')
        .withMotivation('Old motivation')
        .build();

    final dto = GoalSettingsUpdateDto(
      goal: goal,
      motivation: '',
      desiredOutcome: '',
      weeklyRetrospectionEnabled: false,
      monthlyRetrospectionEnabled: false,
    );

    await usecase(dto);

    final captured = verify(
      () => mockGoalRepository.update(captureAny()),
    ).captured;
    final updatedGoal = captured.first as Goal;
    expect(updatedGoal.motivation, isNull);
    expect(updatedGoal.desiredOutcome, isNull);
  });

  test(
    'updates only root - sub-goal reflection fields are intentionally untouched',
    () async {
      final rootGoal = buildRootWithSubGoals();

      final dto = GoalSettingsUpdateDto(
        goal: rootGoal,
        motivation: 'Stay healthy',
        desiredOutcome: 'Run 5K',
        weeklyRetrospectionEnabled: true,
        monthlyRetrospectionEnabled: false,
        reflectionReminderMinuteOfDay: 1080,
      );

      await usecase(dto);

      final captured = verify(
        () => mockGoalRepository.update(captureAny()),
      ).captured;
      expect(captured, hasLength(1));
      final updatedRoot = captured.first as Goal;
      expect(updatedRoot.id, 'root-id');
      expect(updatedRoot.weeklyRetrospectionEnabled, true);
      expect(updatedRoot.reflectionReminderMinuteOfDay, 1080);
    },
  );

  test(
    'cancels existing notifications and reconciles when settings change',
    () async {
      final rootGoal = buildRootWithSubGoals();

      final dto = GoalSettingsUpdateDto(
        goal: rootGoal,
        motivation: 'Stay healthy',
        desiredOutcome: 'Run 5K',
        weeklyRetrospectionEnabled: true,
        monthlyRetrospectionEnabled: false,
        reflectionReminderMinuteOfDay: 1080,
      );

      await usecase(dto);

      verify(
        () => mockReconcile(),
      ).called(1);
    },
  );

  test('reconciles notifications when disabled', () async {
    final rootGoal = buildRootWithSubGoals();

    final dto = GoalSettingsUpdateDto(
      goal: rootGoal,
      motivation: 'Stay healthy',
      desiredOutcome: 'Run 5K',
      weeklyRetrospectionEnabled: false,
      monthlyRetrospectionEnabled: false,
    );

    await usecase(dto);

    verify(
      () => mockReconcile(),
    ).called(1);

    final captured = verify(
      () => mockGoalRepository.update(captureAny()),
    ).captured;
    expect(captured, hasLength(1));
    final updatedRoot = captured.first as Goal;
    expect(updatedRoot.weeklyRetrospectionEnabled, false);
    expect(updatedRoot.monthlyRetrospectionEnabled, false);
    expect(updatedRoot.reflectionReminderMinuteOfDay, isNull);
  });

  test('returns failure when root goal update fails', () async {
    when(
      () => mockGoalRepository.update(any()),
    ).thenAnswer((_) async => const Failure('Update failed'));

    final goal = GoalBuilder().withId('root-id').build();
    final dto = GoalSettingsUpdateDto(
      goal: goal,
      motivation: '',
      desiredOutcome: '',
      weeklyRetrospectionEnabled: false,
      monthlyRetrospectionEnabled: false,
    );

    final result = await usecase(dto);

    expect(result, isA<Failure<void>>());
  });

  test('handles goal with no sub-goals gracefully', () async {
    final goal = GoalBuilder().withId('root-id').build();

    final dto = GoalSettingsUpdateDto(
      goal: goal,
      motivation: 'New motivation',
      desiredOutcome: 'New outcome',
      weeklyRetrospectionEnabled: true,
      monthlyRetrospectionEnabled: false,
      reflectionReminderMinuteOfDay: 1200,
    );

    final result = await usecase(dto);

    expect(result, isA<Success<void>>());

    verify(() => mockGoalRepository.update(any())).called(1);
    verify(
      () => mockReconcile(),
    ).called(1);
  });
}
