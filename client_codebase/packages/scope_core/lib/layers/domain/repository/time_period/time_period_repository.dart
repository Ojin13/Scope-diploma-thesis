import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';

abstract class TimePeriodRepository extends BaseRepository<TimePeriod> {
  Future<Result<TimePeriod>> handleTimePeriodInitialization({
    required TimePeriodType timePeriodType,
    required DateTime timePeriodValue,
  });
}
