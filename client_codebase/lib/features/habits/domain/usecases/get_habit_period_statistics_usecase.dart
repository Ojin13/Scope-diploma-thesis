import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/services/habit_unit_conversion_service.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_period_statistics_dto.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/domain/services/unit_converter_service.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetHabitPeriodStatisticsUseCase
    implements
        SyncUseCase<HabitPeriodStatisticsDto, HabitPeriodStatisticsParams> {
  GetHabitPeriodStatisticsUseCase();

  @override
  Result<HabitPeriodStatisticsDto> call(HabitPeriodStatisticsParams params) {
    try {
      final habit = params.habit;
      final startDate = params.startDate.getStartOfDay();
      final endDate = params.endDate.getEndOfDay();

      // Get the current interval for the habit to determine the goal unit
      final currentInterval = habit.getCurrentInterval();
      if (currentInterval == null) {
        return const Failure('No active interval found for the habit.');
      }

      // Filter completion logs within the period
      final logsInPeriod = habit.completionLogs.where((log) {
        return log.logTime.isBetween(start: startDate, end: endDate);
      }).toList();

      // Calculate total completions with unit conversion
      final totalCompletions = _calculateTotalCompletions(
        interval: currentInterval,
        logs: logsInPeriod,
      );

      // Calculate number of days in the period
      final daysInPeriod = endDate.difference(startDate).inDays + 1;

      // Calculate average per day
      final averagePerDay = daysInPeriod > 0
          ? totalCompletions / daysInPeriod
          : 0.0;

      return Success(
        HabitPeriodStatisticsDto(
          totalCompletions: totalCompletions,
          averagePerDay: averagePerDay,
          daysInPeriod: daysInPeriod,
          startDate: startDate,
          endDate: endDate,
        ),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to calculate habit period statistics';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  double _calculateTotalCompletions({
    required HabitInterval interval,
    required List<HabitCompletionLog> logs,
  }) {
    final goalUnitType = UnitService.getUnitTypeByUnitId(interval.goalUnitId);

    // logs with units incompatible with the goal unit contribute 0.
    return HabitUnitConversionService.calculateTotalWithUnitConversion(
      goalUnitType: goalUnitType,
      goalUnitId: interval.goalUnitId,
      logs: logs,
    );
  }
}

class HabitPeriodStatisticsParams {
  HabitPeriodStatisticsParams({
    required this.habit,
    required this.startDate,
    required this.endDate,
  });
  final Habit habit;
  final DateTime startDate;
  final DateTime endDate;
}
