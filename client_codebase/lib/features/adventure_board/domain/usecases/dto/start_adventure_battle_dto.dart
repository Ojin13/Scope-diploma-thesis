class StartAdventureBattleDto {
  const StartAdventureBattleDto({
    required this.questId,
    this.soldierIds = const [],
  });

  final String questId;
  // empty for boss-fight-only quests
  final List<String> soldierIds;
}
