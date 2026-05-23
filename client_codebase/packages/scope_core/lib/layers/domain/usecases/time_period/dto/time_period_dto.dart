import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class TimePeriodDto {
  TimePeriodDto({required this.timePeriodValue, required this.timePeriodType});
  final DateTime timePeriodValue;
  final TimePeriodType timePeriodType;
}
