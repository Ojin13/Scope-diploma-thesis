part of 'pvp_battle_bloc.dart';

@freezed
sealed class PvpBattleBlocEvent with _$PvpBattleBlocEvent {
  const factory PvpBattleBlocEvent.started({
    required UserEquipmentProfile opponent,
    @Default(false) bool isArenaFight,
  }) = _StartedEvent;

  const factory PvpBattleBlocEvent.fightStarted() = _FightStartedEvent;

  const factory PvpBattleBlocEvent.animationCompleted() =
      _AnimationCompletedEvent;

  const factory PvpBattleBlocEvent.encounterIntroDismissed() =
      _EncounterIntroDismissedEvent;

  const factory PvpBattleBlocEvent.continuePressed() = _ContinuePressedEvent;

  const factory PvpBattleBlocEvent.battleExited() = _BattleExitedEvent;
}
