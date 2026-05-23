class StartBattleDto {
  const StartBattleDto({
    required this.dungeonId,
    required this.squadIndex,
    required this.soldierIds,
  });

  final String dungeonId;

  final int squadIndex;

  final List<String> soldierIds;
}
