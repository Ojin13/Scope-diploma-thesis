import 'package:scope_core/extensions/date_time_extensions.dart';

class TimeSpanGenerator {
  static List<DateTime> generateDaysInRange(
    DateTime startDay,
    DateTime endDay,
  ) {
    final normalizedStart = startDay.getStartOfDay();
    final normalizedEnd = endDay.getStartOfDay();

    final result = <DateTime>[];
    var current = normalizedStart;

    while (current.isBeforeOrSame(normalizedEnd)) {
      result.add(current);
      current = DateTime(current.year, current.month, current.day + 1);
    }

    return result;
  }

  // Each week is represented by its Monday.
  static List<DateTime> generateWeeksInRange(
    DateTime startDay,
    DateTime endDay,
  ) {
    final normalizedStart = startDay.getStartOfWeek();
    final normalizedEnd = endDay.getStartOfWeek();

    final result = <DateTime>[];
    var current = normalizedStart;

    while (current.isBeforeOrSame(normalizedEnd)) {
      result.add(current);
      current = DateTime(current.year, current.month, current.day + 7);
    }

    return result;
  }

  // Each month is represented by its first day.
  static List<DateTime> generateMonthsInRange(
    DateTime startDay,
    DateTime endDay,
  ) {
    final normalizedStart = startDay.getStartOfMonth();
    final normalizedEnd = endDay.getStartOfMonth();

    final result = <DateTime>[];
    var current = normalizedStart;

    while (current.isBeforeOrSame(normalizedEnd)) {
      result.add(current);
      current = DateTime(
        current.month == 12 ? current.year + 1 : current.year,
        current.month == 12 ? 1 : current.month + 1,
      );
    }

    return result;
  }

  static List<DateTime> generateMonthsInYear(DateTime yearStart) {
    return List.generate(12, (i) => DateTime(yearStart.year, i + 1));
  }

  static List<DateTime> generateMondaysInMonth(DateTime monthStart) {
    final year = monthStart.year;
    final month = monthStart.month;

    var current = DateTime(year, month);
    while (current.weekday != DateTime.monday) {
      current = current.nextDay();
    }

    final weeks = <DateTime>[];
    while (current.month == month) {
      weeks.add(current);
      current = current.addCalendarDays(7);
    }
    return weeks;
  }

  // Each year is represented by its January 1st.
  static List<DateTime> generateYearsInRange(
    DateTime startDay,
    DateTime endDay,
  ) {
    final normalizedStart = startDay.getStartOfDay();
    final normalizedEnd = endDay.getStartOfDay();

    final result = <DateTime>[];
    var currentYear = normalizedStart.year;

    while (currentYear <= normalizedEnd.year) {
      result.add(DateTime(currentYear));
      currentYear++;
    }

    return result;
  }
}
