import 'dart:math';

import 'package:scope_core/services/experience_service.dart' as core_experience;

class ExperienceService {
  static const int baseExperiencePerCompletion = 45;
  static const int bonusExpPerConsecutiveDay = 15;

  // levels 1-20 scale as levelBaseXP * level, 21+ flat at 1000
  static const int levelBaseXP = core_experience.ExperienceService.levelBaseXP;

  static int calculateExperienceForHabitCompletion({
    required int consecutiveDaysWithLogs,
    required bool grantBonus,
    required bool alreadyGotExpToday,
  }) {
    var pureExp = 0;

    if (alreadyGotExpToday) {
      return pureExp;
    }

    if (grantBonus) {
      if (consecutiveDaysWithLogs <= 3) {
        pureExp =
            baseExperiencePerCompletion +
            (consecutiveDaysWithLogs * bonusExpPerConsecutiveDay);
      } else if (consecutiveDaysWithLogs <= 14) {
        pureExp = 90;
      } else {
        pureExp = 150;
      }
    } else {
      pureExp = baseExperiencePerCompletion;
    }

    // -5 to +5 percent variance
    final variancePercentage = Random().nextInt(11) - 5;
    final variance = (pureExp * variancePercentage) ~/ 100;

    return pureExp + variance;
  }

  /*
  static void printLevelThresholds() {
    const int maxLevel = 100;

    // Realistic daily XP based on actual calculateExperienceForHabitCompletion:
    // - Beginner: avg of days 0-3 with some misses ≈ 52 XP
    // - Building: mostly 90 XP with occasional lower ≈ 75 XP
    // - Veteran: consistent 14+ day streak = 150 XP
    const int beginnerDailyXP = 52;
    const int buildingDailyXP = 75;
    const int veteranDailyXP = 150;

    int cumulativeXP = 0;

    print('=== Habit Level XP Thresholds ===');
    print('Formula: $levelBaseXP * level (linear scaling)');
    print('');
    print('Daily XP scenarios based on streak:');
    print('  Beginner (inconsistent): ~$beginnerDailyXP XP/day');
    print('  Building (4-14 day streak): ~$buildingDailyXP XP/day');
    print('  Veteran (14+ day streak): $veteranDailyXP XP/day');
    print('');
    print('Lvl  | XP Needed | Cumulative |  Beginner  |  Building  |  Veteran');
    print(
      '-----|-----------|------------|------------|------------|----------',
    );

    for (int level = 1; level <= maxLevel; level++) {
      final int threshold = xpThresholdForLevel(level);
      cumulativeXP += threshold;

      final double daysB = cumulativeXP / beginnerDailyXP;
      final double daysBu = cumulativeXP / buildingDailyXP;
      final double daysV = cumulativeXP / veteranDailyXP;

      print(
        '${level.toString().padLeft(3)}  | '
        '${threshold.toString().padLeft(7)}   | '
        '${cumulativeXP.toString().padLeft(8)}   | '
        '${daysB.toStringAsFixed(0).padLeft(6)} days | '
        '${daysBu.toStringAsFixed(0).padLeft(6)} days | '
        '${daysV.toStringAsFixed(0).padLeft(5)} days',
      );
    }
  }
   */

  static int calculateLevelFromExperience(int totalExperience) {
    return core_experience.ExperienceService.calculateLevelFromExperience(
      totalExperience,
    );
  }

  static int calculateExpForLevel(int level) {
    return core_experience.ExperienceService.calculateExpForLevel(level);
  }

  static int xpThresholdForLevel(int level) {
    return core_experience.ExperienceService.xpThresholdForLevel(level);
  }
}
