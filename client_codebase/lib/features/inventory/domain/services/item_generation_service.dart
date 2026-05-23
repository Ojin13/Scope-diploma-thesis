import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';
import 'package:scope_core/utils/uuid_util.dart';

@injectable
class ItemGenerationService {
  ItemGenerationService() : _random = Random();

  @visibleForTesting
  ItemGenerationService.seeded(Random random) : _random = random;

  final Random _random;

  static const _allStatKeys = [
    'attackPower',
    'magicPower',
    'armorPoints',
    'magicDefensePoints',
    'maxHp',
    'speedPoints',
    'luckPoints',
  ];

  // rare+ items can roll up to this many levels above the player
  static const maxLevelBonus = 3;

  ItemInstance generate({
    required ItemTemplate template,
    required int level,
    required ItemRarity rarity,
  }) {
    // common items match the player level, rare+ may roll higher
    final levelBonus = rarity == ItemRarity.common
        ? 0
        : _random.nextInt(maxLevelBonus + 1);
    final itemLevel = level + levelBonus;

    final varianceFactor = _rollVariance();

    final maxBonus = ItemBudgetCalculator.maxBonusStatCount[rarity]!;
    final bonusCount = _random.nextInt(maxBonus + 1);

    // reduce base budget when the item also rolls bonus stats
    final baseBudgetFraction = bonusCount == 0
        ? 1.0
        : 1.0 - ItemBudgetCalculator.bonusBudgetFraction;

    final baseStatsRaw = ItemBudgetCalculator.computeBaseStats(
      template: template,
      level: itemLevel,
      rarity: rarity,
      varianceFactor: varianceFactor,
      baseBudgetFraction: baseBudgetFraction,
    );

    final baseStats = _toGameStatKeyMap(baseStatsRaw);

    var bonusStats = const <GameStatKey, int>{};
    if (bonusCount > 0) {
      final bonusKeys = _selectBonusStatKeys(
        templateWeightKeys: template.statWeights.keys.toSet(),
        count: bonusCount,
      );

      if (bonusKeys.isNotEmpty) {
        final bonusStatsRaw = ItemBudgetCalculator.computeBonusStats(
          template: template,
          level: itemLevel,
          rarity: rarity,
          bonusStatKeys: bonusKeys,
          varianceFactor: varianceFactor,
        );
        bonusStats = _toGameStatKeyMap(bonusStatsRaw);
      }
    }

    final basePrice = ItemBudgetCalculator.computePrice(
      level: itemLevel,
      itemType: template.itemType,
      rarity: rarity,
    );
    final priceVariance = _rollPriceVariance();
    final buyPrice = max(1, (basePrice * (1.0 + priceVariance)).round());

    return ItemInstance(
      id: createUuid(),
      name: template.name,
      description: template.description,
      imagePath: template.imagePath,
      itemType: template.itemType,
      itemLevel: itemLevel,
      rarity: rarity,
      baseStats: baseStats,
      bonusStats: bonusStats,
      buyPrice: buyPrice,
      isDeleted: false,
    );
  }

  double _rollVariance() {
    const range = ItemBudgetCalculator.maxVariance;
    return (_random.nextDouble() * 2 * range) - range;
  }

  double _rollPriceVariance() {
    const range = ItemBudgetCalculator.maxPriceVariance;
    return (_random.nextDouble() * 2 * range) - range;
  }

  // picks from stats not already weighted by the template
  List<String> _selectBonusStatKeys({
    required Set<String> templateWeightKeys,
    required int count,
  }) {
    final pool = _allStatKeys
        .where((key) => !templateWeightKeys.contains(key))
        .toList();

    if (pool.isEmpty) {
      return [];
    }

    pool.shuffle(_random);
    return pool.take(min(count, pool.length)).toList();
  }

  static Map<GameStatKey, int> _toGameStatKeyMap(Map<String, int> raw) {
    final result = <GameStatKey, int>{};
    for (final entry in raw.entries) {
      final key = _stringToGameStatKey[entry.key];
      if (key != null) {
        result[key] = entry.value;
      }
    }
    return result;
  }

  static const Map<String, GameStatKey> _stringToGameStatKey = {
    'attackPower': GameStatKey.attackPower,
    'magicPower': GameStatKey.magicPower,
    'armorPoints': GameStatKey.armorPoints,
    'magicDefensePoints': GameStatKey.magicDefensePoints,
    'maxHp': GameStatKey.maxHp,
    'speedPoints': GameStatKey.speedPoints,
    'luckPoints': GameStatKey.luckPoints,
  };
}
