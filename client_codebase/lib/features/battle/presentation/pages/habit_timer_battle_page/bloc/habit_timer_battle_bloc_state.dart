part of 'habit_timer_battle_bloc.dart';

enum HabitTimerBattleBlocPhase { loading, error, ready, animating, result }

@freezed
sealed class HabitTimerBattleBlocState with _$HabitTimerBattleBlocState {
  const factory HabitTimerBattleBlocState({
    @Default(HabitTimerBattleBlocPhase.loading) HabitTimerBattleBlocPhase phase,
    BattleUnit? playerUnit,
    BattleUnit? enemyUnit,
    @Default([]) List<BattleEvent> animationQueue,
    BattleOutcome? outcome,
    String? errorMessage,
    @Default(0) int bonusXp,
  }) = _HabitTimerBattleBlocState;
}
