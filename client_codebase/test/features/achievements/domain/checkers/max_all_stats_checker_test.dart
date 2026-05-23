import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/max_all_stats_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

void main() {
  late MaxAllStatsChecker checker;

  setUp(() {
    checker = MaxAllStatsChecker();
  });

  test('definitionId matches DefaultDbData constant', () {
    expect(checker.definitionId, DefaultDbData.achievementMaxAllStatsId);
  });

  test('triggerType is statsChanged', () {
    expect(checker.triggerType, AchievementTriggerType.statsChanged);
  });

  group('evaluate', () {
    test('returns true when all stats are exactly 100', () {
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 100,
          intelligence: 100,
          social: 100,
          vitality: 100,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns true when all stats exceed 100', () {
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 150,
          intelligence: 200,
          social: 100,
          vitality: 120,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false when any stat is below 100', () {
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 100,
          intelligence: 99,
          social: 100,
          vitality: 100,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false when all stats are below 100', () {
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 50,
          intelligence: 75,
          social: 30,
          vitality: 90,
          clarity: 60,
          charisma: 45,
          willpower: 55,
        ),
      );

      expect(checker.evaluate(trigger), isFalse);
    });
  });
}
