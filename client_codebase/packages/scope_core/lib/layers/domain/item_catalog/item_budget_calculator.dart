import 'dart:math';

import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/domain/item_catalog/exponential_scaling.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';

// Computes stat values for item templates. Holds all balance constants
// and delegates exponential scaling to ExponentialScaling.
abstract class ItemBudgetCalculator {
  static const int weaponBase = ExponentialScaling.weaponBase;

  static const int hpBase = ExponentialScaling.hpBase;

  static const double growthRate = ExponentialScaling.growthRate;

  static int baselineAt(double base, int level) {
    final safeLevel = level.clamp(1, 99);
    return (base * pow(growthRate, safeLevel - 1)).round();
  }

  // Identity stat targets at level 1 and level 99. Per-level value is
  // linearly interpolated between these.
  static const int speedBase = 4;
  static const int speedMax = 70;

  static const int luckBase = 6;
  static const int luckMax = 82;

  static const int armorTargetBase = 3;
  static const int armorTargetMax = 50;

  static const int magicDefTargetBase = 2;
  static const int magicDefTargetMax = 35;

  static int speedTargetAtLevel(int level) {
    final safeLevel = level.clamp(1, 99);
    return speedBase + ((speedMax - speedBase) * (safeLevel - 1) / 98).floor();
  }

  static int luckTargetAtLevel(int level) {
    final safeLevel = level.clamp(1, 99);
    return luckBase + ((luckMax - luckBase) * (safeLevel - 1) / 98).floor();
  }

  static int armorTargetAtLevel(int level) {
    final safeLevel = level.clamp(1, 99);
    return armorTargetBase +
        ((armorTargetMax - armorTargetBase) * (safeLevel - 1) / 98).floor();
  }

  static int magicDefTargetAtLevel(int level) {
    final safeLevel = level.clamp(1, 99);
    return magicDefTargetBase +
        ((magicDefTargetMax - magicDefTargetBase) * (safeLevel - 1) / 98)
            .floor();
  }

  // Total equipment budget units at a given level, before slot share and
  // rarity. Class base stats are a small additive bonus on top, added by
  // EquipmentStatsAggregator, not subtracted from the budget.
  static double totalBudgetAtLevel(int level) {
    final safeLevel = level.clamp(1, 99);
    final weaponBaseline = baselineAt(weaponBase.toDouble(), safeLevel);
    final hpBaseline = baselineAt(hpBase.toDouble(), safeLevel);
    final offensiveBu = 2.0 * weaponBaseline; // AP + MP
    final hpBu = hpBaseline * 0.5; // HP at 0.5 BU/pt
    final armorBu = armorTargetAtLevel(safeLevel) * statBuCost['armorPoints']!;
    final mdrBu =
        magicDefTargetAtLevel(safeLevel) * statBuCost['magicDefensePoints']!;
    final speedBu =
        speedTargetAtLevel(safeLevel) * statBuCost['speedPoints']!; // × 12
    final luckBu =
        luckTargetAtLevel(safeLevel) * statBuCost['luckPoints']!; // × 3

    return offensiveBu + hpBu + armorBu + mdrBu + speedBu + luckBu;
  }

  // Each equipment slot's share of the total equipment budget.
  static const Map<ItemType, double> slotShares = {
    ItemType.weapon: 0.25,
    ItemType.armor: 0.20,
    ItemType.helmet: 0.12,
    ItemType.gloves: 0.10,
    ItemType.shoes: 0.10,
    ItemType.belt: 0.08,
    ItemType.ring: 0.08,
    ItemType.necklace: 0.07,
  };

  // Budget units per 1 point of each stat. Higher means more expensive
  // (fewer points granted per budget).
  static const Map<String, double> statBuCost = {
    'attackPower': 1,
    'magicPower': 1,
    'armorPoints': 12,
    'magicDefensePoints': 12,
    'maxHp': 0.5,
    'speedPoints': 12,
    'luckPoints': 3,
  };

  // Budget multiplier per rarity tier. Higher rarity gets more total stat
  // budget. Applied after slot share.
  static const Map<ItemRarity, double> rarityMultipliers = {
    ItemRarity.common: 1.0,
    ItemRarity.rare: 1.25,
    ItemRarity.epic: 1.5,
    ItemRarity.legendary: 2.0,
  };

  // Fraction of total slot budget reserved for bonus stats. When an item
  // has bonus stats, base stats get (1 - bonusBudgetFraction) and bonus
  // stats get this fraction. No bonus stats means base gets the full budget.
  static const double bonusBudgetFraction = 0.25;

  // Count is rolled as 0..maxBonusStatCount[rarity] inclusive.
  static const Map<ItemRarity, int> maxBonusStatCount = {
    ItemRarity.common: 1,
    ItemRarity.rare: 1,
    ItemRarity.epic: 2,
    ItemRarity.legendary: 3,
  };

  // Max per-item stat variance, +/- 10%. Each item rolls a single factor
  // applied uniformly to all stats.
  static const double maxVariance = 0.10;

  // Gold cost per budget unit. Master tuning knob for item pricing.
  static const double goldPerBU = 0.5;

  // Max per-item price variance, +/- 20%. Each item rolls a multiplier
  // applied to the base price so shop prices feel less predictable.
  static const double maxPriceVariance = 0.20;

  static const double sellBackFraction = 0.25;

  // Price premium per rarity tier, applied on top of the stat-budget rarity
  // multiplier. Higher rarity costs disproportionately more than its stat
  // advantage alone.
  static const Map<ItemRarity, double> rarityPricePremiums = {
    ItemRarity.common: 1.0,
    ItemRarity.rare: 1.5,
    ItemRarity.epic: 2.0,
    ItemRarity.legendary: 3.0,
  };

  // Wrapper with common rarity, no variance, full base budget. Used by
  // validation tests and balance analysis.
  static Map<String, int> computeStatsForTemplate(
    ItemTemplate template, {
    int level = 1,
  }) {
    return computeBaseStats(
      template: template,
      level: level,
      rarity: ItemRarity.common,
      varianceFactor: 0,
      baseBudgetFraction: 1,
    );
  }

  // Only stats with non-zero values are included.
  // Pass 1 - bonusBudgetFraction as baseBudgetFraction when the item also
  // rolls bonus stats; otherwise pass 1.
  static Map<String, int> computeBaseStats({
    required ItemTemplate template,
    required int level,
    required ItemRarity rarity,
    required double varianceFactor,
    required double baseBudgetFraction,
  }) {
    final totalBu = totalBudgetAtLevel(level);

    final slotShare = slotShares[template.itemType];
    if (slotShare == null) {
      return {};
    }
    var slotBudget = totalBu * slotShare;

    slotBudget *= rarityMultipliers[rarity]!;
    slotBudget *= baseBudgetFraction;

    // Distribute across stats by template weight.
    final result = <String, int>{};

    for (final entry in template.statWeights.entries) {
      final statName = entry.key;
      final weight = entry.value;
      final cost = statBuCost[statName];
      if (cost == null) {
        continue;
      }

      final budgetForStat = slotBudget * weight;
      final statPoints = (budgetForStat / cost).floor();

      if (statPoints > 0) {
        result[statName] = statPoints;
      }
    }

    // Every weighted stat gets at least 1 point.
    for (final statName in template.statWeights.keys) {
      if (!result.containsKey(statName) && statBuCost.containsKey(statName)) {
        result[statName] = 1;
      }
    }

    if (varianceFactor != 0) {
      for (final key in result.keys.toList()) {
        final adjusted = (result[key]! * (1.0 + varianceFactor)).round();
        result[key] = max(1, adjusted);
      }
    }

    result.removeWhere((_, v) => v <= 0);

    return result;
  }

  // Bonus stats are drawn from stat keys not already in the template's
  // statWeights. Total bonus budget is split equally across bonusStatKeys.
  // All returned values are at least 1.
  static Map<String, int> computeBonusStats({
    required ItemTemplate template,
    required int level,
    required ItemRarity rarity,
    required List<String> bonusStatKeys,
    required double varianceFactor,
  }) {
    if (bonusStatKeys.isEmpty) {
      return {};
    }

    final totalBu = totalBudgetAtLevel(level);

    final slotShare = slotShares[template.itemType];
    if (slotShare == null) {
      return {};
    }
    var slotBudget = totalBu * slotShare;

    slotBudget *= rarityMultipliers[rarity]!;

    final bonusBudget = slotBudget * bonusBudgetFraction;
    final perStatBudget = bonusBudget / bonusStatKeys.length;

    final result = <String, int>{};
    for (final statKey in bonusStatKeys) {
      final cost = statBuCost[statKey];
      if (cost == null) continue;

      var points = (perStatBudget / cost).floor();

      if (varianceFactor != 0) {
        points = (points * (1.0 + varianceFactor)).round();
      }

      // At least 1 point per bonus stat.
      result[statKey] = max(1, points);
    }

    return result;
  }

  // Major slots pay full price; smaller slots get up to 50% off so
  // accessories feel proportionally cheaper.
  static const Map<ItemType, double> slotDiscounts = {
    ItemType.weapon: 0.0,
    ItemType.armor: 0.0,
    ItemType.helmet: 0.15,
    ItemType.gloves: 0.25,
    ItemType.shoes: 0.25,
    ItemType.belt: 0.35,
    ItemType.ring: 0.35,
    ItemType.necklace: 0.50,
  };

  // Returns 0 for item types without a slot share (consumables, etc).
  static int computePrice({
    required int level,
    required ItemType itemType,
    required ItemRarity rarity,
  }) {
    if (!slotShares.containsKey(itemType)) {
      return 0;
    }

    final totalBu = totalBudgetAtLevel(level);
    final statBudget = totalBu * rarityMultipliers[rarity]!;
    final basePrice = statBudget * goldPerBU * rarityPricePremiums[rarity]!;
    final discount = slotDiscounts[itemType] ?? 0.0;
    return (basePrice * (1.0 - discount)).floor();
  }

  static int computeSellPrice(int buyPrice) {
    return (buyPrice * sellBackFraction).floor();
  }
}
