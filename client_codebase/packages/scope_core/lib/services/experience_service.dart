import 'dart:math';

// Level progression formulas.
// Levels 1-20 use quadratic scaling (levelBaseXP * level per level).
// Levels 21+ flatten at levelBaseXP * capLevel = 1000 XP per level.
// Early game feels progressively harder, level 100 is still reachable.
class ExperienceService {
  ExperienceService._();

  static const int levelBaseXP = 50;

  // Levels 1-20: cost = levelBaseXP * level.
  // Levels 21+: flat 1000 XP per level.
  static const int capLevel = 20;

  static int calculateLevelFromExperience(int totalExperience) {
    if (totalExperience <= 0) {
      return 1;
    }

    final capBoundaryXp = _cumulativeQuadratic(capLevel);

    if (totalExperience < capBoundaryXp) {
      final discriminant = 1 + (8 * totalExperience / levelBaseXP);
      final level = ((1 + sqrt(discriminant)) / 2).floor();
      return max(1, level);
    }

    final xpBeyondCap = totalExperience - capBoundaryXp;
    const flatCost = levelBaseXP * capLevel;
    final levelsAboveCap = xpBeyondCap ~/ flatCost;
    return capLevel + 1 + levelsAboveCap;
  }

  // Cumulative XP required to reach the given level.
  static int calculateExpForLevel(int level) {
    if (level <= 1) {
      return 0;
    }

    if (level <= capLevel + 1) {
      return _cumulativeQuadratic(level - 1);
    }

    final quadraticPart = _cumulativeQuadratic(capLevel);
    final flatLevels = level - (capLevel + 1);
    const flatCost = levelBaseXP * capLevel;
    return quadraticPart + flatLevels * flatCost;
  }

  // XP needed to go from level to level + 1.
  static int xpThresholdForLevel(int level) {
    if (level <= capLevel) {
      return levelBaseXP * level;
    }
    return levelBaseXP * capLevel;
  }

  // Sum of levelBaseXP * i for i in 1..n.
  static int _cumulativeQuadratic(int n) {
    return levelBaseXP * n * (n + 1) ~/ 2;
  }

  // Max habit slots for the given avatar level. null means unlimited (12+).
  static int? getHabitSlotLimit(int level) {
    if (level >= 12) return null;
    if (level >= 10) return 14;
    if (level >= 7) return 12;
    if (level >= 5) return 10;
    if (level >= 3) return 9;
    return 8;
  }

  // Returns currentLevel if already at unlimited (12+).
  static int getNextSlotUnlockLevel(int currentLevel) {
    if (currentLevel >= 12) return currentLevel;
    if (currentLevel >= 10) return 12;
    if (currentLevel >= 7) return 10;
    if (currentLevel >= 5) return 7;
    if (currentLevel >= 3) return 5;
    return 3;
  }
}
