part of 'battle_bloc.dart';

@freezed
sealed class BattleBlocEvent with _$BattleBlocEvent {
  const factory BattleBlocEvent.battleStarted({
    required StartBattleDto dto,
  }) = _BattleStartedEvent;

  const factory BattleBlocEvent.adventureBattleStarted({
    required StartAdventureBattleDto dto,
  }) = _AdventureBattleStartedEvent;

  const factory BattleBlocEvent.playerActionSelected({
    required BattleAction action,
  }) = _PlayerActionSelectedEvent;

  const factory BattleBlocEvent.animationCompleted() = _AnimationCompletedEvent;

  const factory BattleBlocEvent.bossPhaseStarted() = _BossPhaseStartedEvent;

  const factory BattleBlocEvent.swapModeToggled() = _SwapModeToggledEvent;

  const factory BattleBlocEvent.battleExited() = _BattleExitedEvent;

  const factory BattleBlocEvent.skillSelected({
    required String skillId,
  }) = _SkillSelectedEvent;

  const factory BattleBlocEvent.skillTargetSelected({
    required String targetId,
  }) = _SkillTargetSelectedEvent;

  const factory BattleBlocEvent.skillCancelled() = _SkillCancelledEvent;

  const factory BattleBlocEvent.skillConfirmed() = _SkillConfirmedEvent;

  const factory BattleBlocEvent.skipModeToggled() = _SkipModeToggledEvent;

  const factory BattleBlocEvent.skipTurnSelected() = _SkipTurnSelectedEvent;

  const factory BattleBlocEvent.unitTapped({
    required String unitId,
  }) = _UnitTappedEvent;

  const factory BattleBlocEvent.inspectedSkillSelected({
    required String skillId,
  }) = _InspectedSkillSelectedEvent;

  const factory BattleBlocEvent.battleForfeited() = _BattleForfeitedEvent;

  const factory BattleBlocEvent.startCtaDismissed() = _StartCtaDismissedEvent;

  const factory BattleBlocEvent.animationQueueStarted() =
      _AnimationQueueStartedEvent;

  const factory BattleBlocEvent.autoBattleToggled() = _AutoBattleToggledEvent;
}
