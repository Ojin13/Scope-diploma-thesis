import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/avatar_class_base_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

void main() {
  group('AvatarClassBaseStats', () {
    test('all avatar classes have defined base stats', () {
      for (final avatarClass in AvatarClass.values) {
        final stats = AvatarClassBaseStats.forClass(avatarClass);
        expect(stats.attackPower, greaterThan(0), reason: '$avatarClass AP');
        expect(stats.maxHp, greaterThan(0), reason: '$avatarClass HP');
      }
    });

    test('knight has high attack power and armor points', () {
      final knight = AvatarClassBaseStats.forClass(AvatarClass.knight);
      expect(knight.attackPower, 9);
      expect(knight.magicPower, 3);
      expect(knight.armorPoints, 4);
      expect(knight.magicDefensePoints, 1);
      expect(knight.maxHp, 150);
      expect(knight.speedPoints, 0);
      expect(knight.luckPoints, 0);
      expect(
        knight.basePhysicalDr,
        BattleConstants.knightBasePhysicalDr,
      );
    });

    test('wizard has high magic power and magic defense points', () {
      final wizard = AvatarClassBaseStats.forClass(AvatarClass.wizard);
      expect(wizard.magicPower, 10);
      expect(wizard.attackPower, 3);
      expect(wizard.armorPoints, 1);
      expect(wizard.magicDefensePoints, 4);
      expect(wizard.maxHp, 100);
      expect(
        wizard.baseMagicDr,
        BattleConstants.wizardBaseMagicDr,
      );
      expect(
        wizard.magicDamageMultiplier,
        BattleConstants.wizardMagicDamageMultiplier,
      );
    });

    test('archer has highest attack power and some speed', () {
      final archer = AvatarClassBaseStats.forClass(AvatarClass.archer);
      expect(archer.attackPower, 10);
      expect(archer.armorPoints, 2);
      expect(archer.magicDefensePoints, 1);
      expect(archer.speedPoints, 1);
      expect(archer.luckPoints, 0);
      expect(archer.armorPenetration, BattleConstants.archerArmorPenetration);
      expect(
        archer.critDamageMultiplier,
        BattleConstants.archerCritDamageMultiplier,
      );
    });

    test('rogue has speed and luck bonuses', () {
      final rogue = AvatarClassBaseStats.forClass(AvatarClass.rogue);
      expect(rogue.armorPoints, 1);
      expect(rogue.magicDefensePoints, 1);
      expect(rogue.speedPoints, 1);
      expect(rogue.luckPoints, 2);
      expect(rogue.maxHp, 120);
      expect(
        rogue.baseDodgeChance,
        BattleConstants.rogueBaseDodgeChance,
      );
      expect(
        rogue.critDamageMultiplier,
        BattleConstants.rogueCritDamageMultiplier,
      );
    });

    test('class stat budgets are internally consistent', () {
      for (final avatarClass in AvatarClass.values) {
        final stats = AvatarClassBaseStats.forClass(avatarClass);
        final total =
            stats.attackPower +
            stats.magicPower +
            stats.armorPoints +
            stats.magicDefensePoints +
            stats.maxHp +
            stats.speedPoints +
            stats.luckPoints;
        expect(total, greaterThan(30), reason: '$avatarClass total budget');
      }
    });

    test('baseStatsByClass map contains all avatar classes', () {
      for (final avatarClass in AvatarClass.values) {
        expect(
          AvatarClassBaseStats.baseStatsByClass.containsKey(avatarClass),
          isTrue,
          reason: '$avatarClass should have an entry',
        );
      }
    });

    test('non-rogue/archer classes have zero baseDodgeChance', () {
      for (final avatarClass in AvatarClass.values) {
        if (avatarClass == AvatarClass.rogue ||
            avatarClass == AvatarClass.archer) {
          continue;
        }
        final stats = AvatarClassBaseStats.forClass(avatarClass);
        expect(
          stats.baseDodgeChance,
          0.0,
          reason: '$avatarClass should have no base dodge chance',
        );
      }
    });

    test('non-knight classes have zero basePhysicalDr', () {
      for (final avatarClass in AvatarClass.values) {
        if (avatarClass == AvatarClass.knight) continue;
        final stats = AvatarClassBaseStats.forClass(avatarClass);
        expect(
          stats.basePhysicalDr,
          0.0,
          reason: '$avatarClass should have no base physical DR',
        );
      }
    });

    test('non-archer classes have no armorPenetration', () {
      for (final avatarClass in AvatarClass.values) {
        if (avatarClass == AvatarClass.archer) continue;
        final stats = AvatarClassBaseStats.forClass(avatarClass);
        expect(
          stats.armorPenetration,
          0.0,
          reason: '$avatarClass should have no armor penetration',
        );
      }
    });

    test('non-wizard/knight classes have zero baseMagicDr', () {
      for (final avatarClass in AvatarClass.values) {
        if (avatarClass == AvatarClass.wizard ||
            avatarClass == AvatarClass.knight) {
          continue;
        }
        final stats = AvatarClassBaseStats.forClass(avatarClass);
        expect(
          stats.baseMagicDr,
          0.0,
          reason: '$avatarClass should have no base magic DR',
        );
      }
    });

    test('non-wizard classes use default magicDamageMultiplier', () {
      for (final avatarClass in AvatarClass.values) {
        if (avatarClass == AvatarClass.wizard) continue;
        final stats = AvatarClassBaseStats.forClass(avatarClass);
        expect(
          stats.magicDamageMultiplier,
          1.0,
          reason: '$avatarClass should use default magicDamageMultiplier',
        );
      }
    });

    test('non-archer/rogue classes use default critDamageMultiplier', () {
      for (final avatarClass in AvatarClass.values) {
        if (avatarClass == AvatarClass.archer ||
            avatarClass == AvatarClass.rogue) {
          continue;
        }
        final stats = AvatarClassBaseStats.forClass(avatarClass);
        expect(
          stats.critDamageMultiplier,
          BattleConstants.critDamageMultiplier,
          reason: '$avatarClass should use default crit damage multiplier',
        );
      }
    });
  });
}
