import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

class HabitProjectionCalculationService {
  // averages, 365.25 / 12 and 52.18 / 12
  static const double _daysPerMonth = 30.44;
  static const double _weeksPerMonth = 4.345;
  static const int _daysInWeek = 7;

  static double _getEffectiveDaysPerWeek({
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    switch (showHabitIntervalType) {
      case ShowHabitIntervalType.daily:
        // selectedDays uses 1-7 for Monday-Sunday
        return selectedDays.isEmpty
            ? _daysInWeek.toDouble()
            : selectedDays.length.toDouble();
      case ShowHabitIntervalType.monthly:
        return _daysInWeek.toDouble();
    }
  }

  static double _getEffectiveDaysPerMonth({
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    switch (showHabitIntervalType) {
      case ShowHabitIntervalType.daily:
        final effectiveDaysPerWeek = _getEffectiveDaysPerWeek(
          showHabitIntervalType: showHabitIntervalType,
          selectedDays: selectedDays,
        );
        return (effectiveDaysPerWeek / _daysInWeek) * _daysPerMonth;
      case ShowHabitIntervalType.monthly:
        return selectedDays.isEmpty
            ? _daysPerMonth
            : selectedDays.length.toDouble();
    }
  }

  static double calculateProjectedCompletionsPerWeek({
    required int goalValue,
    required GoalIntervalType intervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    switch (intervalType) {
      case GoalIntervalType.perDay:
        final effectiveDaysPerWeek = _getEffectiveDaysPerWeek(
          showHabitIntervalType: showHabitIntervalType,
          selectedDays: selectedDays,
        );
        return goalValue * effectiveDaysPerWeek;
      case GoalIntervalType.perWeek:
        final effectiveDaysPerWeek = _getEffectiveDaysPerWeek(
          showHabitIntervalType: showHabitIntervalType,
          selectedDays: selectedDays,
        );
        return effectiveDaysPerWeek > 0 ? goalValue.toDouble() : 0.0;
      case GoalIntervalType.perMonth:
        return goalValue / _weeksPerMonth;
    }
  }

  static double calculateProjectedCompletionsPerMonth({
    required int goalValue,
    required GoalIntervalType intervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    switch (intervalType) {
      case GoalIntervalType.perDay:
        final effectiveDays = _getEffectiveDaysPerMonth(
          showHabitIntervalType: showHabitIntervalType,
          selectedDays: selectedDays,
        );
        return goalValue * effectiveDays;
      case GoalIntervalType.perWeek:
        final effectiveDaysPerWeek = _getEffectiveDaysPerWeek(
          showHabitIntervalType: showHabitIntervalType,
          selectedDays: selectedDays,
        );
        // one active day still counts the whole week
        final effectiveWeeks = effectiveDaysPerWeek > 0 ? _weeksPerMonth : 0.0;
        return goalValue * effectiveWeeks;
      case GoalIntervalType.perMonth:
        return goalValue.toDouble();
    }
  }

  static double calculateProjectedCompletionsPerSixMonths({
    required int goalValue,
    required GoalIntervalType intervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    final perMonth = calculateProjectedCompletionsPerMonth(
      goalValue: goalValue,
      intervalType: intervalType,
      showHabitIntervalType: showHabitIntervalType,
      selectedDays: selectedDays,
    );
    return perMonth * 6;
  }

  static double calculateProjectedCompletionsPerYear({
    required int goalValue,
    required GoalIntervalType intervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    final perMonth = calculateProjectedCompletionsPerMonth(
      goalValue: goalValue,
      intervalType: intervalType,
      showHabitIntervalType: showHabitIntervalType,
      selectedDays: selectedDays,
    );
    return perMonth * 12;
  }

  static double calculateProjectedCompletionsPerFiveYears({
    required int goalValue,
    required GoalIntervalType intervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    final perMonth = calculateProjectedCompletionsPerMonth(
      goalValue: goalValue,
      intervalType: intervalType,
      showHabitIntervalType: showHabitIntervalType,
      selectedDays: selectedDays,
    );
    return perMonth * 60;
  }

  static double calculateProjectedCompletionsPerTenYears({
    required int goalValue,
    required GoalIntervalType intervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    final perMonth = calculateProjectedCompletionsPerMonth(
      goalValue: goalValue,
      intervalType: intervalType,
      showHabitIntervalType: showHabitIntervalType,
      selectedDays: selectedDays,
    );
    return perMonth * 120;
  }

  static ({
    double perWeek,
    double perMonth,
    double perSixMonths,
    double perYear,
    double perFiveYears,
    double perTenYears,
  })
  calculateAllProjections({
    required int goalValue,
    required GoalIntervalType intervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required List<int> selectedDays,
  }) {
    final perWeek = calculateProjectedCompletionsPerWeek(
      goalValue: goalValue,
      intervalType: intervalType,
      showHabitIntervalType: showHabitIntervalType,
      selectedDays: selectedDays,
    );
    final perMonth = calculateProjectedCompletionsPerMonth(
      goalValue: goalValue,
      intervalType: intervalType,
      showHabitIntervalType: showHabitIntervalType,
      selectedDays: selectedDays,
    );

    return (
      perWeek: perWeek,
      perMonth: perMonth,
      perSixMonths: perMonth * 6,
      perYear: perMonth * 12,
      perFiveYears: perMonth * 60,
      perTenYears: perMonth * 120,
    );
  }

  // returns description of the projection whose value is closest to targetValue
  static String findNearestProjectionDescription({
    required double targetValue,
    required List<HabitCompletionProjection> projections,
  }) {
    if (projections.isEmpty) {
      return '';
    }

    HabitCompletionProjection? nearestProjection;
    var minDifference = double.infinity;

    for (final projection in projections) {
      final difference = (projection.projectionValue - targetValue).abs();
      if (difference < minDifference) {
        minDifference = difference;
        nearestProjection = projection;
      }
    }

    return nearestProjection?.projectionDescription ?? '';
  }
}
