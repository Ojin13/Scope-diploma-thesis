import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';

class AllDemonCategoriesChecker implements AchievementChecker {
  // seven deadly sins, otherDemon is not counted
  static final Set<HabitCategoryType> _demonCategoryTypes = {
    HabitCategoryType.wrath,
    HabitCategoryType.pride,
    HabitCategoryType.sloth,
    HabitCategoryType.lust,
    HabitCategoryType.gluttony,
    HabitCategoryType.envy,
    HabitCategoryType.greed,
  };

  @override
  String get definitionId => DefaultDbData.achievementAllDemonCategoriesId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.habitDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! HabitDataChangedTrigger) {
      return false;
    }

    final coveredDemonCategories = trigger.habits
        .where((habit) => !habit.isDeleted && habit.isBadHabit)
        .map((habit) => habit.categoryType)
        .toSet();

    return _demonCategoryTypes.every(coveredDemonCategories.contains);
  }
}
