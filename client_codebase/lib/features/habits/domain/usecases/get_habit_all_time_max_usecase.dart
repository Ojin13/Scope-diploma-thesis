import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/services/habit_unit_conversion_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/services/unit_converter_service.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// provides the Y-axis max shared across all pages of the performance graph
// so the line stays continuous at page seams
@injectable
class GetHabitAllTimeMaxUseCase
    implements SyncUseCase<double, GetHabitAllTimeMaxParams> {
  GetHabitAllTimeMaxUseCase();

  @override
  Result<double> call(GetHabitAllTimeMaxParams params) {
    try {
      final habit = params.habit;
      final currentInterval = habit.getCurrentInterval();
      if (currentInterval == null) {
        return const Success(1);
      }

      final goalUnitType = UnitService.getUnitTypeByUnitId(
        currentInterval.goalUnitId,
      );
      final goalUnitId = currentInterval.goalUnitId;

      final buckets = <String, List<HabitCompletionLog>>{};
      for (final log in habit.completionLogs) {
        if (log.isDeleted) continue;
        final key = _bucketKey(log.logTime.toLocal(), params.periodType);
        buckets.putIfAbsent(key, () => []).add(log);
      }

      if (buckets.isEmpty) {
        return const Success(1);
      }

      var maxTotal = 0.0;
      for (final logs in buckets.values) {
        final total = _totalForLogs(
          logs: logs,
          goalUnitType: goalUnitType,
          goalUnitId: goalUnitId,
        );
        if (total > maxTotal) {
          maxTotal = total;
        }
      }

      return Success(maxTotal > 0 ? maxTotal : 1);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to calculate habit all-time max';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  String _bucketKey(DateTime time, TimePeriodType periodType) {
    switch (periodType) {
      case TimePeriodType.year:
        return '${time.year}-${time.month}';
      case TimePeriodType.week:
      case TimePeriodType.month:
      case TimePeriodType.day:
        return '${time.year}-${time.month}-${time.day}';
    }
  }

  double _totalForLogs({
    required List<HabitCompletionLog> logs,
    required UnitType goalUnitType,
    required String goalUnitId,
  }) {
    return HabitUnitConversionService.calculateTotalWithUnitConversion(
      goalUnitType: goalUnitType,
      goalUnitId: goalUnitId,
      logs: logs,
    );
  }
}

class GetHabitAllTimeMaxParams {
  GetHabitAllTimeMaxParams({required this.habit, required this.periodType});
  final Habit habit;
  final TimePeriodType periodType;
}
