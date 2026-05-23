import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

class DateNamerService {
  static String getDayShortcutByNumber(int dayNumber) {
    const dayShortcuts = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

    if (dayNumber < 1 || dayNumber > 7) {
      throw ArgumentError('Day number must be between 1 and 7');
    }

    return dayShortcuts[dayNumber - 1];
  }

  static String constructSelectedIntervalText(
    ShowHabitIntervalType intervalType,
    List<int> selectedDays, {
    bool shortMode = false,
  }) {
    final sortedDays = List<int>.from(selectedDays)..sort();

    if (intervalType == ShowHabitIntervalType.daily) {
      if (sortedDays.length == 7) {
        return shortMode ? 'Daily' : 'Show habit every day';
      } else if (sortedDays.isEmpty) {
        return 'No days selected';
      } else {
        // TODO(dev): If only one or two days are selected, use full day names instead of shortcuts
        return "${shortMode ? "" : "Shows on"} ${sortedDays.map(getDayShortcutByNumber).join(', ')}";
      }
    } else if (intervalType == ShowHabitIntervalType.monthly) {
      if (sortedDays.length == 31) {
        return shortMode
            ? 'Every day in month'
            : 'Shows habit every day of the month';
      } else if (sortedDays.isEmpty) {
        return 'No days selected';
      } else {
        return "${shortMode ? "" : "Show habit on month days"} ${sortedDays.join(', ')}";
      }
    } else {
      return 'Select repetition interval';
    }
  }

  // Example: "1,2,3" -> "Shows on Mo, Tu, We".
  static String constructSelectedIntervalTextFromString(
    ShowHabitIntervalType intervalType,
    String showHabitOnDays, {
    bool shortMode = false,
  }) {
    if (showHabitOnDays.isEmpty) {
      return constructSelectedIntervalText(
        intervalType,
        [],
        shortMode: shortMode,
      );
    }

    final selectedDays = showHabitOnDays
        .split(',')
        .map((day) => int.tryParse(day.trim()))
        .whereType<int>()
        .toList();

    return constructSelectedIntervalText(
      intervalType,
      selectedDays,
      shortMode: shortMode,
    );
  }

  static String constructGoalIntervalText(GoalIntervalType goalIntervalType) {
    switch (goalIntervalType) {
      case GoalIntervalType.perDay:
        return 'per Day';
      case GoalIntervalType.perWeek:
        return 'per Week';
      case GoalIntervalType.perMonth:
        return 'per Month';
    }
  }
}
