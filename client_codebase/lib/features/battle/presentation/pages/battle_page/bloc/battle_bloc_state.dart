part of 'battle_bloc.dart';

enum BattleBlocPhase {
  loading,
  error,
  animating,
  awaitingInput,
  bossPhase,
  result,
}

@freezed
sealed class BattleBlocState with _$BattleBlocState {
  const factory BattleBlocState({
    required BattleBlocPhase phase,
    @Default([]) List<BattleUnit> playerUnits,
    @Default([]) List<BattleUnit> enemyUnits,
    @Default([]) List<TimelineEntry> timelinePreview,
    BattleUnit? activeUnit,
    @Default([]) List<BattleEvent> animationQueue,
    @Default([]) List<BattleUnit> validTargets,
    @Default([]) List<BattleUnit> validSwapTargets,
    @Default(false) bool isSwapMode,
    BattleOutcome? outcome,
    String? errorMessage,
    BattleUnit? bossUnit,
    BattleUnit? avatarUnit,
    @Default(null) String? selectedSkillId,
    @Default([]) List<SkillDefinition> availableSkills,
    @Default(false) bool skillPendingConfirmation,
    @Default(false) bool isSkipSelected,
    String? questImagePath,
    @Default(null) String? inspectedUnitId,
    @Default([]) List<SkillDefinition> inspectedUnitSkills,
    @Default(null) String? inspectedSelectedSkillId,
    @Default(true) bool showStartCta,
    @Default(false) bool animationQueueStarted,
    @Default([]) List<BattleEvent> allBattleEvents,
    @Default(0) int initialPlayerUnitCount,
    BattleRewards? rewards,
    @Default(false) bool isAutoBattleEnabled,
  }) = _BattleBlocState;

  const BattleBlocState._();

  factory BattleBlocState.initial() => const BattleBlocState(
    phase: BattleBlocPhase.loading,
  );

  Set<String> get validTargetIds {
    if (phase != BattleBlocPhase.awaitingInput) {
      return const {};
    }
    if (isSwapMode) {
      return validSwapTargets.map((u) => u.id).toSet();
    }
    return validTargets.map((u) => u.id).toSet();
  }
}
