import 'dart:math';

import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope/features/habits/domain/services/interval_navigator_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

class HabitHpCalculationService {
  static const int initialHpValue = 85;
  static const int completionHeal = 5;
  static const int fullCompletionBonusHeal = 3;
  static const int goodHabitMissedDayPenalty = 5;
  static const int badHabitAvoidanceReward = 5;
  static const int badHabitPenalty = 10;
  static const int minHpValue = 0;
  static const int maxHpValue = 100;

  // starts at 85, iterates show days between start and today
  // good habits gain on logs, lose on misses, bad habits invert that
  // bonus completion grant only applies to good habits
  static int calculateHabitHp({
    required Habit habit,
    required List<HabitCompletionLog> completionLogs,
  }) {
    var hp = initialHpValue;

    final logsByDay = <DateTime, List<HabitCompletionLog>>{};
    for (final log in completionLogs) {
      final day = log.logTime.getStartOfDay();
      logsByDay.putIfAbsent(day, () => []).add(log);
    }

    final habitStartDay = habit.startDate.getStartOfDay();
    final today = MockableDate.localNow().getStartOfDay();

    // nextDay keeps the loop on local midnight across DST transitions
    final intervalNavigator = IntervalNavigatorService();
    for (
      var day = habitStartDay;
      day.isBeforeOrSame(today);
      day = day.nextDay()
    ) {
      if (!intervalNavigator.isHabitActiveOnDate(habit, day)) {
        continue;
      }

      final dayLogs = logsByDay[day] ?? [];
      final isToday = day.isSameDay(today);
      // hp tracks engagement, not goal progress. any log on the day counts as
      // engagement regardless of unit. the unit-aware check only gates the
      // full-completion bonus below, since meeting the goal requires the
      // configured unit.
      final hasLogs = dayLogs.isNotEmpty;

      if (habit.isBadHabit) {
        if (hasLogs) {
          hp = min(maxHpValue, hp + badHabitPenalty);
        } else if (!isToday) {
          hp = max(minHpValue, hp - badHabitAvoidanceReward);
        }
      } else {
        if (hasLogs) {
          hp = min(maxHpValue, hp + completionHeal);
        }

        final isCompletedResult = HabitService().isHabitCompletedForDay(
          habit: habit,
          date: day,
        );

        var isFullyCompleted = false;
        switch (isCompletedResult) {
          case Success(:final value):
            isFullyCompleted = value;
          case Failure():
            isFullyCompleted = false;
        }

        if (isFullyCompleted) {
          hp = min(maxHpValue, hp + fullCompletionBonusHeal);
        }

        if (!hasLogs && !isToday) {
          hp = max(minHpValue, hp - goodHabitMissedDayPenalty);
        }
      }
    }

    return min(maxHpValue, max(minHpValue, hp));
  }
}
