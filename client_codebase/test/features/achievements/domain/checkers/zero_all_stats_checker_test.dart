import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/zero_all_stats_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

void main() {
  late ZeroAllStatsChecker checker;

  setUp(() {
    checker = ZeroAllStatsChecker();
  });

  test('definitionId matches DefaultDbData constant', () {
    expect(checker.definitionId, DefaultDbData.achievementZeroAllStatsId);
  });

  test('triggerType is statsChanged', () {
    expect(checker.triggerType, AchievementTriggerType.statsChanged);
  });

  group('evaluate', () {
    test('returns true when all stats are exactly 0', () {
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 0,
          intelligence: 0,
          social: 0,
          vitality: 0,
          clarity: 0,
          charisma: 0,
          willpower: 0,
        ),
      );

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns true when all stats are below 0', () {
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: -5,
          intelligence: -10,
          social: 0,
          vitality: -1,
          clarity: -100,
          charisma: 0,
          willpower: -50,
        ),
      );

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false when any stat is above 0', () {
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 0,
          intelligence: 0,
          social: 1,
          vitality: 0,
          clarity: 0,
          charisma: 0,
          willpower: 0,
        ),
      );

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false when all stats are above 0', () {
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
