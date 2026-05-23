import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/all_demon_categories_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late AllDemonCategoriesChecker checker;

  final requiredDemonCategories = [
    HabitCategoryType.wrath,
    HabitCategoryType.pride,
    HabitCategoryType.sloth,
    HabitCategoryType.lust,
    HabitCategoryType.gluttony,
    HabitCategoryType.envy,
    HabitCategoryType.greed,
  ];

  setUp(() {
    checker = AllDemonCategoriesChecker();
  });

  test('definitionId matches DefaultDbData constant', () {
    expect(
      checker.definitionId,
      DefaultDbData.achievementAllDemonCategoriesId,
    );
  });

  test('triggerType is habitDataChanged', () {
    expect(checker.triggerType, AchievementTriggerType.habitDataChanged);
  });

  group('evaluate', () {
    test('returns true when all demon categories are represented', () {
      final habits = requiredDemonCategories
          .map(
            (categoryType) => HabitBuilder()
                .withId('habit-${categoryType.name}')
                .withCategoryType(categoryType)
                .asBadHabit()
                .build(),
          )
          .toList();

      final trigger = AchievementTrigger.habitDataChanged(habits);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false when one demon category is missing', () {
      final habits = requiredDemonCategories
          .take(requiredDemonCategories.length - 1)
          .map(
            (categoryType) => HabitBuilder()
                .withId('habit-${categoryType.name}')
                .withCategoryType(categoryType)
                .asBadHabit()
                .build(),
          )
          .toList();

      final trigger = AchievementTrigger.habitDataChanged(habits);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('does not count deleted habits', () {
      final habits = requiredDemonCategories
          .map(
            (categoryType) => HabitBuilder()
                .withId('habit-${categoryType.name}')
                .withCategoryType(categoryType)
                .asBadHabit()
                .build(),
          )
          .toList();

      habits[habits.length - 1] = HabitBuilder()
          .withId('habit-deleted')
          .withCategoryType(requiredDemonCategories.last)
          .asBadHabit()
          .deleted()
          .build();

      final trigger = AchievementTrigger.habitDataChanged(habits);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('does not count good habits toward demon categories', () {
      final habits = requiredDemonCategories
          .map(
            (categoryType) => HabitBuilder()
                .withId('habit-${categoryType.name}')
                .withCategoryType(categoryType)
                .build(),
          )
          .toList();

      final trigger = AchievementTrigger.habitDataChanged(habits);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns true without otherDemon category', () {
      final habits = requiredDemonCategories
          .map(
            (categoryType) => HabitBuilder()
                .withId('habit-${categoryType.name}')
                .withCategoryType(categoryType)
                .asBadHabit()
                .build(),
          )
          .toList();

      final trigger = AchievementTrigger.habitDataChanged(habits);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false with only otherDemon category', () {
      final habits = [
        HabitBuilder()
            .withId('habit-other-demon')
            .withCategoryType(HabitCategoryType.otherDemon)
            .asBadHabit()
            .build(),
      ];

      final trigger = AchievementTrigger.habitDataChanged(habits);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false with empty habit list', () {
      const trigger = AchievementTrigger.habitDataChanged([]);

      expect(checker.evaluate(trigger), isFalse);
    });
  });
}
