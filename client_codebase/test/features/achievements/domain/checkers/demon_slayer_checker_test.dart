import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/demon_slayer_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late DemonSlayerChecker checker;

  setUp(() {
    checker = DemonSlayerChecker();
  });

  test('definitionId matches DefaultDbData constant', () {
    expect(checker.definitionId, DefaultDbData.achievementDemonSlayerId);
  });

  test('triggerType is habitDataChanged', () {
    expect(checker.triggerType, AchievementTriggerType.habitDataChanged);
  });

  group('evaluate', () {
    test('returns true when a bad habit has HP at 0', () {
      final trigger = AchievementTrigger.habitDataChanged([
        HabitBuilder().asBadHabit().withHpPercentage(0).build(),
      ]);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false when a bad habit has HP above 0', () {
      final trigger = AchievementTrigger.habitDataChanged([
        HabitBuilder().asBadHabit().withHpPercentage(1).build(),
      ]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false when a good habit has HP at 0', () {
      final trigger = AchievementTrigger.habitDataChanged([
        HabitBuilder().withHpPercentage(0).build(),
      ]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false when a deleted bad habit has HP at 0', () {
      final trigger = AchievementTrigger.habitDataChanged([
        HabitBuilder().asBadHabit().withHpPercentage(0).deleted().build(),
      ]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns true when one of multiple habits qualifies', () {
      final trigger = AchievementTrigger.habitDataChanged([
        HabitBuilder().withId('good').withHpPercentage(50).build(),
        HabitBuilder().withId('bad').asBadHabit().withHpPercentage(0).build(),
      ]);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false with empty habit list', () {
      const trigger = AchievementTrigger.habitDataChanged([]);

      expect(checker.evaluate(trigger), isFalse);
    });
  });
}
