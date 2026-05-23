import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class IntervalNavigatorService {
  // ignores show days, just adds the interval
  DateTime getNextIntervalDate(
    DateTime currentDate,
    TimePeriodType intervalType,
  ) {
    switch (intervalType) {
      case TimePeriodType.day:
        return currentDate.nextDay();
      case TimePeriodType.week:
        return currentDate.addCalendarDays(7);
      case TimePeriodType.month:
        return DateTime(
          currentDate.year,
          currentDate.month + 1,
          currentDate.day,
        );
      case TimePeriodType.year:
        return DateTime(
          currentDate.year + 1,
          currentDate.month,
          currentDate.day,
        );
    }
  }

  // ignores show days, just subtracts the interval
  DateTime getPreviousIntervalDate(
    DateTime currentDate,
    TimePeriodType intervalType,
  ) {
    switch (intervalType) {
      case TimePeriodType.day:
        return currentDate.previousDay();
      case TimePeriodType.week:
        return currentDate.addCalendarDays(-7);
      case TimePeriodType.month:
        return DateTime(
          currentDate.year,
          currentDate.month - 1,
          currentDate.day,
        );
      case TimePeriodType.year:
        return DateTime(
          currentDate.year - 1,
          currentDate.month,
          currentDate.day,
        );
    }
  }

  bool canGoToPreviousInterval(
    Habit habit,
    TimePeriodType intervalType,
    DateTime currentDate,
  ) {
    if (intervalType == TimePeriodType.day) {
      return getPreviousActiveDay(habit, currentDate) != null;
    } else {
      final previousDate = getPreviousIntervalDate(currentDate, intervalType);
      final previousPeriodEnd = _getPeriodEnd(previousDate, intervalType);
      return !previousPeriodEnd.isBefore(habit.startDate.getStartOfDay());
    }
  }

  bool canGoToNextInterval(
    Habit habit,
    TimePeriodType intervalType,
    DateTime currentDate, {
    bool canGoToFutureIntervals = false,
  }) {
    if (intervalType == TimePeriodType.day) {
      final nextActiveDay = getNextActiveDay(habit, currentDate);

      if (nextActiveDay == null) {
        return false;
      }

      if (!canGoToFutureIntervals) {
        return !nextActiveDay.isAfter(MockableDate.localNow());
      }

      return true;
    } else {
      final currentInterval = habit.getCurrentInterval();
      final nextDate = getNextIntervalDate(currentDate, intervalType);

      if (!canGoToFutureIntervals) {
        if (nextDate.isAfter(MockableDate.localNow())) {
          return false;
        }
      }

      final nextPeriodStart = _getPeriodStart(nextDate, intervalType);

      // endDate is inclusive
      if (habit.endDate != null) {
        final habitEndDate = habit.endDate!.getStartOfDay();
        if (nextPeriodStart.isAfter(habitEndDate)) {
          return false;
        }
      }

      if (currentInterval?.endDate == null) {
        return true;
      }

      final intervalEndDate = currentInterval!.endDate!.getStartOfDay();

      // allow when the interval still overlaps the next period or we're on its last day
      return intervalEndDate.isAfter(nextPeriodStart) ||
          intervalEndDate.isSameDay(currentDate);
    }
  }

  DateTime _getPeriodStart(DateTime date, TimePeriodType intervalType) {
    switch (intervalType) {
      case TimePeriodType.day:
        return date.getStartOfDay();
      case TimePeriodType.week:
        return date.getStartOfWeek();
      case TimePeriodType.month:
        return date.getStartOfMonth();
      case TimePeriodType.year:
        return date.getStartOfYear();
    }
  }

  DateTime _getPeriodEnd(DateTime date, TimePeriodType intervalType) {
    switch (intervalType) {
      case TimePeriodType.day:
        return date.getEndOfDay();
      case TimePeriodType.week:
        return date.getEndOfWeek();
      case TimePeriodType.month:
        return date.getEndOfMonth();
      case TimePeriodType.year:
        return date.getEndOfYear();
    }
  }

  ({DateTime start, DateTime end}) getPeriodBoundaries(
    DateTime date,
    TimePeriodType intervalType,
  ) {
    return (
      start: _getPeriodStart(date, intervalType),
      end: _getPeriodEnd(date, intervalType),
    );
  }

  // walks forward up to 365 days to avoid infinite loops on bad config
  DateTime? getNextActiveDay(Habit habit, DateTime currentDate) {
    const maxDaysToCheck = 365;
    var checkDate = currentDate.nextDay();

    for (var i = 0; i < maxDaysToCheck; i++) {
      if (habit.endDate != null &&
          checkDate.getStartOfDay().isAfter(habit.endDate!.getStartOfDay())) {
        return null;
      }

      final currentInterval = habit.getCurrentInterval();
      if (currentInterval?.endDate != null) {
        if (checkDate.getStartOfDay().isAfter(
          currentInterval!.endDate!.getStartOfDay(),
        )) {
          return null;
        }
      }

      if (isHabitActiveOnDate(habit, checkDate)) {
        return checkDate;
      }

      checkDate = checkDate.nextDay();
    }

    return null;
  }

  // walks backward up to 365 days to avoid infinite loops on bad config
  DateTime? getPreviousActiveDay(Habit habit, DateTime currentDate) {
    const maxDaysToCheck = 365;
    var checkDate = currentDate.previousDay();

    for (var i = 0; i < maxDaysToCheck; i++) {
      if (checkDate.getStartOfDay().isBefore(habit.startDate.getStartOfDay())) {
        return null;
      }

      if (isHabitActiveOnDate(habit, checkDate)) {
        return checkDate;
      }

      checkDate = checkDate.previousDay();
    }

    return null;
  }

  // mirrors HabitService.getHabitsForDay
  bool isHabitActiveOnDate(Habit habit, DateTime date) {
    final intervalForTheDay = habit.getIntervalForDate(date);

    if (intervalForTheDay == null) {
      return false;
    }

    // endDate is inclusive
    if (habit.endDate != null &&
        date.getStartOfDay().isAfter(habit.endDate!.getStartOfDay())) {
      return false;
    }

    // compare by day so clock time or sync drift does not hide the start day
    if (date.getStartOfDay().isBefore(
      intervalForTheDay.startDate.getStartOfDay(),
    )) {
      return false;
    }

    // weekly interval created on Wed must only show from Wed, not the Monday the interval starts
    if (date.getStartOfDay().isBefore(
      intervalForTheDay.createdAt.getStartOfDay(),
    )) {
      return false;
    }

    final habitDays = getIntervalDays(intervalForTheDay);
    final dayOfWeek = date.weekday;
    final dayOfMonth = date.day;

    switch (intervalForTheDay.showHabitIntervalType) {
      case ShowHabitIntervalType.daily:
        return habitDays.contains(dayOfWeek);
      case ShowHabitIntervalType.monthly:
        return habitDays.contains(dayOfMonth);
    }
  }

  List<int> getIntervalDays(HabitInterval interval) {
    final days = interval.showHabitOnDays.toIntList();

    switch (interval.showHabitIntervalType) {
      case ShowHabitIntervalType.daily:
        if (days.any((day) => day < 1 || day > 7)) {
          throw ArgumentError('Daily interval values must be between 1 and 7.');
        }
        return days;
      case ShowHabitIntervalType.monthly:
        if (days.any((day) => day < 1 || day > 31)) {
          throw ArgumentError(
            'Monthly interval values must be between 1 and 31.',
          );
        }
        return days;
    }
  }
}
