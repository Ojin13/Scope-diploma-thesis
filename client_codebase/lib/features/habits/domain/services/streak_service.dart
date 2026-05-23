import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/streak_info.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope/features/habits/domain/services/interval_navigator_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// TODO(dev): Add unit tests for this class
// Pure service class that calculates habit completion streaks
class StreakService {
  StreakService({
    HabitService? habitService,
    IntervalNavigatorService? intervalNavigatorService,
  }) : habitService = habitService ?? HabitService(),
       intervalNavigatorService =
           intervalNavigatorService ?? IntervalNavigatorService();

  final maxMonthDepth = 12;
  final maxDayDepth = 31;
  final maxWeekDepth = 7;
  final HabitService habitService;
  final IntervalNavigatorService intervalNavigatorService;

  /// To get current streak, we need to loop through completions, starting with the
  /// newest and going back to the past until completion chain is broken.
  ///
  /// IMPORTANT: Current streak only counts consecutive periods under the CURRENT
  /// interval type. If the interval type changes (e.g., from monthly to daily),
  /// the current streak resets to 0. This ensures the "current streak" accurately
  /// reflects performance under the current habit configuration.

  // TODO(dev): Move to separate isolate?
  Result<int> getCurrentStreak(Habit habit) {
    try {
      var currentStreak = 0;
      DateTime? currentlyCheckedDay;
      final newestToOldestIntervals = habit.getSortedIntervals();

      // Get the current interval's goal type - streak only counts for this type
      final currentInterval = habit.getCurrentInterval();
      if (currentInterval == null) {
        LoggerService.logError(
          'getCurrentStreak: No current interval found for habit ${habit.id}',
        );
        return const Success(0);
      }
      final currentGoalType = currentInterval.goalIntervalType;

      for (final interval in newestToOldestIntervals) {
        // If this interval has a different goal type than current, stop counting
        // This ensures current streak only reflects the current interval type
        if (interval.goalIntervalType != currentGoalType) {
          break;
        }

        if (currentlyCheckedDay == null) {
          // For the current interval we start from today
          currentlyCheckedDay = MockableDate.localNow().getEndOfDay();
        } else {
          // For historic intervals we start from the end date of the interval
          if (interval.endDate == null) {
            const msg =
                'Found historic interval with null end date! This is an invalid state.';
            LoggerService.logError(msg);
            return const Failure(msg);
          }

          currentlyCheckedDay = interval.endDate!.getEndOfDay();
        }

        final streakForInterval = _calculateStreakForInterval(
          interval: interval,
          habit: habit,
          habitService: habitService,
          currentlyCheckedDay: currentlyCheckedDay,
        );

        currentStreak += streakForInterval.streak;

        if (streakForInterval.wasBroken) {
          break;
        }
      }

      return Success(currentStreak);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to calculate current streak for habit ${habit.id}';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  /// Calculates the longest streak the user has achieved for this habit.
  /// Unlike current streak, this continues through all history to find the maximum
  /// consecutive completions, even if the streak was broken in the past.
  /// The grace period for the current incomplete period still applies.
  ///
  /// IMPORTANT: The streak is tracked with its interval type. When the interval type
  /// changes (e.g., from monthly to daily), the running streak resets. The longest
  /// streak is returned with the interval type it was accumulated under.
  Result<StreakInfo> getLongestStreak(Habit habit) {
    try {
      var currentRunningStreak = 0;
      var maxStreakInfo = StreakInfo.zero(GoalIntervalType.perDay);
      DateTime? lastCheckedDay;
      GoalIntervalType? currentStreakType;
      final newestToOldestIntervals = habit.getSortedIntervals();

      for (final interval in newestToOldestIntervals) {
        // If interval type changed, reset the running streak
        // This ensures streaks are only counted within the same interval type
        if (currentStreakType != null &&
            interval.goalIntervalType != currentStreakType) {
          currentRunningStreak = 0;
        }
        currentStreakType = interval.goalIntervalType;

        // Determine the starting day for this interval
        DateTime checkedDay;
        if (lastCheckedDay == null) {
          // For the current interval we start from today
          checkedDay = MockableDate.localNow().getEndOfDay();
        } else {
          // For historic intervals we start from the end date of the interval
          if (interval.endDate == null) {
            const msg =
                'Found historic interval with null end date! This is an invalid state.';
            LoggerService.logError(msg);
            return const Failure(msg);
          }

          checkedDay = interval.endDate!.getEndOfDay();
        }

        // Process all days/weeks/months in this interval
        while (checkedDay.isAfterOrSame(interval.startDate)) {
          final completionResult = habitService.isHabitCompletedForDay(
            habit: habit,
            date: checkedDay,
            customIntervalOnDay: interval,
          );

          switch (completionResult) {
            case Failure(:final message):
              throw Exception(message);
            case Success(:final value):
              {
                final completed = value;
                if (completed) {
                  currentRunningStreak += 1;

                  // Update max streak if current streak is longer
                  if (currentRunningStreak > maxStreakInfo.count) {
                    maxStreakInfo = StreakInfo(
                      count: currentRunningStreak,
                      intervalType: currentStreakType,
                    );
                  }
                } else {
                  // Check if this is the current period (grace period applies)
                  var isCurrentPeriod = false;
                  switch (interval.goalIntervalType) {
                    case GoalIntervalType.perDay:
                      isCurrentPeriod = checkedDay.isSameDay(
                        MockableDate.localNow(),
                      );
                    case GoalIntervalType.perWeek:
                      isCurrentPeriod = checkedDay.isInSameWeekAs(
                        MockableDate.localNow(),
                      );
                    case GoalIntervalType.perMonth:
                      isCurrentPeriod = checkedDay.isInSameMonthAs(
                        MockableDate.localNow(),
                      );
                  }

                  // If not the current period, this breaks the streak
                  if (!isCurrentPeriod) {
                    currentRunningStreak = 0;
                  }
                }

                checkedDay = _getPrevDateToCheck(interval, checkedDay);
              }
          }
        }

        lastCheckedDay = checkedDay;
      }

      return Success(maxStreakInfo);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to calculate longest streak for habit ${habit.id}';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  /// Calculates the longest streak of being free from a bad habit.
  /// This finds the longest consecutive period where there are no completion logs
  /// at all (being free from bad habit by not completing it).
  /// The grace period for the current incomplete period still applies.
  ///
  /// IMPORTANT: The streak is tracked with its interval type. When the interval type
  /// changes (e.g., from monthly to daily), the running streak resets. The longest
  /// streak is returned with the interval type it was accumulated under.
  Result<StreakInfo> getLongestFreeFromBadHabitStreak(Habit habit) {
    try {
      var currentRunningStreak = 0;
      var maxStreakInfo = StreakInfo.zero(GoalIntervalType.perDay);
      DateTime? lastCheckedDay;
      GoalIntervalType? currentStreakType;
      final newestToOldestIntervals = habit.getSortedIntervals();

      for (final interval in newestToOldestIntervals) {
        // If interval type changed, reset the running streak
        // This ensures streaks are only counted within the same interval type
        if (currentStreakType != null &&
            interval.goalIntervalType != currentStreakType) {
          currentRunningStreak = 0;
        }
        currentStreakType = interval.goalIntervalType;

        // Determine the starting day for this interval
        DateTime checkedDay;
        if (lastCheckedDay == null) {
          // For the current interval we start from today
          checkedDay = MockableDate.localNow().getEndOfDay();
        } else {
          // For historic intervals we start from the end date of the interval
          if (interval.endDate == null) {
            const msg =
                'Found historic interval with null end date! This is an invalid state.';
            LoggerService.logError(msg);
            return const Failure(msg);
          }

          checkedDay = interval.endDate!.getEndOfDay();
        }

        // Process all days/weeks/months in this interval
        while (checkedDay.isAfterOrSame(interval.startDate)) {
          final hasLogs = _hasLogsForPeriod(
            habit: habit,
            date: checkedDay,
            interval: interval,
          );

          if (!hasLogs) {
            // No logs found - this period counts as "free from bad habit"
            currentRunningStreak += 1;

            // Update max streak if current streak is longer
            if (currentRunningStreak > maxStreakInfo.count) {
              maxStreakInfo = StreakInfo(
                count: currentRunningStreak,
                intervalType: currentStreakType,
              );
            }
          } else {
            // Logs found - this breaks the streak
            // Having any logs means the user is not free from the bad habit
            currentRunningStreak = 0;
          }

          checkedDay = _getPrevDateToCheck(interval, checkedDay);
        }

        lastCheckedDay = checkedDay;
      }

      return Success(maxStreakInfo);
    } on Exception catch (e, stackTrace) {
      final msg =
          'Failed to calculate longest free from bad habit streak for habit ${habit.id}';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  /// Calculates the number of consecutive show days with any logs for the given habit.
  /// For example, if a habit is shown on Mondays, Wednesdays, and Fridays,
  /// and the user has logs for the last 3 consecutive show days, this method will
  /// return 3. If there is a gap in the logs on a show day, the count stops.
  /// The Habit does not need to be marked as completed on those days, just having any log counts.
  ///
  /// Note: If the startDate is today and today is a show day but has no logs yet,
  /// we give a "grace period" and start counting from the previous show day instead.
  /// This prevents the streak from being 0 just because the user hasn't logged today yet.
  Result<int> getNumberOfConsecutiveShowDaysWithLogs(
    Habit habit,
    DateTime startDate,
  ) {
    try {
      var consecutiveShowDaysWithLogs = 0;

      // Start from the given date
      var currentDate = startDate.getEndOfDay();

      // First, find if startDate is a show day. If not, move to the previous show day.
      if (!intervalNavigatorService.isHabitActiveOnDate(habit, currentDate)) {
        final previousActiveDay = intervalNavigatorService.getPreviousActiveDay(
          habit,
          currentDate,
        );
        if (previousActiveDay == null) {
          // No previous active day found
          return const Success(0);
        }

        currentDate = previousActiveDay;
      }

      // Always go one show day back to start counting from the previous show day.
      // (we want to ignore the startDate itself)
      final previousActiveDay = intervalNavigatorService.getPreviousActiveDay(
        habit,
        currentDate,
      );

      if (previousActiveDay == null) {
        // No previous active day found
        return const Success(0);
      }

      currentDate = previousActiveDay;

      // Iterate through show days backwards until we find a gap or run out of active days
      while (true) {
        // Check if there are any logs for this date
        final hasLogsForDate = _hasLogsForDay(habit, currentDate);

        if (!hasLogsForDate) {
          // No logs on this show day, streak is broken
          break;
        }

        consecutiveShowDaysWithLogs++;

        // Move to the previous show day
        final previousActiveDay = intervalNavigatorService.getPreviousActiveDay(
          habit,
          currentDate,
        );
        if (previousActiveDay == null) {
          // No more previous active days
          break;
        }
        currentDate = previousActiveDay;
      }

      return Success(consecutiveShowDaysWithLogs);
    } on Exception catch (e, stackTrace) {
      final msg =
          'Failed to calculate consecutive show days with logs for habit ${habit.id}';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  /// -----------------------
  /// Helper private methods
  /// -----------------------

  /// Checks if the habit has any completion logs for the given day.
  bool _hasLogsForDay(Habit habit, DateTime date) {
    return habit.completionLogs.any((log) => log.logTime.isSameDay(date));
  }

  /// Checks if the habit has any completion logs for the given date/period
  /// based on the interval's goal type (daily, weekly, or monthly).
  /// Only considers non-deleted logs.
  bool _hasLogsForPeriod({
    required Habit habit,
    required DateTime date,
    required HabitInterval interval,
  }) {
    // Filter out deleted logs
    final activeLogs = habit.completionLogs
        .where((log) => !log.isDeleted)
        .toList();

    if (interval.goalIntervalType == GoalIntervalType.perDay) {
      return activeLogs.any((log) => log.logTime.isSameDay(date));
    }

    if (interval.goalIntervalType == GoalIntervalType.perWeek) {
      final startOfWeek = date.getStartOfWeek();
      final endOfWeek = date.getEndOfWeek();
      return activeLogs.any(
        (log) => log.logTime.isBetween(start: startOfWeek, end: endOfWeek),
      );
    }

    if (interval.goalIntervalType == GoalIntervalType.perMonth) {
      return activeLogs.any(
        (log) =>
            log.logTime.year == date.year && log.logTime.month == date.month,
      );
    }

    return false;
  }

  StreakResult _calculateStreakForInterval({
    required HabitInterval interval,
    required Habit habit,
    required HabitService habitService,
    required DateTime currentlyCheckedDay,
  }) {
    var currentStreak = 0;

    while (currentlyCheckedDay.isAfterOrSame(interval.startDate)) {
      final completionResult = habitService.isHabitCompletedForDay(
        habit: habit,
        date: currentlyCheckedDay,
        customIntervalOnDay: interval,
      );

      switch (completionResult) {
        case Failure(:final message):
          throw Exception(message);
        case Success(:final value):
          {
            final completed = value;
            if (completed) {
              currentStreak += 1;
            } else {
              // If not completed, check if we are checking the current day/week/month
              // based on the goal interval type. If we are, we don't break the streak yet
              // as the user still has time to complete it until the end of the day/week/month.
              switch (interval.goalIntervalType) {
                // Check if checked day is today
                case GoalIntervalType.perDay:
                  {
                    if (!currentlyCheckedDay.isSameDay(
                      MockableDate.localNow(),
                    )) {
                      return StreakResult(
                        streak: currentStreak,
                        wasBroken: true,
                      );
                    }
                  }

                // Check if checked day is in the current week
                case GoalIntervalType.perWeek:
                  {
                    if (!currentlyCheckedDay.isInSameWeekAs(
                      MockableDate.localNow(),
                    )) {
                      return StreakResult(
                        streak: currentStreak,
                        wasBroken: true,
                      );
                    }
                  }

                // Check if checked day is in the current month
                case GoalIntervalType.perMonth:
                  {
                    if (!currentlyCheckedDay.isInSameMonthAs(
                      MockableDate.localNow(),
                    )) {
                      return StreakResult(
                        streak: currentStreak,
                        wasBroken: true,
                      );
                    }
                  }
              }
            }

            currentlyCheckedDay = _getPrevDateToCheck(
              interval,
              currentlyCheckedDay,
            );
          }
      }
    }

    return StreakResult(streak: currentStreak, wasBroken: false);
  }

  DateTime _getPrevDateToCheck(HabitInterval interval, DateTime currentDate) {
    // 1.) For perDay goals, we need to check showIntervalType
    if (interval.goalIntervalType == GoalIntervalType.perDay) {
      switch (interval.showHabitIntervalType) {
        case ShowHabitIntervalType.daily:
          return _getPrevShowDayInWeek(interval, currentDate);
        case ShowHabitIntervalType.monthly:
          return _getPrevShowDayInMonth(interval, currentDate);
      }
    }

    // 2.) For perWeek goals, go to the end of previous week
    if (interval.goalIntervalType == GoalIntervalType.perWeek) {
      return currentDate.subtract(const Duration(days: 7)).getEndOfWeek();
    }

    // 3.) For perMonth goals, go to the end of previous month
    if (interval.goalIntervalType == GoalIntervalType.perMonth) {
      return currentDate.getLastDayOfPreviousMonth().getEndOfDay();
    }

    final errorMsg =
        'Failed to get previous date to check for streak. Unknown interval type: ${interval.goalIntervalType}';
    LoggerService.logError(errorMsg);
    throw Exception(errorMsg);
  }

  /// Gets the previous day when the habit should be shown.
  /// Only for habits with "monthly" show interval.
  DateTime _getPrevShowDayInMonth(
    HabitInterval interval,
    DateTime currentDate, {
    int monthDepth = 0,
    int dayDepth = 0,
  }) {
    if (interval.showHabitIntervalType != ShowHabitIntervalType.monthly) {
      const errorMsg =
          'StreakService: _getPrevShowDayInMonth called for non-monthly interval.';
      LoggerService.logError(errorMsg);
      throw Exception(errorMsg);
    }

    // List 1 - 31 (days in month)
    final showOnDays = interval.showHabitOnDays.toIntList()..sort();

    if (showOnDays.isEmpty) {
      const errorMsg =
          'StreakService: _getPrevShowDayInMonth found empty showOnDays list.';
      LoggerService.logError(errorMsg);
      throw Exception(errorMsg);
    }

    final currentDayIndex = showOnDays.indexOf(currentDate.day);

    if (currentDayIndex != -1) {
      if (currentDayIndex > 0) {
        // Eg: Today is 15th, showOnDays = [5, 15, 25]
        // prevShowWasDaysAgo = 15 - 5 = 10
        // So we go back 10 days to the 5th
        final prevShowWasDaysAgo =
            currentDate.day - showOnDays[currentDayIndex - 1];
        return currentDate.subtract(Duration(days: prevShowWasDaysAgo));
      } else {
        // Go to the last show day in the previous month
        // Eg: Today is 5th, showOnDays = [5, 15, 25]
        // We need to go to 25th of previous month
        final lastDayOfPrevMonth = currentDate.getLastDayOfPreviousMonth().day;

        final lastShowDay = showOnDays.last;

        // If the last show day exists in the previous month
        // Eg February has 28 days, and we are looking for the 31st...
        if (lastShowDay <= lastDayOfPrevMonth) {
          return DateTime(currentDate.year, currentDate.month - 1, lastShowDay);
        } else {
          // If last show day doesn't exist in previous month (eg 31st day),
          // find the highest valid day.
          final highestValidShowDay = showOnDays
              .where((day) => day <= lastDayOfPrevMonth)
              .lastOrNull;

          if (highestValidShowDay != null) {
            return DateTime(
              currentDate.year,
              currentDate.month - 1,
              highestValidShowDay,
            );
          } else {
            // No valid show days in previous month, go further back
            final prevMonth = currentDate.getStartOfPrevMonth();

            // WARNING: Be aware of recursion here
            // If we scanned more than 12 months and still didn't find a show day, the habit
            // configuration of showOnDays must be invalid (eg. beyond 31, or less then 1)
            if (monthDepth > maxMonthDepth) {
              final errorMsg =
                  'StreakService: _getPrevShowDayInMonth reached max recursion depth. Maybe showOnDays is empty?. Current showOnDays value: ${interval.showHabitOnDays}';
              LoggerService.logError(errorMsg);
              throw Exception(errorMsg);
            }

            return _getPrevShowDayInMonth(
              interval,
              prevMonth,
              monthDepth: monthDepth + 1,
            );
          }
        }
      }
    } else {
      // WARNING: Be aware of recursion here
      // If today is not a show day, try to call this method again with yesterday's date.
      if (dayDepth > maxDayDepth) {
        LoggerService.logError(
          'StreakService: _getPrevShowDayInMonth reached max recursion depth. Maybe showOnDays is empty?. Current showOnDays value: ${interval.showHabitOnDays}',
        );
        throw Exception('Invalid habit showOnDays configuration!');
      }

      return _getPrevShowDayInMonth(
        interval,
        currentDate.previousDay(),
        monthDepth: monthDepth,
        dayDepth: dayDepth + 1,
      );
    }
  }

  /// Gets the previous day when the habit should be shown.
  /// Only for habits with "daily" show interval.
  DateTime _getPrevShowDayInWeek(
    HabitInterval interval,
    DateTime currentDate, {
    int depth = 0,
  }) {
    if (interval.showHabitIntervalType != ShowHabitIntervalType.daily) {
      const errorMsg = '_getPrevShowDayInWeek called for non-daily interval.';
      LoggerService.logError(errorMsg);
      throw Exception(errorMsg);
    }

    // List 1 - 7 (Mon - Sun)
    final showOnDays = interval.showHabitOnDays.toIntList()..sort();

    if (showOnDays.isEmpty) {
      const errorMsg = 'Found empty showOnDays list';
      LoggerService.logError(errorMsg);
      throw Exception(errorMsg);
    }

    final currentDayIndex = showOnDays.indexOf(currentDate.weekday);

    if (currentDayIndex != -1) {
      if (currentDayIndex > 0) {
        // Eg: Today is Wednesday (3), showOnDays = [1, 3, 5]
        // prevShowWasDaysAgo = 3 - 1 = 2
        // So we go back 2 days to Monday
        final prevShowWasDaysAgo =
            currentDate.weekday - showOnDays[currentDayIndex - 1];
        return currentDate.subtract(Duration(days: prevShowWasDaysAgo));
      } else {
        // Go to the last day in the previous week
        // Eg: Today is Monday (1), showOnDays = [1, 3, 5]
        // daysToSubtract = (1 - 5) + 7 = 3
        final daysToSubtract = (currentDate.weekday - showOnDays.last) + 7;
        return currentDate.subtract(Duration(days: daysToSubtract));
      }
    } else {
      // WARNING: Be aware of recursion here
      // If today is not a show day, try to call this method again with yesterday's date.
      // ----------------------------------

      // If we scanned more than 7 days (whole week) and still didn't find a show day, the habit
      // configuration of showOnDays is invalid (empty array).
      if (depth > maxWeekDepth) {
        final errorMsg =
            'Reached max recursion depth. Maybe showOnDays is empty?. Current showOnDays value: $showOnDays';
        LoggerService.logError(errorMsg);
        throw Exception(errorMsg);
      }

      return _getPrevShowDayInWeek(
        interval,
        currentDate.previousDay(),
        depth: depth + 1,
      );
    }
  }
}

class StreakResult {
  StreakResult({required this.streak, required this.wasBroken});
  final int streak;
  final bool wasBroken;
}
