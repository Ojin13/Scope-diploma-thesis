import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/all_habit_categories_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late AllHabitCategoriesChecker checker;

  final goodCategoryTypes = HabitCategoryType.values
      .where((c) => c.isGoodHabitCategory)
      .toList();

  setUp(() {
    checker = AllHabitCategoriesChecker();
  });

  test('definitionId matches DefaultDbData constant', () {
    expect(
      checker.definitionId,
      DefaultDbData.achievementAllHabitCategoriesId,
    );
  });

  test('triggerType is habitDataChanged', () {
    expect(checker.triggerType, AchievementTriggerType.habitDataChanged);
  });

  group('evaluate', () {
    test('returns true when all good categories are represented', () {
      final habits = goodCategoryTypes
          .map(
            (categoryType) => HabitBuilder()
                .withId('habit-${categoryType.name}')
                .withCategoryType(categoryType)
                .build(),
          )
          .toList();

      final trigger = AchievementTrigger.habitDataChanged(habits);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false when one good category is missing', () {
      final habits = goodCategoryTypes
          .take(goodCategoryTypes.length - 1)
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

    test('does not count deleted habits', () {
      final habits = goodCategoryTypes
          .map(
            (categoryType) => HabitBuilder()
                .withId('habit-${categoryType.name}')
                .withCategoryType(categoryType)
                .build(),
          )
          .toList();

      habits[habits.length - 1] = HabitBuilder()
          .withId('habit-deleted')
          .withCategoryType(goodCategoryTypes.last)
          .deleted()
          .build();

      final trigger = AchievementTrigger.habitDataChanged(habits);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('does not count bad habits toward good categories', () {
      final habits = goodCategoryTypes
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

    test('returns true with multiple habits per category', () {
      final habits = <dynamic>[];
      for (final categoryType in goodCategoryTypes) {
        habits
          ..add(
            HabitBuilder()
                .withId('habit1-${categoryType.name}')
                .withCategoryType(categoryType)
                .build(),
          )
          ..add(
            HabitBuilder()
                .withId('habit2-${categoryType.name}')
                .withCategoryType(categoryType)
                .build(),
          );
      }

      final trigger = AchievementTrigger.habitDataChanged(
        habits.cast(),
      );

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false with empty habit list', () {
      const trigger = AchievementTrigger.habitDataChanged([]);

      expect(checker.evaluate(trigger), isFalse);
    });
  });
}
