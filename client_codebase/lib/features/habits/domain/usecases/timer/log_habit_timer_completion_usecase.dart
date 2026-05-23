import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_timer.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/usecases/complete_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_completion_log_dto.dart';
import 'package:scope/features/habits/presentation/services/habit_timer_service.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

class LogHabitTimerCompletionParams {
  LogHabitTimerCompletionParams({required this.habit});

  final Habit habit;
}

@injectable
class LogHabitTimerCompletionUseCase
    implements UseCase<void, LogHabitTimerCompletionParams> {
  LogHabitTimerCompletionUseCase(
    this._habitTimerService,
    this._completeHabitUseCase,
    this._habitUnitRepository,
  );

  final HabitTimerService _habitTimerService;
  final CompleteHabitUseCase _completeHabitUseCase;
  final HabitUnitRepository _habitUnitRepository;

  @override
  Future<Result<void>> call(LogHabitTimerCompletionParams params) async {
    final timer = _habitTimerService.timerFor(params.habit.id);
    if (timer == null) {
      const msg = 'Cannot log: no active timer for this habit';
      LoggerService.logDebug(msg);
      return const Failure(msg);
    }

    final seconds = switch (timer) {
      StopwatchHabitTimer() => timer.elapsed.inSeconds,
      CountdownHabitTimer(:final duration) => duration.inSeconds,
    };

    if (seconds <= 0) {
      await _habitTimerService.clear(params.habit.id);
      const msg = 'Timer elapsed was zero, nothing to log';
      LoggerService.logDebug(msg);
      return const Failure(msg);
    }

    final unitResult = await _habitUnitRepository.getById(
      DefaultDbData.unitSecondId,
    );
    final HabitUnit logUnit;
    switch (unitResult) {
      case Success(:final value):
        logUnit = value;
      case Failure(:final message):
        LoggerService.logError('Failed to load seconds unit: $message');
        // Fall back to the habit's own unit so the log still goes through.
        logUnit = params.habit.habitUnit;
    }

    final result = await _completeHabitUseCase(
      HabitCompletionLogDto(
        habit: params.habit,
        habitUnit: logUnit,
        quantity: seconds.toDouble(),
        logTime: MockableDate.localNow(),
      ),
    );

    await _habitTimerService.clear(params.habit.id);
    return result;
  }
}
