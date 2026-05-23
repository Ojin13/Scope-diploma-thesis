enum BattleResult { victory, defeat }

// Complete outcome data for a finished battle. Produced by the engine when the battle ends.
// Consumed by ApplyBattleRewardsUseCase for post-battle processing and by the UI for the
// results screen.
class BattleOutcome {
  const BattleOutcome({
    required this.result,
    required this.survivors,
  });

  final BattleResult result;

  final List<SurvivorInfo> survivors;
}

class SurvivorInfo {
  const SurvivorInfo({
    required this.unitId,
    required this.sourceEntityId,
    required this.remainingHpPercent,
  });

  final String unitId;

  final String? sourceEntityId;

  final double remainingHpPercent;
}
