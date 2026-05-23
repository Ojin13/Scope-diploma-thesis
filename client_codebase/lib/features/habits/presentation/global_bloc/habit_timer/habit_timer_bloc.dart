import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_timer.dart';
import 'package:scope/features/habits/domain/usecases/timer/log_habit_timer_completion_usecase.dart';
import 'package:scope/features/habits/presentation/services/habit_timer_service.dart';
import 'package:scope_core/utils/result.dart';

part 'habit_timer_bloc.freezed.dart';
part 'habit_timer_bloc_event.dart';
part 'habit_timer_bloc_state.dart';

@singleton
class HabitTimerBloc extends Bloc<HabitTimerBlocEvent, HabitTimerBlocState> {
  HabitTimerBloc({
    required HabitTimerService service,
    required LogHabitTimerCompletionUseCase logHabitTimerCompletionUseCase,
    required SnackBarService snackBarService,
  }) : _service = service,
       _logHabitTimerCompletionUseCase = logHabitTimerCompletionUseCase,
       _snackBarService = snackBarService,
       super(const HabitTimerBlocState()) {
    on<HabitTimerBlocEvent>(_onEvent);
    add(const HabitTimerBlocEvent.watchStarted());
  }

  final HabitTimerService _service;
  final LogHabitTimerCompletionUseCase _logHabitTimerCompletionUseCase;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    HabitTimerBlocEvent event,
    Emitter<HabitTimerBlocState> emit,
  ) async {
    await event.map(
      watchStarted: (e) => _onWatchStarted(e, emit),
      stopwatchStarted: (e) => _onStopwatchStarted(e, emit),
      stopwatchPaused: (e) async => _service.pauseStopwatch(e.habitId),
      stopwatchResumed: (e) async => _service.resumeStopwatch(e.habitId),
      countdownStarted: (e) => _onCountdownStarted(e, emit),
      timerLoggedAndCleared: (e) => _onTimerLoggedAndCleared(e, emit),
      timerCancelled: (e) => _onTimerCancelled(e, emit),
    );
  }

  Future<void> _onWatchStarted(
    _WatchStartedEvent event,
    Emitter<HabitTimerBlocState> emit,
  ) async {
    await emit.forEach(
      _service.stream,
      onData: (timers) => state.copyWith(activeTimers: timers),
    );
  }

  Future<void> _onStopwatchStarted(
    _StopwatchStartedEvent event,
    Emitter<HabitTimerBlocState> emit,
  ) async {
    await _service.startStopwatch(event.habitId);
  }

  Future<void> _onCountdownStarted(
    _CountdownStartedEvent event,
    Emitter<HabitTimerBlocState> emit,
  ) async {
    await _service.startCountdown(event.habitId, event.duration);
  }

  Future<void> _onTimerLoggedAndCleared(
    _TimerLoggedAndClearedEvent event,
    Emitter<HabitTimerBlocState> emit,
  ) async {
    final result = await _logHabitTimerCompletionUseCase(
      LogHabitTimerCompletionParams(habit: event.habit),
    );
    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit completion logged successfully!',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Could not log timer completion',
          type: SnackBarType.error,
        );
    }
  }

  Future<void> _onTimerCancelled(
    _TimerCancelledEvent event,
    Emitter<HabitTimerBlocState> emit,
  ) async {
    await _service.clear(event.habitId);
  }
}
