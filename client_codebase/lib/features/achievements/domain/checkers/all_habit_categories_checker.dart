import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';

class AllHabitCategoriesChecker implements AchievementChecker {
  static final Set<HabitCategoryType> _goodCategoryTypes = HabitCategoryType
      .values
      .where((c) => c.isGoodHabitCategory)
      .toSet();

  @override
  String get definitionId => DefaultDbData.achievementAllHabitCategoriesId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.habitDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! HabitDataChangedTrigger) {
      return false;
    }

    final coveredCategoryTypes = trigger.habits
        .where((habit) => !habit.isDeleted && !habit.isBadHabit)
        .map((habit) => habit.categoryType)
        .toSet();

    return _goodCategoryTypes.every(coveredCategoryTypes.contains);
  }
}
