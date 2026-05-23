import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

class UnderdogChecker implements AchievementChecker {
  @override
  String get definitionId => DefaultDbData.achievementUnderdogId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.arenaFightCompleted;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! ArenaFightCompletedTrigger) {
      return false;
    }

    return trigger.isVictory &&
        trigger.opponentLevel - trigger.playerLevel >= 5;
  }
}
