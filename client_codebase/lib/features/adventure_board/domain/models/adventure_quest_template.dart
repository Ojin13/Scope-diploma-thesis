// tier and difficulty get rolled at generation time, not stored here
class AdventureQuestTemplate {
  const AdventureQuestTemplate({
    required this.templateId,
    required this.journeyImageIndex,
    required this.timerMinutesMin,
    required this.timerMinutesMax,
    required this.maxSoldiers,
    required this.hasSoldierPhase,
  });

  final String templateId;
  // index 0-9 mapping to a journey background image
  final int journeyImageIndex;
  final int timerMinutesMin;
  final int timerMinutesMax;
  final int maxSoldiers;
  // false for boss-fight-only, true for soldier phase plus boss
  final bool hasSoldierPhase;
}
