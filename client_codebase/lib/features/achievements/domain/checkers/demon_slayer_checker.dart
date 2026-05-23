import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

class DemonSlayerChecker implements AchievementChecker {
  @override
  String get definitionId => DefaultDbData.achievementDemonSlayerId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.habitDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! HabitDataChangedTrigger) {
      return false;
    }

    return trigger.habits.any(
      (habit) =>
          habit.isBadHabit && !habit.isDeleted && habit.hpPercentage == 0,
    );
  }
}
