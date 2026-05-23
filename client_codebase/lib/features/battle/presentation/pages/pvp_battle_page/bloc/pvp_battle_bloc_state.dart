part of 'pvp_battle_bloc.dart';

enum PvpBattleBlocPhase {
  loading,
  error,
  ready,
  animating,
  result,
  victoryRewards,
}

@freezed
sealed class PvpBattleBlocState with _$PvpBattleBlocState {
  const factory PvpBattleBlocState({
    @Default(PvpBattleBlocPhase.loading) PvpBattleBlocPhase phase,
    BattleUnit? playerUnit,
    BattleUnit? opponentUnit,
    @Default([]) List<BattleEvent> animationQueue,
    BattleOutcome? outcome,
    String? errorMessage,
    @Default(false) bool isArenaFight,
    @Default(false) bool encounterIntroComplete,

    // Gold earned from arena victory (null if no reward or defeat).
    int? arenaRewardGold,

    @Default(0) int arenaLevelDifference,
  }) = _PvpBattleBlocState;
}
