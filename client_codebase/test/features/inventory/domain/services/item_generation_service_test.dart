import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/services/item_generation_service.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';

void main() {
  late ItemGenerationService service;

  const weaponTemplate = ItemTemplate(
    templateId: 'knight-wep-1',
    name: "Raider's Blade",
    description: 'A balanced blade.',
    imagePath: 'assets/items/knight-wep-1.png',
    itemType: ItemType.weapon,
    statWeights: {'attackPower': 0.80, 'speedPoints': 0.20},
    classAffinity: AvatarClass.knight,
  );

  const armorTemplate = ItemTemplate(
    templateId: 'knight-armor-1',
    name: "Knight's Plate",
    description: 'Heavy plate armor.',
    imagePath: 'assets/items/knight-armor-1.png',
    itemType: ItemType.armor,
    statWeights: {'armorPoints': 0.50, 'maxHp': 0.50},
    classAffinity: AvatarClass.knight,
  );

  setUp(() {
    service = ItemGenerationService.seeded(Random(42));
  });

  group('ItemGenerationService', () {
    group('basic generation', () {
      test('name is base template name (no rarity prefix)', () {
        final item = service.generate(
          template: weaponTemplate,
          level: 10,
          rarity: ItemRarity.rare,
        );

        expect(item.name, "Raider's Blade");
      });

      test('imagePath matches template imagePath', () {
        final item = service.generate(
          template: weaponTemplate,
          level: 10,
          rarity: ItemRarity.common,
        );

        expect(item.imagePath, 'assets/items/knight-wep-1.png');
      });

      test('itemType matches template', () {
        final item = service.generate(
          template: weaponTemplate,
          level: 10,
          rarity: ItemRarity.common,
        );

        expect(item.itemType, ItemType.weapon);
      });

      test('itemLevel matches requested level', () {
        final item = service.generate(
          template: weaponTemplate,
          level: 25,
          rarity: ItemRarity.common,
        );

        expect(item.itemLevel, 25);
      });

      test('rarity matches requested rarity', () {
        final item = service.generate(
          template: weaponTemplate,
          level: 10,
          rarity: ItemRarity.epic,
        );

        expect(item.rarity, ItemRarity.epic);
      });

      test('isDeleted is false', () {
        final item = service.generate(
          template: weaponTemplate,
          level: 10,
          rarity: ItemRarity.common,
        );

        expect(item.isDeleted, isFalse);
      });

      test('generated IDs are unique UUIDs', () {
        final ids = <String>{};
        for (var i = 0; i < 50; i++) {
          final item = service.generate(
            template: weaponTemplate,
            level: 10,
            rarity: ItemRarity.common,
          );
          ids.add(item.id);
        }

        expect(ids.length, 50, reason: 'All 50 IDs should be unique');
      });
    });

    group('base stats', () {
      test('base stats are non-empty for equipment', () {
        final item = service.generate(
          template: weaponTemplate,
          level: 10,
          rarity: ItemRarity.common,
        );

        expect(item.baseStats, isNotEmpty);
      });

      test('all base stat values are at least 1', () {
        for (var i = 0; i < 20; i++) {
          final item = service.generate(
            template: weaponTemplate,
            level: 5,
            rarity: ItemRarity.common,
          );

          for (final entry in item.baseStats.entries) {
            expect(
              entry.value,
              greaterThanOrEqualTo(1),
              reason: '${entry.key} should be >= 1',
            );
          }
        }
      });
    });

    group('bonus stats', () {
      test('bonus stat count respects rarity limits', () {
        for (var i = 0; i < 50; i++) {
          final item = service.generate(
            template: weaponTemplate,
            level: 15,
            rarity: ItemRarity.epic,
          );

          final maxBonus =
              ItemBudgetCalculator.maxBonusStatCount[ItemRarity.epic]!;
          expect(
            item.bonusStats.length,
            lessThanOrEqualTo(maxBonus),
            reason: 'Epic items should have at most $maxBonus bonus stats',
          );
        }
      });

      test('bonus stats exclude template base stat keys', () {
        final templateKeys = weaponTemplate.statWeights.keys.toSet();

        for (var i = 0; i < 50; i++) {
          final item = service.generate(
            template: weaponTemplate,
            level: 15,
            rarity: ItemRarity.legendary,
          );

          for (final bonusKey in item.bonusStats.keys) {
            expect(
              templateKeys.contains(bonusKey.name),
              isFalse,
              reason:
                  '${bonusKey.name} is in template weights - should not '
                  'appear as bonus',
            );
          }
        }
      });

      test('bonus stat values are at least 1', () {
        for (var i = 0; i < 30; i++) {
          final item = service.generate(
            template: weaponTemplate,
            level: 15,
            rarity: ItemRarity.legendary,
          );

          for (final entry in item.bonusStats.entries) {
            expect(
              entry.value,
              greaterThanOrEqualTo(1),
              reason: '${entry.key} bonus should be >= 1',
            );
          }
        }
      });

      test('0 bonus stats gives full budget to base (stronger base)', () {
        final noBonusTotals = <int>[];
        final hasBonusTotals = <int>[];

        final samplingService = ItemGenerationService.seeded(Random(123));

        for (var i = 0; i < 100; i++) {
          final item = samplingService.generate(
            template: weaponTemplate,
            level: 15,
            rarity: ItemRarity.legendary,
          );

          final baseTotal = item.baseStats.values.fold<int>(
            0,
            (sum, v) => sum + v,
          );
          if (item.bonusStats.isEmpty) {
            noBonusTotals.add(baseTotal);
          } else {
            hasBonusTotals.add(baseTotal);
          }
        }

        if (noBonusTotals.isNotEmpty && hasBonusTotals.isNotEmpty) {
          final avgNoBonus =
              noBonusTotals.fold<int>(0, (s, v) => s + v) /
              noBonusTotals.length;
          final avgHasBonus =
              hasBonusTotals.fold<int>(0, (s, v) => s + v) /
              hasBonusTotals.length;

          expect(
            avgNoBonus,
            greaterThan(avgHasBonus),
            reason:
                'Items with 0 bonus stats should have stronger base stats '
                'on average (no-bonus avg: $avgNoBonus, has-bonus avg: $avgHasBonus)',
          );
        }
      });
    });

    group('scaling', () {
      test('stats scale with level (level 50 > level 5)', () {
        int avgAttackAt(int level) {
          var total = 0;
          const iterations = 20;
          final localService = ItemGenerationService.seeded(Random(42));
          for (var i = 0; i < iterations; i++) {
            final item = localService.generate(
              template: weaponTemplate,
              level: level,
              rarity: ItemRarity.common,
            );
            total += item.baseStats[GameStatKey.attackPower] ?? 0;
          }
          return total ~/ iterations;
        }

        final avgLow = avgAttackAt(5);
        final avgHigh = avgAttackAt(50);

        expect(
          avgHigh,
          greaterThan(avgLow),
          reason:
              'Level 50 average AP ($avgHigh) should exceed '
              'level 5 average AP ($avgLow)',
        );
      });

      test('stats scale with rarity (Legendary > Common at same level)', () {
        int avgAttack(ItemRarity rarity) {
          var total = 0;
          const iterations = 20;
          final localService = ItemGenerationService.seeded(Random(42));
          for (var i = 0; i < iterations; i++) {
            final item = localService.generate(
              template: weaponTemplate,
              level: 15,
              rarity: rarity,
            );
            total += item.baseStats[GameStatKey.attackPower] ?? 0;
          }
          return total ~/ iterations;
        }

        final common = avgAttack(ItemRarity.common);
        final legendary = avgAttack(ItemRarity.legendary);

        expect(
          legendary,
          greaterThan(common),
          reason:
              'Legendary avg AP ($legendary) should exceed '
              'common avg AP ($common)',
        );
      });
    });

    group('totalStats', () {
      test('totalStats merges base and bonus stats', () {
        final localService = ItemGenerationService.seeded(Random(99));
        ItemInstance? itemWithBonus;
        for (var i = 0; i < 100; i++) {
          final item = localService.generate(
            template: armorTemplate,
            level: 15,
            rarity: ItemRarity.legendary,
          );
          if (item.bonusStats.isNotEmpty) {
            itemWithBonus = item;
            break;
          }
        }

        if (itemWithBonus != null) {
          final total = itemWithBonus.totalStats;

          for (final entry in itemWithBonus.baseStats.entries) {
            expect(total[entry.key], isNotNull);
            expect(total[entry.key], greaterThanOrEqualTo(entry.value));
          }

          for (final entry in itemWithBonus.bonusStats.entries) {
            expect(total[entry.key], isNotNull);
            expect(total[entry.key], greaterThanOrEqualTo(entry.value));
          }
        }
      });
    });
  });
}
