import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

class RetrospectionAvailabilityService {
  const RetrospectionAvailabilityService._();

  static bool isAvailable({
    required TimePeriodType type,
    required DateTime periodStart,
  }) {
    final now = MockableDate.localNow();
    final availableFrom = getAvailableFromDate(
      type: type,
      periodStart: periodStart,
    );
    return !now.isBefore(availableFrom);
  }

  static DateTime getAvailableFromDate({
    required TimePeriodType type,
    required DateTime periodStart,
  }) {
    switch (type) {
      case TimePeriodType.day:
        return periodStart.getStartOfDay();
      case TimePeriodType.week:
        // saturday of that week
        final startOfWeek = periodStart.getStartOfWeek();
        return startOfWeek.add(const Duration(days: 5));
      case TimePeriodType.month:
        // monday of the last week of the month
        final endOfMonth = periodStart.getEndOfMonth();
        final lastMonday = endOfMonth.subtract(
          Duration(days: endOfMonth.weekday - 1),
        );
        return DateTime(lastMonday.year, lastMonday.month, lastMonday.day);
      case TimePeriodType.year:
        // december 1st
        return DateTime(periodStart.year, 12);
    }
  }

  static String getRetrospectionDisplayName(TimePeriodType type) {
    switch (type) {
      case TimePeriodType.day:
        return 'Daily Reflection';
      case TimePeriodType.week:
        return 'Week Review';
      case TimePeriodType.month:
        return 'Monthly Lookback';
      case TimePeriodType.year:
        return 'Year Retrospection';
    }
  }
}
