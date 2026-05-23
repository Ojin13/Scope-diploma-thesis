import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/decade_goal_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late DecadeGoalChecker checker;

  final testDate = DateTime(2026, 2, 17);

  setUp(() {
    MockableDate.setTestNow(testDate);
    checker = DecadeGoalChecker();
  });

  tearDown(MockableDate.resetTestNow);

  test('definitionId matches DefaultDbData constant', () {
    expect(checker.definitionId, DefaultDbData.achievementDecadeGoalId);
  });

  test('triggerType is goalDataChanged', () {
    expect(checker.triggerType, AchievementTriggerType.goalDataChanged);
  });

  group('evaluate', () {
    test('returns true for custom goal with deadline > 10 years away', () {
      final trigger = AchievementTrigger.goalDataChanged([
        GoalBuilder().withDeadline(DateTime(2037)).build(),
      ]);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false for custom goal with deadline < 10 years away', () {
      final trigger = AchievementTrigger.goalDataChanged([
        GoalBuilder().withDeadline(DateTime(2035)).build(),
      ]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false for premade goal with deadline > 10 years', () {
      final trigger = AchievementTrigger.goalDataChanged([
        GoalBuilder()
            .withPremadeGoalId('premade-1')
            .withDeadline(DateTime(2037))
            .build(),
      ]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false for goal without deadline', () {
      final trigger = AchievementTrigger.goalDataChanged([
        GoalBuilder().withoutDeadline().build(),
      ]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false for deleted goal', () {
      final trigger = AchievementTrigger.goalDataChanged([
        GoalBuilder().withDeadline(DateTime(2037)).deleted().build(),
      ]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false with empty goal list', () {
      const trigger = AchievementTrigger.goalDataChanged([]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns true when exactly 3651 days away', () {
      final trigger = AchievementTrigger.goalDataChanged([
        GoalBuilder()
            .withDeadline(testDate.add(const Duration(days: 3651)))
            .build(),
      ]);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false when exactly 3650 days away', () {
      final trigger = AchievementTrigger.goalDataChanged([
        GoalBuilder()
            .withDeadline(testDate.add(const Duration(days: 3650)))
            .build(),
      ]);

      expect(checker.evaluate(trigger), isFalse);
    });
  });
}
