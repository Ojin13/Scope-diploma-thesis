import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class CreatePeriodSubGoalDto {
  CreatePeriodSubGoalDto({
    required this.parentGoalId,
    required this.periodType,
    required this.periodStart,
  });

  final String parentGoalId;
  final TimePeriodType periodType;
  final DateTime periodStart;
}
