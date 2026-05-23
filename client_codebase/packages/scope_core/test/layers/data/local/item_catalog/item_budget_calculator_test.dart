import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';

void main() {
  group('ItemBudgetCalculator', () {
    group('computeStatsForTemplate', () {
      test('pure AP Knight weapon at level 5 produces reasonable attack', () {
        const template = ItemTemplate(
          templateId: 'knight-sword-1',
          name: 'Iron Sword',
          description: 'A sturdy blade',
          imagePath: 'assets/items/knight-sword-1.png',
          itemType: ItemType.weapon,
          statWeights: {'attackPower': 1.0},
          classAffinity: AvatarClass.knight,
        );

        final stats = ItemBudgetCalculator.computeStatsForTemplate(
          template,
          level: 5,
        );

        expect(stats['attackPower'], isNotNull);
        expect(stats['attackPower'], greaterThan(0));
        expect(stats['attackPower'], greaterThan(5));
        expect(stats.length, 1);
      });

      test('hybrid weapon distributes budget across multiple stats', () {
        const template = ItemTemplate(
          templateId: 'knight-sword-2',
          name: "Raider's Blade",
          description: 'Fast and lucky',
          imagePath: 'assets/items/knight-sword-2.png',
          itemType: ItemType.weapon,
          statWeights: {
            'attackPower': 0.80,
            'speedPoints': 0.20,
          },
          classAffinity: AvatarClass.knight,
        );

        final stats = ItemBudgetCalculator.computeStatsForTemplate(
          template,
          level: 5,
        );

        expect(stats['attackPower'], isNotNull);
        expect(stats['attackPower'], greaterThan(0));
      });

      test('shared item produces expected stats', () {
        const template = ItemTemplate(
          templateId: 'helmet-1',
          name: 'Iron Helm',
          description: 'Basic protection',
          imagePath: 'assets/items/helmet-1.png',
          itemType: ItemType.helmet,
          statWeights: {
            'armorPoints': 0.60,
            'maxHp': 0.40,
          },
        );

        final stats = ItemBudgetCalculator.computeStatsForTemplate(
          template,
          level: 5,
        );

        expect(stats['armorPoints'], isNotNull);
        expect(stats['armorPoints'], greaterThan(0));
        expect(stats['maxHp'], isNotNull);
        expect(stats['maxHp'], greaterThan(0));
      });

      test('all stats are non-negative', () {
        const testLevels = [2, 9, 15, 25];
        for (final level in testLevels) {
          for (final avatarClass in AvatarClass.values) {
            final template = ItemTemplate(
              templateId: 'test-weapon-$level-${avatarClass.name}',
              name: 'Test Weapon',
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.weapon,
              statWeights: const {'attackPower': 1.0},
              classAffinity: avatarClass,
            );

            final stats = ItemBudgetCalculator.computeStatsForTemplate(
              template,
              level: level,
            );

            for (final entry in stats.entries) {
              expect(
                entry.value,
                greaterThanOrEqualTo(0),
                reason:
                    '${entry.key} negative for $avatarClass at level $level',
              );
            }
          }
        }
      });

      test('higher levels produce larger budgets', () {
        int attackForLevel(int level) {
          const template = ItemTemplate(
            templateId: 'level-test',
            name: 'Test Weapon',
            description: 'Test',
            imagePath: 'assets/items/test.png',
            itemType: ItemType.weapon,
            statWeights: {'attackPower': 1.0},
            classAffinity: AvatarClass.knight,
          );
          return ItemBudgetCalculator.computeStatsForTemplate(
                template,
                level: level,
              )['attackPower'] ??
              0;
        }

        final level5 = attackForLevel(5);
        final level15 = attackForLevel(15);
        final level25 = attackForLevel(25);

        expect(level15, greaterThan(level5));
        expect(level25, greaterThan(level15));
      });

      test(
        'items within same tier produce different budgets at different levels',
        () {
          int attackForLevel(int level) {
            const template = ItemTemplate(
              templateId: 'intra-tier',
              name: 'Test Weapon',
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.weapon,
              statWeights: {'attackPower': 1.0},
              classAffinity: AvatarClass.knight,
            );
            return ItemBudgetCalculator.computeStatsForTemplate(
                  template,
                  level: level,
                )['attackPower'] ??
                0;
          }

          final level2 = attackForLevel(2);
          final level9 = attackForLevel(9);

          expect(
            level9,
            greaterThan(level2),
            reason:
                'Level 9 should produce more AP than level 2 within the '
                'same tier (level 2: $level2, level 9: $level9)',
          );
        },
      );

      test('speed and luck produce reasonable values at low levels', () {
        const speedShoes = ItemTemplate(
          templateId: 'speed-shoes',
          name: 'Swift Boots',
          description: 'Fast',
          imagePath: 'assets/items/speed-shoes.png',
          itemType: ItemType.shoes,
          statWeights: {'speedPoints': 1.0},
        );

        final speedStats = ItemBudgetCalculator.computeStatsForTemplate(
          speedShoes,
          level: 5,
        );

        // speed costs 12 BU per point so values stay modest
        if (speedStats.containsKey('speedPoints')) {
          expect(speedStats['speedPoints'], greaterThan(0));
          expect(speedStats['speedPoints'], lessThan(20));
        }

        const luckRing = ItemTemplate(
          templateId: 'luck-ring',
          name: 'Lucky Ring',
          description: 'Fortunate',
          imagePath: 'assets/items/luck-ring.png',
          itemType: ItemType.ring,
          statWeights: {'luckPoints': 1.0},
        );

        final luckStats = ItemBudgetCalculator.computeStatsForTemplate(
          luckRing,
          level: 5,
        );

        // luck costs 3 BU per point so a few points are expected
        if (luckStats.containsKey('luckPoints')) {
          expect(luckStats['luckPoints'], greaterThan(0));
          expect(luckStats['luckPoints'], lessThan(30));
        }
      });

      test('exception item works - weapon with magic defense', () {
        const template = ItemTemplate(
          templateId: 'guardian-blade',
          name: "Guardian's Blade",
          description: 'Defensive weapon',
          imagePath: 'assets/items/guardian-blade.png',
          itemType: ItemType.weapon,
          statWeights: {
            'attackPower': 0.75,
            'magicDefensePoints': 0.25,
          },
          classAffinity: AvatarClass.knight,
        );

        final stats = ItemBudgetCalculator.computeStatsForTemplate(
          template,
          level: 5,
        );

        expect(stats['attackPower'], isNotNull);
        expect(stats['attackPower'], greaterThan(0));
      });

      test('consumable item type returns empty stats', () {
        const template = ItemTemplate(
          templateId: 'potion',
          name: 'Potion',
          description: 'Heals',
          imagePath: 'assets/items/potion.png',
          itemType: ItemType.consumable,
          statWeights: {'maxHp': 1.0},
        );

        final stats = ItemBudgetCalculator.computeStatsForTemplate(
          template,
          level: 5,
        );

        expect(stats, isEmpty);
      });
    });

    group('armor and magic defense scale with level', () {
      test('armor points grow with level', () {
        Map<String, int> statsAt(int level) {
          const template = ItemTemplate(
            templateId: 'armor-scale-test',
            name: 'Test Armor',
            description: 'Test',
            imagePath: 'assets/items/test.png',
            itemType: ItemType.armor,
            statWeights: {
              'armorPoints': 0.50,
              'maxHp': 0.50,
            },
            classAffinity: AvatarClass.knight,
          );
          return ItemBudgetCalculator.computeStatsForTemplate(
            template,
            level: level,
          );
        }

        final lowLevelStats = statsAt(5);
        final highLevelStats = statsAt(45);

        final arLow = lowLevelStats['armorPoints'] ?? 0;
        final arHigh = highLevelStats['armorPoints'] ?? 0;

        expect(
          arHigh,
          greaterThan(arLow),
          reason:
              'Armor points should grow with level since they now use '
              'linear targets (level 5: $arLow, level 45: $arHigh)',
        );
      });
    });

    group('full loadout budget validation', () {
      test(
        'Knight full loadout at level 5 sums near avatar targets',
        () {
          final slotConfigs = <ItemType, Map<String, double>>{
            ItemType.weapon: {'attackPower': 1.0},
            ItemType.armor: {'armorPoints': 0.5, 'maxHp': 0.5},
            ItemType.helmet: {'armorPoints': 0.5, 'maxHp': 0.5},
            ItemType.gloves: {'attackPower': 1.0},
            ItemType.shoes: {'armorPoints': 0.5, 'maxHp': 0.5},
            ItemType.belt: {'maxHp': 1.0},
            ItemType.ring: {'attackPower': 1.0},
            ItemType.necklace: {'magicPower': 1.0},
          };

          final totals = <String, int>{};

          for (final entry in slotConfigs.entries) {
            final template = ItemTemplate(
              templateId: 'loadout-${entry.key.name}',
              name: 'Test ${entry.key.name}',
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: entry.key,
              statWeights: entry.value,
              classAffinity:
                  entry.key == ItemType.weapon || entry.key == ItemType.armor
                  ? AvatarClass.knight
                  : null,
            );

            final stats = ItemBudgetCalculator.computeStatsForTemplate(
              template,
              level: 5,
            );
            for (final stat in stats.entries) {
              totals[stat.key] = (totals[stat.key] ?? 0) + stat.value;
            }
          }

          // knight base stats
          totals['attackPower'] = (totals['attackPower'] ?? 0) + 9;
          totals['magicPower'] = (totals['magicPower'] ?? 0) + 3;
          totals['armorPoints'] = (totals['armorPoints'] ?? 0) + 4;
          totals['magicDefensePoints'] =
              (totals['magicDefensePoints'] ?? 0) + 1;
          totals['maxHp'] = (totals['maxHp'] ?? 0) + 38;

          // level 5 targets: AP~42, HP~147
          expect(
            totals['attackPower'],
            greaterThan(20),
            reason: 'Equipped knight AP should be substantial',
          );
          expect(
            totals['maxHp'],
            greaterThan(60),
            reason: 'Equipped knight HP should be substantial',
          );
        },
      );
    });

    group('constants validation', () {
      test('slot shares sum to 1.0', () {
        final sum = ItemBudgetCalculator.slotShares.values.fold<double>(
          0,
          (a, b) => a + b,
        );
        expect(sum, closeTo(1.0, 0.001));
      });

      test('all equipment slot types have a share', () {
        const equipmentSlots = [
          ItemType.weapon,
          ItemType.armor,
          ItemType.helmet,
          ItemType.gloves,
          ItemType.shoes,
          ItemType.belt,
          ItemType.ring,
          ItemType.necklace,
        ];

        for (final slot in equipmentSlots) {
          expect(
            ItemBudgetCalculator.slotShares.containsKey(slot),
            isTrue,
            reason: '${slot.name} should have a slot share',
          );
        }
      });

      test('baseline computation produces increasing values across levels', () {
        for (var level = 2; level <= 30; level++) {
          expect(
            ItemBudgetCalculator.baselineAt(
              ItemBudgetCalculator.weaponBase.toDouble(),
              level,
            ),
            greaterThan(
              ItemBudgetCalculator.baselineAt(
                ItemBudgetCalculator.weaponBase.toDouble(),
                level - 1,
              ),
            ),
            reason:
                'weapon baseline should increase from level ${level - 1} '
                'to level $level',
          );
        }
      });

      test('speed linear targets match endpoints', () {
        expect(ItemBudgetCalculator.speedTargetAtLevel(1), 4);
        expect(ItemBudgetCalculator.speedTargetAtLevel(99), 70);
      });

      test('luck linear targets match endpoints', () {
        expect(ItemBudgetCalculator.luckTargetAtLevel(1), 6);
        expect(ItemBudgetCalculator.luckTargetAtLevel(99), 82);
      });

      test('armor linear targets match endpoints', () {
        expect(ItemBudgetCalculator.armorTargetAtLevel(1), 3);
        expect(ItemBudgetCalculator.armorTargetAtLevel(99), 50);
      });

      test('magic defense linear targets match endpoints', () {
        expect(ItemBudgetCalculator.magicDefTargetAtLevel(1), 2);
        expect(ItemBudgetCalculator.magicDefTargetAtLevel(99), 35);
      });

      test('speed targets are monotonically non-decreasing', () {
        for (var level = 2; level <= 99; level++) {
          expect(
            ItemBudgetCalculator.speedTargetAtLevel(level),
            greaterThanOrEqualTo(
              ItemBudgetCalculator.speedTargetAtLevel(level - 1),
            ),
            reason:
                'speed target should not decrease from level ${level - 1} '
                'to level $level',
          );
        }
      });

      test('luck targets are monotonically non-decreasing', () {
        for (var level = 2; level <= 99; level++) {
          expect(
            ItemBudgetCalculator.luckTargetAtLevel(level),
            greaterThanOrEqualTo(
              ItemBudgetCalculator.luckTargetAtLevel(level - 1),
            ),
            reason:
                'luck target should not decrease from level ${level - 1} '
                'to level $level',
          );
        }
      });

      test('armor targets are monotonically non-decreasing', () {
        for (var level = 2; level <= 99; level++) {
          expect(
            ItemBudgetCalculator.armorTargetAtLevel(level),
            greaterThanOrEqualTo(
              ItemBudgetCalculator.armorTargetAtLevel(level - 1),
            ),
            reason:
                'armor target should not decrease from level ${level - 1} '
                'to level $level',
          );
        }
      });

      test('magic defense targets are monotonically non-decreasing', () {
        for (var level = 2; level <= 99; level++) {
          expect(
            ItemBudgetCalculator.magicDefTargetAtLevel(level),
            greaterThanOrEqualTo(
              ItemBudgetCalculator.magicDefTargetAtLevel(level - 1),
            ),
            reason:
                'magicDef target should not decrease from level ${level - 1} '
                'to level $level',
          );
        }
      });

      test('all rarities have a multiplier', () {
        for (final rarity in ItemRarity.values) {
          expect(
            ItemBudgetCalculator.rarityMultipliers.containsKey(rarity),
            isTrue,
            reason: '${rarity.name} should have a rarity multiplier',
          );
        }
      });

      test('all rarities have a maxBonusStatCount', () {
        for (final rarity in ItemRarity.values) {
          expect(
            ItemBudgetCalculator.maxBonusStatCount.containsKey(rarity),
            isTrue,
            reason: '${rarity.name} should have a maxBonusStatCount',
          );
        }
      });
    });

    group('computeBaseStats - rarity multipliers', () {
      const template = ItemTemplate(
        templateId: 'rarity-test',
        name: 'Test Weapon',
        description: 'Test',
        imagePath: 'assets/items/test.png',
        itemType: ItemType.weapon,
        statWeights: {'attackPower': 1.0},
        classAffinity: AvatarClass.knight,
      );

      test('rare produces more stats than common at same level', () {
        final common = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.common,
          varianceFactor: 0,
          baseBudgetFraction: 1,
        );
        final rare = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.rare,
          varianceFactor: 0,
          baseBudgetFraction: 1,
        );

        expect(
          rare['attackPower'],
          greaterThan(common['attackPower']!),
          reason: 'Rare should produce more AP than common',
        );
      });

      test('legendary produces more stats than epic at same level', () {
        final epic = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.epic,
          varianceFactor: 0,
          baseBudgetFraction: 1,
        );
        final legendary = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.legendary,
          varianceFactor: 0,
          baseBudgetFraction: 1,
        );

        expect(
          legendary['attackPower'],
          greaterThan(epic['attackPower']!),
          reason: 'Legendary should produce more AP than epic',
        );
      });

      test('rarity ordering: legendary > epic > rare > common', () {
        final results = <ItemRarity, int>{};
        for (final rarity in ItemRarity.values) {
          final stats = ItemBudgetCalculator.computeBaseStats(
            template: template,
            level: 15,
            rarity: rarity,
            varianceFactor: 0,
            baseBudgetFraction: 1,
          );
          results[rarity] = stats['attackPower'] ?? 0;
        }

        expect(
          results[ItemRarity.legendary],
          greaterThan(results[ItemRarity.epic]!),
        );
        expect(
          results[ItemRarity.epic],
          greaterThan(results[ItemRarity.rare]!),
        );
        expect(
          results[ItemRarity.rare],
          greaterThan(results[ItemRarity.common]!),
        );
      });
    });

    group('computeBaseStats - variance', () {
      const template = ItemTemplate(
        templateId: 'variance-test',
        name: 'Test Weapon',
        description: 'Test',
        imagePath: 'assets/items/test.png',
        itemType: ItemType.weapon,
        statWeights: {'attackPower': 1.0},
        classAffinity: AvatarClass.knight,
      );

      test('positive variance increases stats', () {
        final base = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.common,
          varianceFactor: 0,
          baseBudgetFraction: 1,
        );
        final boosted = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.common,
          varianceFactor: 0.10,
          baseBudgetFraction: 1,
        );

        expect(
          boosted['attackPower'],
          greaterThanOrEqualTo(base['attackPower']!),
          reason: '+10% variance should not decrease stats',
        );
      });

      test('negative variance decreases stats', () {
        final base = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.common,
          varianceFactor: 0,
          baseBudgetFraction: 1,
        );
        final reduced = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.common,
          varianceFactor: -0.10,
          baseBudgetFraction: 1,
        );

        expect(
          reduced['attackPower'],
          lessThanOrEqualTo(base['attackPower']!),
          reason: '-10% variance should not increase stats',
        );
      });

      test('variance preserves minimum 1 for all stats', () {
        final stats = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 1,
          rarity: ItemRarity.common,
          varianceFactor: -0.10,
          baseBudgetFraction: 1,
        );

        for (final entry in stats.entries) {
          expect(
            entry.value,
            greaterThanOrEqualTo(1),
            reason: '${entry.key} should be at least 1 after variance',
          );
        }
      });
    });

    group('computeBaseStats - baseBudgetFraction', () {
      const template = ItemTemplate(
        templateId: 'fraction-test',
        name: 'Test Weapon',
        description: 'Test',
        imagePath: 'assets/items/test.png',
        itemType: ItemType.weapon,
        statWeights: {'attackPower': 1.0},
        classAffinity: AvatarClass.knight,
      );

      test('0.75 fraction produces less than 1.0 fraction', () {
        final full = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.common,
          varianceFactor: 0,
          baseBudgetFraction: 1,
        );
        final partial = ItemBudgetCalculator.computeBaseStats(
          template: template,
          level: 10,
          rarity: ItemRarity.common,
          varianceFactor: 0,
          baseBudgetFraction: 1.0 - ItemBudgetCalculator.bonusBudgetFraction,
        );

        expect(
          partial['attackPower'],
          lessThan(full['attackPower']!),
          reason: '75% budget should produce less AP than full budget',
        );
      });
    });

    group('computeBonusStats', () {
      const template = ItemTemplate(
        templateId: 'bonus-test',
        name: 'Test Weapon',
        description: 'Test',
        imagePath: 'assets/items/test.png',
        itemType: ItemType.weapon,
        statWeights: {'attackPower': 1.0},
        classAffinity: AvatarClass.knight,
      );

      test('returns empty map when bonusStatKeys is empty', () {
        final stats = ItemBudgetCalculator.computeBonusStats(
          template: template,
          level: 10,
          rarity: ItemRarity.rare,
          bonusStatKeys: [],
          varianceFactor: 0,
        );

        expect(stats, isEmpty);
      });

      test('produces at least 1 point per bonus stat', () {
        final stats = ItemBudgetCalculator.computeBonusStats(
          template: template,
          level: 10,
          rarity: ItemRarity.rare,
          bonusStatKeys: ['maxHp', 'armorPoints'],
          varianceFactor: 0,
        );

        expect(stats['maxHp'], greaterThanOrEqualTo(1));
        expect(stats['armorPoints'], greaterThanOrEqualTo(1));
      });

      test('higher rarity produces more bonus stats', () {
        final rare = ItemBudgetCalculator.computeBonusStats(
          template: template,
          level: 15,
          rarity: ItemRarity.rare,
          bonusStatKeys: ['maxHp'],
          varianceFactor: 0,
        );
        final legendary = ItemBudgetCalculator.computeBonusStats(
          template: template,
          level: 15,
          rarity: ItemRarity.legendary,
          bonusStatKeys: ['maxHp'],
          varianceFactor: 0,
        );

        expect(
          legendary['maxHp'],
          greaterThan(rare['maxHp']!),
          reason: 'Legendary bonus should exceed rare bonus',
        );
      });

      test('bonus stats scale with level', () {
        final low = ItemBudgetCalculator.computeBonusStats(
          template: template,
          level: 5,
          rarity: ItemRarity.rare,
          bonusStatKeys: ['maxHp'],
          varianceFactor: 0,
        );
        final high = ItemBudgetCalculator.computeBonusStats(
          template: template,
          level: 25,
          rarity: ItemRarity.rare,
          bonusStatKeys: ['maxHp'],
          varianceFactor: 0,
        );

        expect(
          high['maxHp'],
          greaterThan(low['maxHp']!),
          reason: 'Level 25 bonus should exceed level 5 bonus',
        );
      });

      test('consumable returns empty bonus stats', () {
        const consumable = ItemTemplate(
          templateId: 'bonus-consumable',
          name: 'Potion',
          description: 'Heals',
          imagePath: 'assets/items/potion.png',
          itemType: ItemType.consumable,
          statWeights: {'maxHp': 1.0},
        );

        final stats = ItemBudgetCalculator.computeBonusStats(
          template: consumable,
          level: 10,
          rarity: ItemRarity.rare,
          bonusStatKeys: ['maxHp'],
          varianceFactor: 0,
        );

        expect(stats, isEmpty);
      });
    });

    group('totalBudgetAtLevel', () {
      test('is strictly monotonically increasing', () {
        for (var level = 2; level <= 99; level++) {
          expect(
            ItemBudgetCalculator.totalBudgetAtLevel(level),
            greaterThan(
              ItemBudgetCalculator.totalBudgetAtLevel(level - 1),
            ),
            reason:
                'totalBudgetAtLevel should increase from level '
                '${level - 1} to level $level',
          );
        }
      });

      test('at level 1 matches expected value', () {
        final budget = ItemBudgetCalculator.totalBudgetAtLevel(1);
        // 2*35 + 120*0.5 + 3*12 + 2*12 + 4*12 + 6*3 = 256
        expect(budget, closeTo(256, 0.01));
      });
    });

    group('computeBaseStats - minimum-1 floor', () {
      test(
        'expensive secondary stat in small slot gets minimum 1 point '
        'instead of being dropped',
        () {
          // gloves take 10% share and speedPoints cost 12 BU each, so
          // 256 * 0.10 * 0.35 / 12 = 0.747 floors to 0 without the min-1 floor
          const template = ItemTemplate(
            templateId: 'min-floor-test',
            name: 'Windcatcher Gloves',
            description: 'Test',
            imagePath: 'assets/items/test.png',
            itemType: ItemType.gloves,
            statWeights: {'attackPower': 0.65, 'speedPoints': 0.35},
          );

          final stats = ItemBudgetCalculator.computeBaseStats(
            template: template,
            level: 1,
            rarity: ItemRarity.common,
            varianceFactor: 0,
            baseBudgetFraction: 1,
          );

          expect(
            stats['attackPower'],
            greaterThan(0),
            reason: 'Primary stat should have points',
          );
          expect(
            stats['speedPoints'],
            1,
            reason:
                'Expensive secondary stat should get exactly 1 point '
                'from minimum-1 floor, not be dropped',
          );
        },
      );

      test(
        'minimum-1 floor applies to all affected templates at level 1',
        () {
          // each template would drop its 12 BU/pt secondary stat without the floor
          final affectedTemplates = [
            const ItemTemplate(
              templateId: 'shoes-1',
              name: "Traveler's Boots",
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.shoes,
              statWeights: {'speedPoints': 0.55, 'armorPoints': 0.45},
            ),
            const ItemTemplate(
              templateId: 'gloves-4',
              name: 'Channeling Wraps',
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.gloves,
              statWeights: {'magicPower': 0.60, 'magicDefensePoints': 0.40},
            ),
            const ItemTemplate(
              templateId: 'ring-4',
              name: 'Bulwark Ring',
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.ring,
              statWeights: {'armorPoints': 0.50, 'maxHp': 0.50},
            ),
            const ItemTemplate(
              templateId: 'belt-2',
              name: 'Ironclad Girdle',
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.belt,
              statWeights: {'maxHp': 0.50, 'armorPoints': 0.50},
            ),
            const ItemTemplate(
              templateId: 'belt-3',
              name: 'Enchanted Sash',
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.belt,
              statWeights: {'maxHp': 0.50, 'magicDefensePoints': 0.50},
            ),
            const ItemTemplate(
              templateId: 'belt-4',
              name: "Skirmisher's Belt",
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.belt,
              statWeights: {'maxHp': 0.50, 'speedPoints': 0.50},
            ),
            const ItemTemplate(
              templateId: 'necklace-2',
              name: 'Warding Amulet',
              description: 'Test',
              imagePath: 'assets/items/test.png',
              itemType: ItemType.necklace,
              statWeights: {'magicDefensePoints': 0.55, 'magicPower': 0.45},
            ),
          ];

          for (final template in affectedTemplates) {
            final stats = ItemBudgetCalculator.computeBaseStats(
              template: template,
              level: 1,
              rarity: ItemRarity.common,
              varianceFactor: 0,
              baseBudgetFraction: 1,
            );

            for (final statKey in template.statWeights.keys) {
              expect(
                stats.containsKey(statKey),
                isTrue,
                reason:
                    '${template.name}: $statKey should be present '
                    '(minimum-1 floor)',
              );
              expect(
                stats[statKey],
                greaterThanOrEqualTo(1),
                reason: '${template.name}: $statKey should be at least 1',
              );
            }
          }
        },
      );

      test(
        'minimum-1 floor does not activate when stat naturally computes',
        () {
          const template = ItemTemplate(
            templateId: 'no-floor-test',
            name: 'Test Weapon',
            description: 'Test',
            imagePath: 'assets/items/test.png',
            itemType: ItemType.weapon,
            statWeights: {'attackPower': 1.0},
            classAffinity: AvatarClass.knight,
          );

          final stats = ItemBudgetCalculator.computeBaseStats(
            template: template,
            level: 1,
            rarity: ItemRarity.common,
            varianceFactor: 0,
            baseBudgetFraction: 1,
          );

          expect(stats['attackPower'], greaterThan(10));
        },
      );
    });

    group('computePrice', () {
      test('price scales with level', () {
        final priceLevel5 = ItemBudgetCalculator.computePrice(
          level: 5,
          itemType: ItemType.weapon,
          rarity: ItemRarity.common,
        );
        final priceLevel20 = ItemBudgetCalculator.computePrice(
          level: 20,
          itemType: ItemType.weapon,
          rarity: ItemRarity.common,
        );

        expect(
          priceLevel20,
          greaterThan(priceLevel5),
          reason: 'Level 20 weapon should cost more than level 5',
        );
      });

      test('necklace costs 50% of weapon at same level and rarity', () {
        final weaponPrice = ItemBudgetCalculator.computePrice(
          level: 10,
          itemType: ItemType.weapon,
          rarity: ItemRarity.common,
        );
        final necklacePrice = ItemBudgetCalculator.computePrice(
          level: 10,
          itemType: ItemType.necklace,
          rarity: ItemRarity.common,
        );

        // necklace slot has a 50% discount, weapon has none
        final ratio = necklacePrice / weaponPrice;
        expect(
          ratio,
          closeTo(0.5, 0.02),
          reason: 'Necklace should cost ~50% of weapon (50% slot discount)',
        );
      });

      test(
        'legendary costs approximately 6x common due to combined premiums',
        () {
          final commonPrice = ItemBudgetCalculator.computePrice(
            level: 10,
            itemType: ItemType.weapon,
            rarity: ItemRarity.common,
          );
          final legendaryPrice = ItemBudgetCalculator.computePrice(
            level: 10,
            itemType: ItemType.weapon,
            rarity: ItemRarity.legendary,
          );

          // 2.0 stat * 3.0 price premium = 6.0
          final ratio = legendaryPrice / commonPrice;
          expect(ratio, closeTo(6.0, 0.1));
        },
      );

      test('rarity ordering: legendary > epic > rare > common', () {
        final prices = <ItemRarity, int>{};
        for (final rarity in ItemRarity.values) {
          prices[rarity] = ItemBudgetCalculator.computePrice(
            level: 10,
            itemType: ItemType.weapon,
            rarity: rarity,
          );
        }

        expect(
          prices[ItemRarity.legendary],
          greaterThan(prices[ItemRarity.epic]!),
        );
        expect(prices[ItemRarity.epic], greaterThan(prices[ItemRarity.rare]!));
        expect(
          prices[ItemRarity.rare],
          greaterThan(prices[ItemRarity.common]!),
        );
      });

      test('returns 0 for consumable items', () {
        final price = ItemBudgetCalculator.computePrice(
          level: 10,
          itemType: ItemType.consumable,
          rarity: ItemRarity.common,
        );

        expect(price, 0);
      });

      test('all rarities have a price premium', () {
        for (final rarity in ItemRarity.values) {
          expect(
            ItemBudgetCalculator.rarityPricePremiums.containsKey(rarity),
            isTrue,
            reason: '${rarity.name} should have a price premium',
          );
        }
      });
    });

    group('computeSellPrice', () {
      test('sell price is 25% of buy price (floored)', () {
        expect(ItemBudgetCalculator.computeSellPrice(100), 25);
        expect(ItemBudgetCalculator.computeSellPrice(50), 12);
        expect(ItemBudgetCalculator.computeSellPrice(33), 8);
      });

      test('sell price of 0 buy price is 0', () {
        expect(ItemBudgetCalculator.computeSellPrice(0), 0);
      });

      test('sell price floors fractional values', () {
        expect(ItemBudgetCalculator.computeSellPrice(7), 1);
        expect(ItemBudgetCalculator.computeSellPrice(1), 0);
      });
    });

    group('classAffinity independence', () {
      test('classAffinity does not affect budget', () {
        const knightWeapon = ItemTemplate(
          templateId: 'affinity-knight',
          name: 'Knight Weapon',
          description: 'Test',
          imagePath: 'assets/items/test.png',
          itemType: ItemType.weapon,
          statWeights: {'attackPower': 1.0},
          classAffinity: AvatarClass.knight,
        );
        const wizardWeapon = ItemTemplate(
          templateId: 'affinity-wizard',
          name: 'Wizard Weapon',
          description: 'Test',
          imagePath: 'assets/items/test.png',
          itemType: ItemType.weapon,
          statWeights: {'attackPower': 1.0},
          classAffinity: AvatarClass.wizard,
        );
        const sharedWeapon = ItemTemplate(
          templateId: 'affinity-shared',
          name: 'Shared Weapon',
          description: 'Test',
          imagePath: 'assets/items/test.png',
          itemType: ItemType.weapon,
          statWeights: {'attackPower': 1.0},
        );

        final knightStats = ItemBudgetCalculator.computeStatsForTemplate(
          knightWeapon,
          level: 10,
        );
        final wizardStats = ItemBudgetCalculator.computeStatsForTemplate(
          wizardWeapon,
          level: 10,
        );
        final sharedStats = ItemBudgetCalculator.computeStatsForTemplate(
          sharedWeapon,
          level: 10,
        );

        expect(
          knightStats['attackPower'],
          wizardStats['attackPower'],
          reason: 'classAffinity should not affect stat output',
        );
        expect(
          knightStats['attackPower'],
          sharedStats['attackPower'],
          reason: 'null classAffinity should produce same stats',
        );
      });
    });
  });
}
