import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/habit_streak_checker.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late HabitStreakChecker checker;

  final testDate = DateTime(2025, 7);
  final intervalStartDate = DateTime(2025, 6);

  setUp(() {
    MockableDate.setTestNow(testDate);
    checker = HabitStreakChecker(
      definitionId: DefaultDbData.achievementHabitStreak7Id,
      requiredStreak: 7,
    );
  });

  tearDown(MockableDate.resetTestNow);

  test('definitionId matches constructor parameter', () {
    expect(checker.definitionId, DefaultDbData.achievementHabitStreak7Id);
  });

  test('triggerType is habitDataChanged', () {
    expect(checker.triggerType, AchievementTriggerType.habitDataChanged);
  });

  List<HabitCompletionLog> buildConsecutiveLogs(int count, DateTime lastDay) {
    return List.generate(count, (i) {
      final day = lastDay.subtract(Duration(days: count - 1 - i));
      return HabitCompletionLogBuilder()
          .withId('log-$i')
          .withLogTime(day)
          .withLogValue(1)
          .build();
    });
  }

  group('evaluate', () {
    test('returns true when habit has streak >= required', () {
      final logs = buildConsecutiveLogs(7, testDate);
      final habit = HabitBuilder()
          .withStartDate(intervalStartDate)
          .withIntervals([
            HabitIntervalBuilder().withStartDate(intervalStartDate).build(),
          ])
          .withCompletionLogs(logs)
          .build();

      final trigger = AchievementTrigger.habitDataChanged([habit]);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns true when streak exceeds required', () {
      final logs = buildConsecutiveLogs(10, testDate);
      final habit = HabitBuilder()
          .withStartDate(intervalStartDate)
          .withIntervals([
            HabitIntervalBuilder().withStartDate(intervalStartDate).build(),
          ])
          .withCompletionLogs(logs)
          .build();

      final trigger = AchievementTrigger.habitDataChanged([habit]);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false when streak < required', () {
      final logs = buildConsecutiveLogs(6, testDate);
      final habit = HabitBuilder()
          .withStartDate(intervalStartDate)
          .withIntervals([
            HabitIntervalBuilder().withStartDate(intervalStartDate).build(),
          ])
          .withCompletionLogs(logs)
          .build();

      final trigger = AchievementTrigger.habitDataChanged([habit]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false for deleted habit with qualifying streak', () {
      final logs = buildConsecutiveLogs(7, testDate);
      final habit = HabitBuilder()
          .withStartDate(intervalStartDate)
          .withIntervals([
            HabitIntervalBuilder().withStartDate(intervalStartDate).build(),
          ])
          .withCompletionLogs(logs)
          .deleted()
          .build();

      final trigger = AchievementTrigger.habitDataChanged([habit]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false with empty habit list', () {
      const trigger = AchievementTrigger.habitDataChanged([]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns true when one of multiple habits qualifies', () {
      final qualifyingLogs = buildConsecutiveLogs(7, testDate);
      final qualifyingHabit = HabitBuilder()
          .withId('qualifying')
          .withStartDate(intervalStartDate)
          .withIntervals([
            HabitIntervalBuilder().withStartDate(intervalStartDate).build(),
          ])
          .withCompletionLogs(qualifyingLogs)
          .build();

      final nonQualifyingHabit = HabitBuilder()
          .withId('non-qualifying')
          .withStartDate(intervalStartDate)
          .withIntervals([
            HabitIntervalBuilder()
                .withId('interval-2')
                .withStartDate(intervalStartDate)
                .build(),
          ])
          .build();

      final trigger = AchievementTrigger.habitDataChanged([
        nonQualifyingHabit,
        qualifyingHabit,
      ]);

      expect(checker.evaluate(trigger), isTrue);
    });

    test('works with different thresholds', () {
      final checker14 = HabitStreakChecker(
        definitionId: DefaultDbData.achievementHabitStreak14Id,
        requiredStreak: 14,
      );

      final logs = buildConsecutiveLogs(14, testDate);
      final habit = HabitBuilder()
          .withStartDate(intervalStartDate)
          .withIntervals([
            HabitIntervalBuilder().withStartDate(intervalStartDate).build(),
          ])
          .withCompletionLogs(logs)
          .build();

      final trigger = AchievementTrigger.habitDataChanged([habit]);

      expect(checker14.evaluate(trigger), isTrue);
    });
  });
}
