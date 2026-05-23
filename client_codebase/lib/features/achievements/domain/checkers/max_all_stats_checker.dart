import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

class MaxAllStatsChecker implements AchievementChecker {
  @override
  String get definitionId => DefaultDbData.achievementMaxAllStatsId;

  @override
  AchievementTriggerType get triggerType => AchievementTriggerType.statsChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! StatsChangedTrigger) {
      return false;
    }

    final stats = trigger.stats;
    return stats.strength >= 100 &&
        stats.intelligence >= 100 &&
        stats.social >= 100 &&
        stats.vitality >= 100 &&
        stats.clarity >= 100 &&
        stats.charisma >= 100 &&
        stats.willpower >= 100;
  }
}
