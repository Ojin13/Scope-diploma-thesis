import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

String generateSubGoalName(TimePeriodType periodType, DateTime periodStart) {
  switch (periodType) {
    case TimePeriodType.week:
      return 'Week of ${periodStart.getMonthAbbreviation()} ${periodStart.day}';
    case TimePeriodType.month:
      return '${periodStart.getMonthName()} ${periodStart.year}';
    case TimePeriodType.year:
      return '${periodStart.year}';
    case TimePeriodType.day:
      return '${periodStart.getMonthAbbreviation()} ${periodStart.day}';
  }
}
