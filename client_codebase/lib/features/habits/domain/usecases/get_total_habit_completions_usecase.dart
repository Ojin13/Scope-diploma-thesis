import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/services/habit_unit_conversion_service.dart';
import 'package:scope_core/layers/domain/services/unit_converter_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetTotalHabitCompletionsUseCase implements UseCase<double, String> {
  GetTotalHabitCompletionsUseCase(
    this.habitRepository,
    this.habitIntervalRepository,
    this.habitCompletionLogRepository,
  );
  final HabitRepository habitRepository;
  final HabitIntervalRepository habitIntervalRepository;
  final HabitCompletionLogRepository habitCompletionLogRepository;

  @override
  Future<Result<double>> call(String habitId) async {
    try {
      // 1. Get the habit by ID
      final habitResult = await habitRepository.getById(habitId);
      switch (habitResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          final habit = value;
          // 2. Get all intervals and filter by habitId
          final intervalsResult = await habitIntervalRepository.getSnapshot();
          switch (intervalsResult) {
            case Failure(:final message):
              return Failure(message);
            case Success(:final value):
              final allIntervals = value;
              final habitIntervals = allIntervals
                  .where((interval) => interval.habitId == habitId)
                  .toList();

              // 3. Get all completion logs and filter by habitId
              final logsResult = await habitCompletionLogRepository
                  .getSnapshot();
              switch (logsResult) {
                case Failure(:final message):
                  return Failure(message);
                case Success(:final value):
                  final allLogs = value;
                  final habitCompletionLogs = allLogs
                      .where((log) => log.habitId == habitId)
                      .toList();

                  // 4. Hydrate the habit
                  final hydratedHabit = habit.copyWith(
                    habitIntervals: habitIntervals,
                    completionLogs: habitCompletionLogs,
                  );

                  // 5. Get the latest interval (newest first from getSortedIntervals)
                  final sortedIntervals = hydratedHabit.getSortedIntervals();
                  if (sortedIntervals.isEmpty) {
                    LoggerService.logDebug(
                      'No intervals found for habit: $habitId',
                    );
                    return const Success(0);
                  }

                  final latestInterval = sortedIntervals.first;

                  // 6. Calculate total completions with unit conversion
                  final totalCompletions = _calculateTotalCompletions(
                    interval: latestInterval,
                    logs: habitCompletionLogs,
                  );

                  return Success(totalCompletions);
              }
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get total habit completions';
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
