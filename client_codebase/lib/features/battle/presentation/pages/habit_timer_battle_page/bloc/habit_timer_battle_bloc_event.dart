part of 'habit_timer_battle_bloc.dart';

@freezed
sealed class HabitTimerBattleBlocEvent with _$HabitTimerBattleBlocEvent {
  const factory HabitTimerBattleBlocEvent.started({required String habitId}) =
      _StartedEvent;

  const factory HabitTimerBattleBlocEvent.fightStarted() = _FightStartedEvent;

  const factory HabitTimerBattleBlocEvent.animationCompleted() =
      _AnimationCompletedEvent;
}
