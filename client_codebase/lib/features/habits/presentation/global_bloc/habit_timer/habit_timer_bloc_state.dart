part of 'habit_timer_bloc.dart';

@freezed
abstract class HabitTimerBlocState with _$HabitTimerBlocState {
  const factory HabitTimerBlocState({
    @Default(<String, HabitTimer>{}) Map<String, HabitTimer> activeTimers,
  }) = _HabitTimerBlocState;

  const HabitTimerBlocState._();

  HabitTimer? timerFor(String habitId) => activeTimers[habitId];
}
