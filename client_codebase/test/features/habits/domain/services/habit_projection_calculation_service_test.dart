import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/services/habit_projection_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_projections_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

void main() {
  const daysPerMonth = 30.44;
  const weeksPerMonth = 4.345;

  group('calculateProjectedCompletionsPerMonth', () {
    test('perDay, daily show, all 7 days, goalValue=3 returns 3 * 30.44', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerMonth(
            goalValue: 3,
            intervalType: GoalIntervalType.perDay,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [1, 2, 3, 4, 5, 6, 7],
          );

      expect(result, closeTo(3 * daysPerMonth, 0.01));
    });

    test(
      'perDay, daily show, 2 weekdays selected [1,5], goalValue=3 returns 3 * (2/7) * 30.44',
      () {
        final result =
            HabitProjectionCalculationService.calculateProjectedCompletionsPerMonth(
              goalValue: 3,
              intervalType: GoalIntervalType.perDay,
              showHabitIntervalType: ShowHabitIntervalType.daily,
              selectedDays: [1, 5],
            );

        expect(result, closeTo(3 * (2 / 7) * daysPerMonth, 0.01));
      },
    );

    test(
      'perDay, monthly show, 2 month days selected [1,25], goalValue=1 returns 1 * 2',
      () {
        final result =
            HabitProjectionCalculationService.calculateProjectedCompletionsPerMonth(
              goalValue: 1,
              intervalType: GoalIntervalType.perDay,
              showHabitIntervalType: ShowHabitIntervalType.monthly,
              selectedDays: [1, 25],
            );

        expect(result, closeTo(2.0, 0.01));
      },
    );

    test('perDay, daily show, empty selectedDays falls back to 7 days', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerMonth(
            goalValue: 3,
            intervalType: GoalIntervalType.perDay,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [],
          );

      expect(result, closeTo(3 * daysPerMonth, 0.01));
    });

    test('perWeek, daily show, all 7 days, goalValue=2 returns 2 * 4.345', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerMonth(
            goalValue: 2,
            intervalType: GoalIntervalType.perWeek,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [1, 2, 3, 4, 5, 6, 7],
          );

      expect(result, closeTo(2 * weeksPerMonth, 0.01));
    });

    test('perWeek, daily show, empty selectedDays still counts full weeks', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerMonth(
            goalValue: 2,
            intervalType: GoalIntervalType.perWeek,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [],
          );

      // empty selectedDays falls back to 7 so effectiveWeeks is weeksPerMonth
      expect(result, closeTo(2 * weeksPerMonth, 0.01));
    });

    test('perMonth, any show type, goalValue=5 returns 5.0', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerMonth(
            goalValue: 5,
            intervalType: GoalIntervalType.perMonth,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [1, 2, 3],
          );

      expect(result, closeTo(5.0, 0.01));
    });
  });

  group('calculateProjectedCompletionsPerWeek', () {
    test('perDay, daily show, all 7 days, goalValue=3 returns 21', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerWeek(
            goalValue: 3,
            intervalType: GoalIntervalType.perDay,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [1, 2, 3, 4, 5, 6, 7],
          );

      expect(result, closeTo(21.0, 0.01));
    });

    test('perDay, daily show, 2 weekdays selected, goalValue=3 returns 6', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerWeek(
            goalValue: 3,
            intervalType: GoalIntervalType.perDay,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [1, 5],
          );

      expect(result, closeTo(6.0, 0.01));
    });

    test('perWeek, any show type, goalValue=4 returns 4', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerWeek(
            goalValue: 4,
            intervalType: GoalIntervalType.perWeek,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [1, 2, 3],
          );

      expect(result, closeTo(4.0, 0.01));
    });

    test('perMonth, goalValue=8 returns 8 / 4.345', () {
      final result =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerWeek(
            goalValue: 8,
            intervalType: GoalIntervalType.perMonth,
            showHabitIntervalType: ShowHabitIntervalType.daily,
            selectedDays: [1, 2, 3],
          );

      expect(result, closeTo(8 / weeksPerMonth, 0.01));
    });
  });

  group('calculateAllProjections', () {
    test('returns record with all 5 values matching individual methods', () {
      const goalValue = 3;
      const intervalType = GoalIntervalType.perDay;
      const showType = ShowHabitIntervalType.daily;
      final selectedDays = [1, 2, 3, 4, 5, 6, 7];

      final allProjections =
          HabitProjectionCalculationService.calculateAllProjections(
            goalValue: goalValue,
            intervalType: intervalType,
            showHabitIntervalType: showType,
            selectedDays: selectedDays,
          );

      final expectedPerMonth =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerMonth(
            goalValue: goalValue,
            intervalType: intervalType,
            showHabitIntervalType: showType,
            selectedDays: selectedDays,
          );

      final expectedPerWeek =
          HabitProjectionCalculationService.calculateProjectedCompletionsPerWeek(
            goalValue: goalValue,
            intervalType: intervalType,
            showHabitIntervalType: showType,
            selectedDays: selectedDays,
          );

      expect(allProjections.perWeek, closeTo(expectedPerWeek, 0.01));
      expect(allProjections.perMonth, closeTo(expectedPerMonth, 0.01));
      expect(allProjections.perSixMonths, closeTo(expectedPerMonth * 6, 0.01));
      expect(allProjections.perYear, closeTo(expectedPerMonth * 12, 0.01));
      expect(allProjections.perFiveYears, closeTo(expectedPerMonth * 60, 0.01));
      expect(allProjections.perTenYears, closeTo(expectedPerMonth * 120, 0.01));
    });
  });

  group('findNearestProjectionDescription', () {
    HabitCompletionProjection createProjection({
      required int value,
      required String description,
    }) {
      return HabitCompletionProjection(
        id: 'test-$value',
        projectionValue: value,
        projectionDescription: description,
        timePeriod: ProjectionTimePeriod.month,
        variant: ProjectionVariant.ideal,
        habitUnit: HabitUnit.empty(''),
        premadeHabitId: '',
        isDeleted: false,
      );
    }

    test('returns empty string for empty projections list', () {
      final result =
          HabitProjectionCalculationService.findNearestProjectionDescription(
            targetValue: 50,
            projections: [],
          );

      expect(result, '');
    });

    test('returns description of the single projection', () {
      final projections = [
        createProjection(value: 100, description: 'Run 100 km'),
      ];

      final result =
          HabitProjectionCalculationService.findNearestProjectionDescription(
            targetValue: 50,
            projections: projections,
          );

      expect(result, 'Run 100 km');
    });

    test('returns description of the nearest projection', () {
      final projections = [
        createProjection(value: 30, description: 'Run 30 km'),
        createProjection(value: 90, description: 'Run 90 km'),
        createProjection(value: 180, description: 'Run 180 km'),
      ];

      final result =
          HabitProjectionCalculationService.findNearestProjectionDescription(
            targetValue: 95,
            projections: projections,
          );

      expect(result, 'Run 90 km');
    });

    test('returns description on exact match', () {
      final projections = [
        createProjection(value: 30, description: 'Run 30 km'),
        createProjection(value: 90, description: 'Run 90 km'),
        createProjection(value: 180, description: 'Run 180 km'),
      ];

      final result =
          HabitProjectionCalculationService.findNearestProjectionDescription(
            targetValue: 90,
            projections: projections,
          );

      expect(result, 'Run 90 km');
    });

    test(
      'returns description of projection closer to target when between two',
      () {
        final projections = [
          createProjection(value: 30, description: 'Run 30 km'),
          createProjection(value: 90, description: 'Run 90 km'),
          createProjection(value: 180, description: 'Run 180 km'),
        ];

        // 50 is closer to 30 (diff=20) than to 90 (diff=40)
        final result =
            HabitProjectionCalculationService.findNearestProjectionDescription(
              targetValue: 50,
              projections: projections,
            );

        expect(result, 'Run 30 km');
      },
    );
  });
}
