part of 'habit_timer_bloc.dart';

@freezed
sealed class HabitTimerBlocEvent with _$HabitTimerBlocEvent {
  const factory HabitTimerBlocEvent.watchStarted() = _WatchStartedEvent;

  const factory HabitTimerBlocEvent.stopwatchStarted({
    required String habitId,
  }) = _StopwatchStartedEvent;

  const factory HabitTimerBlocEvent.stopwatchPaused({required String habitId}) =
      _StopwatchPausedEvent;

  const factory HabitTimerBlocEvent.stopwatchResumed({
    required String habitId,
  }) = _StopwatchResumedEvent;

  const factory HabitTimerBlocEvent.countdownStarted({
    required String habitId,
    required Duration duration,
  }) = _CountdownStartedEvent;

  // Logs the active timer for this habit (using elapsed for stopwatch,
  // planned duration for countdown) and clears it. The use-case picks the
  // natural time unit (second / minute / hour) based on the elapsed value.
  const factory HabitTimerBlocEvent.timerLoggedAndCleared({
    required Habit habit,
  }) = _TimerLoggedAndClearedEvent;

  const factory HabitTimerBlocEvent.timerCancelled({
    required String habitId,
  }) = _TimerCancelledEvent;
}
