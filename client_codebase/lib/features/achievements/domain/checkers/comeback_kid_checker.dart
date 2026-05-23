import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

class ComebackKidChecker implements AchievementChecker {
  @override
  String get definitionId => DefaultDbData.achievementComebackKidId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.soldierPhaseCompleted;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! SoldierPhaseCompletedTrigger) {
      return false;
    }
    if (!trigger.isVictory) {
      return false;
    }

    // full team of 3, one survivor, at or below 10% hp
    return trigger.initialSoldierCount == 3 &&
        trigger.survivingSoldierCount == 1 &&
        trigger.lowestSurvivorHpPercent <= 0.10;
  }
}
