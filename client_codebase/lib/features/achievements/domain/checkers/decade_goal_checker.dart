import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/utils/mockable_date.dart';

class DecadeGoalChecker implements AchievementChecker {
  static const int _tenYearsInDays = 3650;

  @override
  String get definitionId => DefaultDbData.achievementDecadeGoalId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.goalDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! GoalDataChangedTrigger) {
      return false;
    }

    final now = MockableDate.localNow();

    return trigger.goals.any(
      (goal) =>
          !goal.isDeleted &&
          goal.premadeGoalId == null &&
          goal.deadline != null &&
          goal.deadline!.difference(now).inDays > _tenYearsInDays,
    );
  }
}
