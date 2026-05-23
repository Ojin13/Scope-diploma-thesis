import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

class ZeroAllStatsChecker implements AchievementChecker {
  @override
  String get definitionId => DefaultDbData.achievementZeroAllStatsId;

  @override
  AchievementTriggerType get triggerType => AchievementTriggerType.statsChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! StatsChangedTrigger) {
      return false;
    }

    final stats = trigger.stats;
    return stats.strength <= 0 &&
        stats.intelligence <= 0 &&
        stats.social <= 0 &&
        stats.vitality <= 0 &&
        stats.clarity <= 0 &&
        stats.charisma <= 0 &&
        stats.willpower <= 0;
  }
}
