import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

extension DateTimeX on DateTime {
  DateTime getStartOfDay() {
    return DateTime(year, month, day);
  }

  DateTime getEndOfDay() {
    return DateTime(year, month, day, 23, 59, 59, 999);
  }

  // Adds whole calendar days, keeping the clock time. Prefer this over
  // add(Duration(days: N)) so DST transitions do not silently shift the hour.
  DateTime addCalendarDays(int days) =>
      DateTime(year, month, day + days, hour, minute, second, millisecond);

  DateTime nextDay() => addCalendarDays(1);

  DateTime previousDay() => addCalendarDays(-1);

  // Monday at 00:00.
  DateTime getStartOfWeek() {
    final monday = subtract(Duration(days: weekday - 1));
    return DateTime(monday.year, monday.month, monday.day).getStartOfDay();
  }

  // Sunday at 23:59.
  DateTime getEndOfWeek() {
    final sunday = add(Duration(days: 7 - weekday));
    return DateTime(sunday.year, sunday.month, sunday.day).getEndOfDay();
  }

  DateTime getStartOfMonth() {
    return DateTime(year, month).getStartOfDay();
  }

  DateTime getEndOfMonth() {
    // Day 0 in Dart rolls to the last day of the previous month,
    // so month+1 day 0 gives us the last day of this month.
    final lastDay = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, lastDay).getEndOfDay();
  }

  DateTime getStartOfYear() {
    return DateTime(year).getStartOfDay();
  }

  DateTime getEndOfYear() {
    return DateTime(year, 12, 31).getEndOfDay();
  }

  bool isBetween({required DateTime start, required DateTime end}) {
    return isAfter(start) && isBefore(end) ||
        isAtSameMomentAs(start) ||
        isAtSameMomentAs(end);
  }

  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  bool isBeforeThisDay() {
    final today = MockableDate.localNow().getStartOfDay();
    return isBefore(today);
  }

  DateTime getLastDayOfPreviousMonth() {
    return DateTime(year, month, 0);
  }

  DateTime getStartOfPrevMonth() {
    final prevMonth = month == 1 ? 12 : month - 1;
    final prevMonthYear = month == 1 ? year - 1 : year;
    return DateTime(prevMonthYear, prevMonth).getStartOfDay();
  }

  bool isAfterOrSame(DateTime other) {
    return isAfter(other) || isAtSameMomentAs(other);
  }

  bool isTomorrowOrFurther() {
    final today = MockableDate.localNow().getStartOfDay();
    final tomorrow = today.nextDay();
    return isAfter(tomorrow) || isAtSameMomentAs(tomorrow);
  }

  bool isYesterdayOrEarlier() {
    final startOfToday = MockableDate.localNow().getStartOfDay();
    return isBefore(startOfToday);
  }

  bool isBeforeOrSame(DateTime other) {
    return isBefore(other) || isAtSameMomentAs(other);
  }

  bool isInSameWeekAs(DateTime other) {
    final thisWeekStart = getStartOfWeek();
    final thisWeekEnd = getEndOfWeek();
    return other.isBetween(start: thisWeekStart, end: thisWeekEnd);
  }

  bool isInSameMonthAs(DateTime other) {
    return year == other.year && month == other.month;
  }

  String getDayShortcut() {
    const dayNames = ['', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
    return dayNames[weekday];
  }

  String getDayName() {
    const dayNames = [
      '',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return dayNames[weekday];
  }

  String getMonthName() {
    const monthNames = [
      '',
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return monthNames[month];
  }

  String getMonthAbbreviation() => getMonthName().substring(0, 3);

  String getReadableWeekRange() {
    final startOfWeek = getStartOfWeek();
    final endOfWeek = getEndOfWeek();
    return '${startOfWeek.day}. ${startOfWeek.getMonthName()} - ${endOfWeek.day}. ${endOfWeek.getMonthName()} ${endOfWeek.year}';
  }

  // ISO week year can differ from the calendar year around the edges.
  // Dec 29-31 can fall into week 1 of the next year, and Jan 1-3
  // can fall into the last week of the previous year.
  int getIsoWeekYear() {
    if (month == 12 && day >= 29) {
      final jan4NextYear = DateTime(year + 1, 1, 4);
      final week1MondayNextYear = jan4NextYear.getStartOfWeek();
      if (!isBefore(week1MondayNextYear)) {
        return year + 1;
      }
    }

    if (month == 1 && day <= 3) {
      final jan4ThisYear = DateTime(year, 1, 4);
      final week1MondayThisYear = jan4ThisYear.getStartOfWeek();
      if (isBefore(week1MondayThisYear)) {
        return year - 1;
      }
    }

    return year;
  }

  int getWeekNumber() {
    // ISO-8601 week 1 is the one containing January 4th.
    final isoYear = getIsoWeekYear();
    final jan4 = DateTime(isoYear, 1, 4);
    final week1Monday = jan4.getStartOfWeek();

    final daysSinceWeek1 = difference(week1Monday).inDays;
    return (daysSinceWeek1 ~/ 7) + 1;
  }

  // 19. January 2024
  String toReadableDate() {
    return '$day. ${getMonthName()} $year';
  }

  // 19. January 2024 at 14:30:45
  String toReadableDateWithSeconds() {
    return '$day. ${getMonthName()} $year at ${toReadableHourMinute()}:${second.toString().padLeft(2, '0')}';
  }

  // 19. Jan 2024
  String toShortReadableDate() {
    final monthShortcut = getMonthName().substring(0, 3);
    return '$day. $monthShortcut $year';
  }

  // 14:30
  String toReadableHourMinute() {
    final hourStr = hour.toString().padLeft(2, '0');
    final minuteStr = minute.toString().padLeft(2, '0');
    return '$hourStr:$minuteStr';
  }

  // Monday, 19. January
  String toReadableDateWithDay() {
    return '${getDayName()}, $day. ${getMonthName()}';
  }

  // 19.1. 2024
  String toReadableNumberDate() {
    return '$day.$month. $year';
  }

  String toReadableDateByTimePeriodType(
    TimePeriodType type, {
    bool showWeekNumber = false,
  }) {
    var result = '';

    switch (type) {
      case TimePeriodType.day:
        result = toReadableDate();
      case TimePeriodType.week:
        result = getReadableWeekRange();
      case TimePeriodType.month:
        result = '${getMonthName()} $year';
      case TimePeriodType.year:
        result = '$year';
    }

    if (showWeekNumber) {
      result += ' (Week ${getWeekNumber()})';
    }

    return result;
  }

  int daysUntil() {
    final thisDate = MockableDate.localNow().getStartOfDay();

    return difference(thisDate).inDays;
  }

  // Keeps this date but swaps the time component for the current wall clock.
  // Handy when logging a "now" event against a day the user picked.
  DateTime withCurrentTime() {
    final now = MockableDate.localNow();
    return DateTime(
      year,
      month,
      day,
      now.hour,
      now.minute,
      now.second,
      now.millisecond,
    );
  }

  DateTime getStartOfTimePeriod(TimePeriodType type) {
    return switch (type) {
      TimePeriodType.day => getStartOfDay(),
      TimePeriodType.week => getStartOfWeek(),
      TimePeriodType.month => getStartOfMonth(),
      TimePeriodType.year => getStartOfYear(),
    };
  }

  DateTime getEndOfTimePeriod(TimePeriodType type) {
    return switch (type) {
      TimePeriodType.day => getEndOfDay(),
      TimePeriodType.week => getEndOfWeek(),
      TimePeriodType.month => getEndOfMonth(),
      TimePeriodType.year => getEndOfYear(),
    };
  }

  DateTime getStartOfGoalInterval(GoalIntervalType type) {
    return switch (type) {
      GoalIntervalType.perDay => getStartOfDay(),
      GoalIntervalType.perWeek => getStartOfWeek(),
      GoalIntervalType.perMonth => getStartOfMonth(),
    };
  }

  bool isInSamePeriodAs(DateTime other, TimePeriodType periodType) {
    return switch (periodType) {
      TimePeriodType.day => isSameDay(other),
      TimePeriodType.week => isInSameWeekAs(other),
      TimePeriodType.month => isInSameMonthAs(other),
      TimePeriodType.year => year == other.year,
    };
  }

  // Monday of the first week that starts inside the given period. If the
  // Monday of the week holding the period's first day falls in the previous
  // period, we skip one week forward so the result stays in range.
  DateTime getFirstWeekOfPeriod(TimePeriodType fromType) {
    final periodStart = switch (fromType) {
      TimePeriodType.month => getStartOfMonth(),
      TimePeriodType.year => getStartOfYear(),
      _ => getStartOfTimePeriod(fromType),
    };
    final monday = periodStart.getStartOfWeek();
    if (monday.isBefore(periodStart)) {
      return monday.add(const Duration(days: 7));
    }
    return monday;
  }

  DateTime getFirstMonthOfPeriod(TimePeriodType fromType) {
    return switch (fromType) {
      TimePeriodType.year => getStartOfYear(),
      _ => getStartOfMonth(),
    };
  }

  // Clamp used for keeping deadlines inside their parent boundary.
  DateTime clampBefore(DateTime max) => isAfter(max) ? max : this;

  // yyyy-MM-dd, safe to use in URLs.
  String toDateString() {
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$year-$m-$d';
  }

  String timePeriodTitle(TimePeriodType periodType) {
    return switch (periodType) {
      TimePeriodType.day => getDayName(),
      TimePeriodType.week => 'Week ${getWeekNumber()} of $year',
      TimePeriodType.month => '${getMonthName()} $year',
      TimePeriodType.year => '$year',
    };
  }

  String timePeriodSubtitle(TimePeriodType periodType) {
    return switch (periodType) {
      TimePeriodType.day => toReadableDate(),
      TimePeriodType.week => getReadableWeekRange(),
      TimePeriodType.month => '$year',
      TimePeriodType.year => '',
    };
  }

  // Month arithmetic clamps the day so Jan 31 + 1 month lands on the last
  // day of February. Year uses DateTime, which rolls Feb 29 to Mar 1 on
  // non-leap years.
  DateTime advanceBy(TimePeriodType periodType, int offset) {
    if (offset == 0) return this;
    return switch (periodType) {
      TimePeriodType.day => add(Duration(days: offset)),
      TimePeriodType.week => add(Duration(days: offset * 7)),
      TimePeriodType.month => () {
        final targetMonth = month + offset;
        final maxDay = DateTime(year, targetMonth + 1, 0).day;
        return DateTime(year, targetMonth, day.clamp(1, maxDay));
      }(),
      TimePeriodType.year => DateTime(year + offset, month, day),
    };
  }
}

extension TimePeriodTypeX on TimePeriodType {
  // Ordering: day is smallest, year is largest.
  bool isLargerThan(TimePeriodType other) {
    const order = [
      TimePeriodType.day,
      TimePeriodType.week,
      TimePeriodType.month,
      TimePeriodType.year,
    ];
    return order.indexOf(this) > order.indexOf(other);
  }

  String get displayName {
    switch (this) {
      case TimePeriodType.day:
        return 'Day';
      case TimePeriodType.week:
        return 'Week';
      case TimePeriodType.month:
        return 'Month';
      case TimePeriodType.year:
        return 'Year';
    }
  }

  // Year goes to month, month goes to week. Day and week have no child.
  TimePeriodType? get childPeriodType => switch (this) {
    TimePeriodType.year => TimePeriodType.month,
    TimePeriodType.month => TimePeriodType.week,
    _ => null,
  };
}

extension TimePeriodNavigationX on DateTime {
  DateTime advanceByPeriods(TimePeriodType type, int offset) {
    return switch (type) {
      TimePeriodType.day => add(Duration(days: offset)),
      TimePeriodType.week => add(Duration(days: 7 * offset)),
      TimePeriodType.month => DateTime(year, month + offset),
      TimePeriodType.year => DateTime(year + offset),
    };
  }

  int periodsBetween(DateTime other, TimePeriodType type) {
    return switch (type) {
      TimePeriodType.day => other.difference(this).inDays,
      TimePeriodType.week => other.difference(this).inDays ~/ 7,
      TimePeriodType.month => (other.year - year) * 12 + other.month - month,
      TimePeriodType.year => other.year - year,
    };
  }
}
