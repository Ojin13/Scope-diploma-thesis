import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_status.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

part 'habit_with_status.freezed.dart';

@freezed
abstract class HabitWithStatus with _$HabitWithStatus {
  factory HabitWithStatus({
    required Habit habit,
    required HabitStatus habitStatus,
  }) = _HabitWithStatus;
}

extension HabitWithStatusListX on List<HabitWithStatus> {
  List<Habit> get getHabits => map((e) => e.habit).toList();
  List<HabitStatus> get getStatuses => map((e) => e.habitStatus).toList();
}

extension HabitWithStatusX on HabitWithStatus {
  int getCompletionPercentage() {
    final interval = habit.getCurrentInterval();
    if (interval == null || interval.completionGoal == 0) {
      return 0;
    }
    final percentage =
        (habitStatus.currentCompletionsInInterval / interval.completionGoal) *
        100;
    return percentage.clamp(0, 100).toInt();
  }

  String getProgressionText() {
    final currentValue = habitStatus.currentCompletionsInInterval
        .toDisplayString();
    final goalValue = (habit.getCurrentInterval()?.completionGoal ?? 1.0)
        .toDisplayString();
    final value = '$currentValue / $goalValue';
    final completionUnit = habit.habitUnit.name;

    final showHabitUnit = habit.habitUnit.id != DefaultDbData.unitTimesId;

    return "$value ${showHabitUnit ? completionUnit : ''}".trim();
  }

  String getCurrentGoalText() {
    final goalValue = (habit.getCurrentInterval()?.completionGoal ?? 1.0)
        .toDisplayString();
    return "$goalValue ${habit.habitUnit.name} per ${habit.getCurrentInterval()?.getIntervalReadableName() ?? ''}";
  }

  String getGoalTextForDate(DateTime date) {
    final interval = habit.getIntervalForDate(date);
    final goalValue = (interval?.completionGoal ?? 1.0).toDisplayString();
    return "$goalValue ${habit.habitUnit.name} per ${interval?.getIntervalReadableName() ?? ''}";
  }

  String getCurrentStreakText() {
    final streakValue = habitStatus.currentStreak;
    return '$streakValue ${_getCurrentStreakUnit(streakValue)}';
  }

  String _getCurrentStreakUnit(int streakValue) {
    final currentInterval = habit.getCurrentInterval();
    if (currentInterval == null) {
      return streakValue == 1 ? 'day' : 'days';
    }

    return _getUnitLabel(currentInterval.goalIntervalType, streakValue);
  }

  String _getUnitLabel(GoalIntervalType intervalType, int value) {
    switch (intervalType) {
      case GoalIntervalType.perDay:
        return value == 1 ? 'day' : 'days';
      case GoalIntervalType.perWeek:
        return value == 1 ? 'week' : 'weeks';
      case GoalIntervalType.perMonth:
        return value == 1 ? 'month' : 'months';
    }
  }
}
