import 'dart:math';

// Single source of truth for weapon and HP scaling.
// Formula: baseline = base * 1.05^(level - 1). Both ItemBudgetCalculator
// and CombatSheetService reference these constants.
abstract class ExponentialScaling {
  static const int weaponBase = 35;

  static const int hpBase = 120;

  // 5% per level.
  static const double growthRate = 1.05;

  static int scaleAt(int base, int level) {
    final safeLevel = level.clamp(1, 99);
    return (base * pow(growthRate, safeLevel - 1)).round();
  }
}
