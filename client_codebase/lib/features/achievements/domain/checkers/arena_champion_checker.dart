import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';

class ArenaChampionChecker implements AchievementChecker {
  ArenaChampionChecker({
    required this.definitionId,
    required this.requiredWins,
  });

  @override
  final String definitionId;

  final int requiredWins;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.arenaFightDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! ArenaFightDataChangedTrigger) {
      return false;
    }

    final victoryCount = trigger.arenaFights
        .where((f) => !f.isDeleted && f.isVictory)
        .length;

    return victoryCount >= requiredWins;
  }
}
