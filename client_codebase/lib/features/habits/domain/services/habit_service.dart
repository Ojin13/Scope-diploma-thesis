import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_status.dart';
import 'package:scope/features/habits/domain/services/habit_unit_conversion_service.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/domain/services/unit_converter_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

// TODO(dev): Write unit tests for this class
// Pure service class for habit-related logic (no side effects)
class HabitService {
  // Checks if the habit meets its goal for the given day under the active interval.
  Result<bool> isHabitCompletedForDay({
    required Habit habit,
    required DateTime date,
    HabitInterval? customIntervalOnDay,
  }) {
    try {
      // 1. Get the habit interval that was active on the given date or
      // use the provided custom interval for that date (for interval overlaps)
      final intervalOnDay =
          customIntervalOnDay ?? habit.getIntervalForDate(date);

      if (intervalOnDay == null) {
        return const Failure(
          'No active habit interval found for the given date.',
        );
      }

      // 2. Get all completion logs for the habit within that interval
      final completionLogsInInterval = _getCompletionLogsInInterval(
        habit: habit,
        date: date,
        intervalOnDay: intervalOnDay,
      );

      // 3. Check if the logs satisfy the interval's unit goal
      return Success(
        _logsSatisfyIntervalUnitGoal(
          habit: habit,
          interval: intervalOnDay,
          logs: completionLogsInInterval,
        ),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to determine if habit is completed';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // Returns habits scheduled for the given day based on their current interval.
  Result<List<Habit>> getHabitsForDay({
    required List<Habit> allHabits,
    required DateTime date,
  }) {
    try {
      final result = allHabits.where((habit) {
        final intervalForTheDay = habit.getIntervalForDate(date);

        // If no interval is found for the date, the habit is not active
        if (intervalForTheDay == null) {
          return false;
        }

        // Don't show the habit after its end date (end date is inclusive)
        if (habit.endDate != null &&
            date.getStartOfDay().isAfter(habit.endDate!.getStartOfDay())) {
          return false;
        }

        final habitDays = _getIntervalDays(intervalForTheDay);

        // Check the start date of the interval. Compare at day-granularity
        // because startDate may carry a time component (creation-time clock,
        // or UTC midnight that became a local offset after a sync round
        // trip) which would otherwise hide the habit on its own start day.
        if (date.getStartOfDay().isBefore(
          intervalForTheDay.startDate.getStartOfDay(),
        )) {
          return false;
        }

        // Don't show the habit before its creation date
        // E.g.: I create a weekly habit on a Wednesday, so the start date is
        // set to monday (weekly interval), and the createdAt is Wednesday.
        // The habit should be displayed starting wednesday, not Monday.
        if (date.getStartOfDay().isBefore(
          intervalForTheDay.createdAt.getStartOfDay(),
        )) {
          return false;
        }

        final dayOfWeek = date.weekday; // 1 (Monday) to 7 (Sunday)
        final dayOfMonth = date.day; // 1 to 31

        switch (intervalForTheDay.showHabitIntervalType) {
          case ShowHabitIntervalType.daily:
            return habitDays.contains(dayOfWeek);
          case ShowHabitIntervalType.monthly:
            return habitDays.contains(dayOfMonth);
        }
      }).toList();

      return Success(result);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to filter habits for the day';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Result<HabitStatus> getHabitStatusForDay({
    required Habit habit,
    required DateTime date,
  }) {
    try {
      final isCompletedResult = isHabitCompletedForDay(
        habit: habit,
        date: date,
      );

      switch (isCompletedResult) {
        case Failure(:final message):
          {
            return Failure(message);
          }

        case Success(:final value):
          {
            final habitCompleted = value;

            // 1. Get the habit interval that was active on the given date
            final intervalOnDay = habit.getIntervalForDate(date);

            if (intervalOnDay == null) {
              return const Failure(
                'No active interval found for the habit on the given date.',
              );
            }

            // 2. Get all completion logs for the habit within that interval
            final completionLogsInInterval = _getCompletionLogsInInterval(
              habit: habit,
              date: date,
              intervalOnDay: intervalOnDay,
            );

            final currentCompletions = _getTotalCompletionsForInterval(
              interval: intervalOnDay,
              logs: completionLogsInInterval,
            );

            var completionStatus = HabitCompletionStatus.inProgress;

            if (habitCompleted) {
              completionStatus = HabitCompletionStatus.completed;
            } else if (_isHabitMissedForDate(habit: habit, date: date)) {
              completionStatus = HabitCompletionStatus.missed;
            }

            // Bad habits with any completions reset the free from bad habit streak
            if (habit.isBadHabit) {
              if (currentCompletions > 0) {
                completionStatus = HabitCompletionStatus.badHabitReset;
              } else {
                completionStatus = HabitCompletionStatus.badHabitFree;
              }
            } else {
              // Good Habits
              if (habitCompleted) {
                completionStatus = HabitCompletionStatus.completed;
              } else if (_isHabitMissedForDate(habit: habit, date: date)) {
                completionStatus = HabitCompletionStatus.missed;
              }
            }

            // Get current streak
            final streakResult = StreakService().getCurrentStreak(habit);

            if (streakResult is Failure) {
              return Failure(streakResult.getFailureMessage()!);
            }

            return Success(
              HabitStatus(
                habitId: habit.id,
                date: date,
                status: completionStatus,
                currentCompletionsInInterval: currentCompletions,
                currentStreak: streakResult.getOrDefault(0),
              ),
            );
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to determine habit status for the day';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  List<HabitCompletionLog> _getCompletionLogsInInterval({
    required Habit habit,
    required DateTime date,
    required HabitInterval intervalOnDay,
  }) {
    var completionLogsInInterval = <HabitCompletionLog>[];

    if (intervalOnDay.goalIntervalType == GoalIntervalType.perDay) {
      completionLogsInInterval = habit.completionLogs
          .where(
            (log) =>
                log.logTime.year == date.year &&
                log.logTime.month == date.month &&
                log.logTime.day == date.day,
          )
          .toList();
    }

    if (intervalOnDay.goalIntervalType == GoalIntervalType.perWeek) {
      final startOfWeek = date.getStartOfWeek();
      final endOfWeek = date.getEndOfWeek();
      completionLogsInInterval = habit.completionLogs
          .where(
            (log) => log.logTime.isBetween(start: startOfWeek, end: endOfWeek),
          )
          .toList();
    }

    if (intervalOnDay.goalIntervalType == GoalIntervalType.perMonth) {
      completionLogsInInterval = habit.completionLogs
          .where(
            (log) =>
                log.logTime.year == date.year &&
                log.logTime.month == date.month,
          )
          .toList();
    }

    return completionLogsInInterval;
  }

  bool _isHabitMissedForDate({required Habit habit, required DateTime date}) {
    final intervalOnDay = habit.getIntervalForDate(date);

    if (intervalOnDay == null) {
      return false;
    }

    // Future dates cannot be marked as missed
    if (date.isAfter(MockableDate.localNow())) {
      return false;
    }

    final completionLogsInInterval = _getCompletionLogsInInterval(
      habit: habit,
      date: date,
      intervalOnDay: intervalOnDay,
    );

    final isCompleted = _logsSatisfyIntervalUnitGoal(
      habit: habit,
      interval: intervalOnDay,
      logs: completionLogsInInterval,
    );

    // Completed habits cannot be marked as missed
    if (isCompleted) {
      return false;
    }

    // Daily habits are missed if not completed by the end of the day
    if (intervalOnDay.goalIntervalType == GoalIntervalType.perDay) {
      return MockableDate.localNow().isAfter(date.getEndOfDay());
    }

    // Weekly habits are missed if not completed by the end of the week (Sunday midnight)
    if (intervalOnDay.goalIntervalType == GoalIntervalType.perWeek) {
      return MockableDate.localNow().isAfter(date.getEndOfWeek());
    }

    if (intervalOnDay.goalIntervalType == GoalIntervalType.perMonth) {
      return MockableDate.localNow().isAfter(date.getEndOfMonth());
    }

    return true;
  }

  // Parses the stored show-on-days string into ints (1-7 weekly, 1-31 monthly).
  List<int> _getIntervalDays(HabitInterval interval) {
    final days = interval.showHabitOnDays.toIntList();

    switch (interval.showHabitIntervalType) {
      case ShowHabitIntervalType.daily:
        if (days.any((day) => day < 1 || day > 7)) {
          throw ArgumentError('Daily interval values must be between 1 and 7.');
        } else {
          return days;
        }
      case ShowHabitIntervalType.monthly:
        if (days.any((day) => day < 1 || day > 31)) {
          throw ArgumentError(
            'Monthly interval values must be between 1 and 31.',
          );
        } else {
          return days;
        }
    }
  }

  double _getTotalCompletionsForInterval({
    required HabitInterval interval,
    required List<HabitCompletionLog> logs,
  }) {
    final goalUnitType = UnitService.getUnitTypeByUnitId(
      interval.goalUnitId,
    );

    // logs whose unit is incompatible with the goal unit contribute 0.
    return HabitUnitConversionService.calculateTotalWithUnitConversion(
      goalUnitType: goalUnitType,
      goalUnitId: interval.goalUnitId,
      logs: logs,
    );
  }

  bool _logsSatisfyIntervalUnitGoal({
    required Habit habit,
    required HabitInterval interval,
    required List<HabitCompletionLog> logs,
  }) {
    final totalCompletions = _getTotalCompletionsForInterval(
      interval: interval,
      logs: logs,
    );

    // Completion for bad habit means any day that has more than 0 completions
    // Having 0 completions means the bad habit was successfully avoided for the day
    if (habit.isBadHabit) {
      return totalCompletions > 0;
    }

    return totalCompletions >= interval.completionGoal;
  }
}
