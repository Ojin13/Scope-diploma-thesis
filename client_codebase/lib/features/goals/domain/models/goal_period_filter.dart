import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

extension GoalsForPeriodX on List<Goal> {
  List<Goal> forPeriod(DateTime date, TimePeriodType periodType) {
    return where((goal) {
      return goal.timePeriod.timePeriodType == periodType &&
          goal.timePeriod.timeValue.isInSamePeriodAs(date, periodType);
    }).toList();
  }
}
