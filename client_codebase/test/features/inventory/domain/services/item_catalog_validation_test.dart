import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/inventory/domain/services/item_generation_service.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';
import 'package:scope_core/layers/domain/item_catalog/templates/item_templates.dart';

void main() {
  group('Item catalog validation', () {
    const allTemplates = allItemTemplates;

    late ItemGenerationService service;

    setUp(() {
      service = ItemGenerationService.seeded(Random(42));
    });

    group('template counts', () {
      test('catalog has exactly 56 templates', () {
        expect(allItemTemplates.length, 56);
      });

      test('service generates one item per template', () {
        final generatedItems = allTemplates
            .map(
              (t) => service.generate(
                template: t,
                level: 1,
                rarity: ItemRarity.common,
              ),
            )
            .toList();
        expect(generatedItems.length, 56);
      });
    });

    group('no duplicate IDs', () {
      test('all template IDs are unique', () {
        final ids = allTemplates.map((ItemTemplate t) => t.templateId).toSet();
        expect(ids.length, allTemplates.length);
      });

      test('all generated item IDs are unique', () {
        final generatedItems = allTemplates
            .map(
              (t) => service.generate(
                template: t,
                level: 1,
                rarity: ItemRarity.common,
              ),
            )
            .toList();
        final ids = generatedItems.map((i) => i.id).toSet();
        expect(ids.length, generatedItems.length);
      });
    });

    group('slot coverage', () {
      test('has 4 items per equipment slot type', () {
        _expectSlotCoverage(allItemTemplates, itemsPerSlot: 4);
      });
    });

    group('class coverage', () {
      test('has 4 weapons per class', () {
        final weapons = allItemTemplates
            .where((ItemTemplate t) => t.itemType == ItemType.weapon)
            .toList();
        for (final avatarClass in AvatarClass.values) {
          final classWeapons = weapons
              .where((ItemTemplate t) => t.classAffinity == avatarClass)
              .length;
          expect(
            classWeapons,
            4,
            reason: '${avatarClass.name} should have 4 weapons',
          );
        }
      });

      test('has 4 armor sets per class', () {
        final armors = allItemTemplates
            .where((ItemTemplate t) => t.itemType == ItemType.armor)
            .toList();
        for (final avatarClass in AvatarClass.values) {
          final classArmors = armors
              .where((ItemTemplate t) => t.classAffinity == avatarClass)
              .length;
          expect(
            classArmors,
            4,
            reason: '${avatarClass.name} should have 4 armor sets',
          );
        }
      });

      test('shared items have null classAffinity', () {
        const sharedSlots = [
          ItemType.helmet,
          ItemType.gloves,
          ItemType.shoes,
          ItemType.belt,
          ItemType.ring,
          ItemType.necklace,
        ];

        for (final template in allTemplates) {
          if (sharedSlots.contains(template.itemType)) {
            expect(
              template.classAffinity,
              isNull,
              reason:
                  '${template.name} (${template.itemType.name}) should have null classAffinity',
            );
          }
        }
      });
    });

    group('template validity', () {
      test('all stat weights sum to 1.0', () {
        for (final template in allTemplates) {
          final sum = template.statWeights.values.fold<double>(
            0,
            (a, b) => a + b,
          );
          expect(
            sum,
            closeTo(1.0, 0.01),
            reason: '${template.name} stat weights sum to $sum, expected 1.0',
          );
        }
      });

      test('all stat weight keys are valid stat names', () {
        const validStats = {
          'attackPower',
          'magicPower',
          'armorPoints',
          'magicDefensePoints',
          'maxHp',
          'speedPoints',
          'luckPoints',
        };

        for (final template in allTemplates) {
          for (final statName in template.statWeights.keys) {
            expect(
              validStats.contains(statName),
              isTrue,
              reason: '${template.name} has invalid stat key: $statName',
            );
          }
        }
      });

      test('all stat weights are positive', () {
        for (final template in allTemplates) {
          for (final entry in template.statWeights.entries) {
            expect(
              entry.value,
              greaterThan(0),
              reason:
                  '${template.name} has non-positive weight for ${entry.key}',
            );
          }
        }
      });

      test('all templates have non-empty imagePath', () {
        for (final template in allTemplates) {
          expect(
            template.imagePath,
            isNotEmpty,
            reason: '${template.name} should have a non-empty imagePath',
          );
        }
      });
    });

    group('generated item validity', () {
      test('all equipment items have non-empty baseStats', () {
        for (final template in allTemplates) {
          if (template.itemType == ItemType.consumable) {
            continue;
          }
          final item = service.generate(
            template: template,
            level: 1,
            rarity: ItemRarity.common,
          );
          expect(
            item.baseStats,
            isNotEmpty,
            reason: '${item.name} should have at least one base stat',
          );
        }
      });

      test('all base stat values are positive integers', () {
        for (final template in allTemplates) {
          final item = service.generate(
            template: template,
            level: 1,
            rarity: ItemRarity.common,
          );
          for (final entry in item.baseStats.entries) {
            expect(
              entry.value,
              greaterThan(0),
              reason: '${item.name} ${entry.key.name} should be positive',
            );
          }
        }
      });

      test('generated items preserve template metadata', () {
        for (final template in allTemplates) {
          final item = service.generate(
            template: template,
            level: 5,
            rarity: ItemRarity.rare,
          );
          expect(item.name, template.name);
          expect(item.description, template.description);
          expect(item.imagePath, template.imagePath);
          expect(item.itemType, template.itemType);
          // rare can roll a few levels above the requested one
          expect(
            item.itemLevel,
            inInclusiveRange(5, 5 + ItemGenerationService.maxLevelBonus),
          );
          expect(item.rarity, ItemRarity.rare);
        }
      });

      test('buy price is always positive for equipment', () {
        for (final template in allTemplates) {
          if (template.itemType == ItemType.consumable) {
            continue;
          }
          final item = service.generate(
            template: template,
            level: 1,
            rarity: ItemRarity.common,
          );
          expect(
            item.buyPrice,
            greaterThan(0),
            reason: '${item.name} should have a positive buy price',
          );
        }
      });
    });

    group('full loadout balance', () {
      test('each class at level 5 sums within range of targets', () {
        for (final avatarClass in AvatarClass.values) {
          final totals = _computeFullLoadoutStats(
            allItemTemplates,
            avatarClass,
          );

          const classBaseStats = {
            AvatarClass.knight: {
              'attackPower': 9,
              'magicPower': 3,
              'armorPoints': 4,
              'magicDefensePoints': 1,
              'maxHp': 38,
            },
            AvatarClass.wizard: {
              'attackPower': 3,
              'magicPower': 10,
              'armorPoints': 1,
              'magicDefensePoints': 4,
              'maxHp': 28,
            },
            AvatarClass.archer: {
              'attackPower': 10,
              'magicPower': 3,
              'armorPoints': 2,
              'magicDefensePoints': 1,
              'maxHp': 30,
            },
            AvatarClass.rogue: {
              'attackPower': 8,
              'magicPower': 3,
              'armorPoints': 1,
              'magicDefensePoints': 1,
              'maxHp': 25,
            },
          };
          final bases = classBaseStats[avatarClass]!;
          for (final entry in bases.entries) {
            totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
          }

          const representativeLevel = 5;
          final apTarget = ItemBudgetCalculator.baselineAt(
            ItemBudgetCalculator.weaponBase.toDouble(),
            representativeLevel,
          );

          final offensiveStat = avatarClass == AvatarClass.wizard
              ? (totals['magicPower'] ?? 0)
              : (totals['attackPower'] ?? 0);
          expect(
            offensiveStat,
            greaterThan(apTarget * 0.25),
            reason:
                '${avatarClass.name} at representative level '
                '$representativeLevel offensive stat '
                '$offensiveStat too low (target: $apTarget)',
          );
        }
      });
    });
  });
}

void _expectSlotCoverage(
  List<ItemTemplate> templates, {
  required int itemsPerSlot,
}) {
  final weapons = templates
      .where((ItemTemplate t) => t.itemType == ItemType.weapon)
      .length;
  expect(
    weapons,
    AvatarClass.values.length * itemsPerSlot,
    reason: 'Expected ${AvatarClass.values.length * itemsPerSlot} weapons',
  );

  final armors = templates
      .where((ItemTemplate t) => t.itemType == ItemType.armor)
      .length;
  expect(
    armors,
    AvatarClass.values.length * itemsPerSlot,
    reason: 'Expected ${AvatarClass.values.length * itemsPerSlot} armors',
  );

  const sharedSlots = [
    ItemType.helmet,
    ItemType.gloves,
    ItemType.shoes,
    ItemType.belt,
    ItemType.ring,
    ItemType.necklace,
  ];
  for (final slot in sharedSlots) {
    final count = templates
        .where((ItemTemplate t) => t.itemType == slot)
        .length;
    expect(
      count,
      itemsPerSlot,
      reason: '${slot.name} should have $itemsPerSlot items',
    );
  }
}

Map<String, int> _computeFullLoadoutStats(
  List<ItemTemplate> templates,
  AvatarClass avatarClass,
) {
  final totals = <String, int>{};

  for (final slotType in [ItemType.weapon, ItemType.armor]) {
    final item = templates.firstWhere(
      (ItemTemplate t) =>
          t.itemType == slotType && t.classAffinity == avatarClass,
    );
    final stats = ItemBudgetCalculator.computeStatsForTemplate(item);
    for (final entry in stats.entries) {
      totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
    }
  }

  const sharedSlots = [
    ItemType.helmet,
    ItemType.gloves,
    ItemType.shoes,
    ItemType.belt,
    ItemType.ring,
    ItemType.necklace,
  ];
  for (final slotType in sharedSlots) {
    final item = templates.firstWhere(
      (ItemTemplate t) => t.itemType == slotType,
    );
    final stats = ItemBudgetCalculator.computeStatsForTemplate(item);
    for (final entry in stats.entries) {
      totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
    }
  }

  return totals;
}
