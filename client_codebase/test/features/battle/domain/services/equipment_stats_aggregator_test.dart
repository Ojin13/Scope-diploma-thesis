import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/avatar_class_base_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/services/equipment_stats_aggregator.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

void main() {
  late EquipmentStatsAggregator aggregator;

  setUp(() {
    aggregator = EquipmentStatsAggregator();
  });

  EquippedItem createEquippedItem({
    String id = 'item-1',
    EquipmentSlot slot = EquipmentSlot.weapon,
    Map<GameStatKey, int> baseStats = const {},
  }) {
    return EquippedItem(
      id: id,
      slot: slot,
      itemInstance: ItemInstance(
        id: 'inst-$id',
        name: 'Test Item',
        description: 'A test item',
        imagePath: 'assets/items/test.png',
        itemType: ItemType.weapon,
        baseStats: baseStats,

        bonusStats: const {},
        itemLevel: 1,
        rarity: ItemRarity.common,
        buyPrice: 100,
        isDeleted: false,
      ),
      isDeleted: false,
    );
  }

  group('aggregate', () {
    test('returns class base stats when loadout is empty', () {
      final baseline = aggregator.aggregate(
        avatarClass: AvatarClass.knight,
        equippedItems: [],
      );

      final knightBase = AvatarClassBaseStats.forClass(AvatarClass.knight);
      expect(baseline.attackPower, knightBase.attackPower);
      expect(baseline.magicPower, knightBase.magicPower);
      expect(baseline.armorPoints, knightBase.armorPoints);
      expect(baseline.magicDefensePoints, knightBase.magicDefensePoints);
      expect(baseline.maxHp, knightBase.maxHp);
      expect(baseline.speedPoints, knightBase.speedPoints);
      expect(baseline.luckPoints, knightBase.luckPoints);
    });

    test('sums equipment stats onto class base', () {
      final weapon = createEquippedItem(
        id: 'weapon',
        baseStats: {GameStatKey.attackPower: 10, GameStatKey.magicPower: 5},
      );
      final armor = createEquippedItem(
        id: 'armor',
        slot: EquipmentSlot.armor,
        baseStats: {GameStatKey.armorPoints: 12, GameStatKey.maxHp: 20},
      );

      final baseline = aggregator.aggregate(
        avatarClass: AvatarClass.knight,
        equippedItems: [weapon, armor],
      );

      final knightBase = AvatarClassBaseStats.forClass(AvatarClass.knight);
      expect(baseline.attackPower, knightBase.attackPower + 10);
      expect(baseline.magicPower, knightBase.magicPower + 5);
      expect(baseline.armorPoints, knightBase.armorPoints + 12);
      expect(baseline.maxHp, knightBase.maxHp + 20);
    });

    test('aggregates speed and luck points', () {
      final shoes = createEquippedItem(
        id: 'shoes',
        slot: EquipmentSlot.shoes,
        baseStats: {GameStatKey.speedPoints: 5},
      );
      final ring = createEquippedItem(
        id: 'ring',
        slot: EquipmentSlot.ring,
        baseStats: {GameStatKey.luckPoints: 3},
      );

      final baseline = aggregator.aggregate(
        avatarClass: AvatarClass.rogue,
        equippedItems: [shoes, ring],
      );

      final rogueBase = AvatarClassBaseStats.forClass(AvatarClass.rogue);
      expect(baseline.speedPoints, rogueBase.speedPoints + 5);
      expect(baseline.luckPoints, rogueBase.luckPoints + 3);
    });

    test('uses correct class base for each avatar class', () {
      for (final avatarClass in AvatarClass.values) {
        final baseline = aggregator.aggregate(
          avatarClass: avatarClass,
          equippedItems: [],
        );

        final classBase = AvatarClassBaseStats.forClass(avatarClass);
        expect(
          baseline.attackPower,
          classBase.attackPower,
          reason: '$avatarClass attackPower mismatch',
        );
        expect(
          baseline.maxHp,
          classBase.maxHp,
          reason: '$avatarClass maxHp mismatch',
        );
      }
    });

    test('sums all stat keys from a single item', () {
      final fullItem = createEquippedItem(
        baseStats: {
          GameStatKey.attackPower: 5,
          GameStatKey.magicPower: 5,
          GameStatKey.armorPoints: 5,
          GameStatKey.magicDefensePoints: 5,
          GameStatKey.maxHp: 10,
          GameStatKey.speedPoints: 2,
          GameStatKey.luckPoints: 2,
        },
      );

      final baseline = aggregator.aggregate(
        avatarClass: AvatarClass.knight,
        equippedItems: [fullItem],
      );

      final knightBase = AvatarClassBaseStats.forClass(AvatarClass.knight);
      expect(baseline.attackPower, knightBase.attackPower + 5);
      expect(baseline.magicPower, knightBase.magicPower + 5);
      expect(baseline.armorPoints, knightBase.armorPoints + 5);
      expect(baseline.magicDefensePoints, knightBase.magicDefensePoints + 5);
      expect(baseline.maxHp, knightBase.maxHp + 10);
      expect(baseline.speedPoints, knightBase.speedPoints + 2);
      expect(baseline.luckPoints, knightBase.luckPoints + 2);
    });

    test('handles items with no stat influence', () {
      final emptyItem = createEquippedItem(baseStats: {});

      final baseline = aggregator.aggregate(
        avatarClass: AvatarClass.wizard,
        equippedItems: [emptyItem],
      );

      final wizardBase = AvatarClassBaseStats.forClass(AvatarClass.wizard);
      expect(baseline.attackPower, wizardBase.attackPower);
      expect(baseline.magicPower, wizardBase.magicPower);
    });

    test('passes through knight class perk (basePhysicalDr)', () {
      final baseline = aggregator.aggregate(
        avatarClass: AvatarClass.knight,
        equippedItems: [],
      );

      expect(
        baseline.basePhysicalDr,
        BattleConstants.knightBasePhysicalDr,
      );
    });

    test(
      'passes through archer class perks (armorPenetration, critDamage)',
      () {
        final baseline = aggregator.aggregate(
          avatarClass: AvatarClass.archer,
          equippedItems: [],
        );

        expect(
          baseline.armorPenetration,
          BattleConstants.archerArmorPenetration,
        );
        expect(
          baseline.critDamageMultiplier,
          BattleConstants.archerCritDamageMultiplier,
        );
      },
    );

    test(
      'passes through rogue class perks (baseDodgeChance, critDamage)',
      () {
        final baseline = aggregator.aggregate(
          avatarClass: AvatarClass.rogue,
          equippedItems: [],
        );

        expect(
          baseline.baseDodgeChance,
          BattleConstants.rogueBaseDodgeChance,
        );
        expect(
          baseline.critDamageMultiplier,
          BattleConstants.rogueCritDamageMultiplier,
        );
      },
    );

    test(
      'passes through wizard class perks (baseMagicDr, magicDamageMultiplier)',
      () {
        final baseline = aggregator.aggregate(
          avatarClass: AvatarClass.wizard,
          equippedItems: [],
        );

        expect(
          baseline.baseMagicDr,
          BattleConstants.wizardBaseMagicDr,
        );
        expect(
          baseline.magicDamageMultiplier,
          BattleConstants.wizardMagicDamageMultiplier,
        );
      },
    );

    test('non-perk classes use default perk values', () {
      final baseline = aggregator.aggregate(
        avatarClass: AvatarClass.archer,
        equippedItems: [],
      );

      expect(
        baseline.baseDodgeChance,
        BattleConstants.archerBaseDodgeChance,
      );
      expect(baseline.basePhysicalDr, 0.0);
      expect(baseline.baseMagicDr, 0.0);
      expect(baseline.magicDamageMultiplier, 1.0);
    });
  });
}
