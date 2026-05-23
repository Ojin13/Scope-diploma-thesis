import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/class_combat_profile.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

void main() {
  group('ClassCombatProfile', () {
    test('defaultProfile has sensible defaults and no perks', () {
      const profile = ClassCombatProfile.defaultProfile;

      expect(profile.attackPower, greaterThan(0));
      expect(profile.magicPower, greaterThan(0));
      expect(profile.maxHp, greaterThan(0));
      expect(profile.basePhysicalDr, 0.0);
      expect(profile.baseMagicDr, 0.0);
      expect(profile.baseDodgeChance, 0.0);
      expect(profile.magicDamageMultiplier, 1.0);
      expect(profile.strengthToMagicRatio, 0.0);
    });

    test('every SoldierClassType has an entry in soldierProfiles', () {
      for (final classType in SoldierClassType.values) {
        expect(
          ClassCombatProfile.soldierProfiles.containsKey(classType),
          isTrue,
          reason: 'Missing soldierProfiles entry for $classType',
        );
      }
    });

    test('every MonsterClassType has an entry in monsterProfiles', () {
      for (final classType in MonsterClassType.values) {
        expect(
          ClassCombatProfile.monsterProfiles.containsKey(classType),
          isTrue,
          reason: 'Missing monsterProfiles entry for $classType',
        );
      }
    });

    test('all base stat values are positive and perk values are in range', () {
      void validateProfile(String label, ClassCombatProfile profile) {
        expect(
          profile.attackPower,
          greaterThan(0),
          reason: '$label attackPower',
        );
        expect(
          profile.magicPower,
          greaterThan(0),
          reason: '$label magicPower',
        );
        expect(profile.maxHp, greaterThan(0), reason: '$label maxHp');
        expect(
          profile.armorPoints,
          greaterThanOrEqualTo(0),
          reason: '$label armorPoints',
        );
        expect(
          profile.basePhysicalDr,
          inInclusiveRange(0.0, BattleConstants.maxPhysicalDr),
          reason: '$label basePhysicalDr out of range',
        );
        expect(
          profile.baseMagicDr,
          inInclusiveRange(0.0, BattleConstants.maxMagicDr),
          reason: '$label baseMagicDr out of range',
        );
        expect(
          profile.baseDodgeChance,
          inInclusiveRange(0.0, BattleConstants.maxDodgeChance),
          reason: '$label baseDodgeChance out of range',
        );
        expect(
          profile.magicDamageMultiplier,
          greaterThanOrEqualTo(1.0),
          reason: '$label magicDamageMultiplier below 1.0',
        );
      }

      for (final entry in ClassCombatProfile.soldierProfiles.entries) {
        validateProfile('soldier ${entry.key}', entry.value);
      }
      for (final entry in ClassCombatProfile.monsterProfiles.entries) {
        validateProfile('monster ${entry.key}', entry.value);
      }
    });

    test('toBaseline produces UnitBaseline with matching values', () {
      final profile =
          ClassCombatProfile.soldierProfiles[SoldierClassType.knight]!;
      final baseline = profile.toBaseline();

      expect(baseline.attackPower, profile.attackPower);
      expect(baseline.magicPower, profile.magicPower);
      expect(baseline.maxHp, profile.maxHp);
      expect(baseline.armorPoints, profile.armorPoints);
      expect(baseline.magicDefensePoints, profile.magicDefensePoints);
      expect(baseline.speedPoints, profile.speedPoints);
      expect(baseline.luckPoints, profile.luckPoints);
      expect(baseline.basePhysicalDr, profile.basePhysicalDr);
      expect(baseline.baseMagicDr, profile.baseMagicDr);
      expect(baseline.baseDodgeChance, profile.baseDodgeChance);
    });

    test('soldier knight matches avatar knight base stats', () {
      final soldier =
          ClassCombatProfile.soldierProfiles[SoldierClassType.knight]!;

      expect(soldier.attackPower, 9);
      expect(soldier.magicPower, 3);
      expect(soldier.armorPoints, 4);
      expect(soldier.magicDefensePoints, 1);
      expect(soldier.maxHp, 150);
      expect(
        soldier.basePhysicalDr,
        BattleConstants.soldierKnightBasePhysicalDr,
      );
    });

    test('soldier mage matches avatar wizard base stats', () {
      final soldier =
          ClassCombatProfile.soldierProfiles[SoldierClassType.mage]!;

      expect(soldier.attackPower, 3);
      expect(soldier.magicPower, 10);
      expect(soldier.armorPoints, 1);
      expect(soldier.magicDefensePoints, 4);
      expect(soldier.maxHp, 100);
      expect(soldier.baseMagicDr, BattleConstants.soldierMageBaseMagicDr);
      expect(
        soldier.magicDamageMultiplier,
        BattleConstants.soldierMageMagicDamageMultiplier,
      );
    });

    test('brawler monster matches soldier knight base stats', () {
      final brawler =
          ClassCombatProfile.monsterProfiles[MonsterClassType.brawler]!;
      final knight =
          ClassCombatProfile.soldierProfiles[SoldierClassType.knight]!;

      expect(brawler.attackPower, knight.attackPower);
      expect(brawler.magicPower, knight.magicPower);
      expect(brawler.armorPoints, knight.armorPoints);
      expect(brawler.maxHp, knight.maxHp);
    });

    test('flying monster baseDodgeChance matches flyingBaseDodgeChance', () {
      final profile =
          ClassCombatProfile.monsterProfiles[MonsterClassType.flying]!;
      expect(profile.baseDodgeChance, BattleConstants.flyingBaseDodgeChance);
      expect(
        profile.baseDodgeChance,
        lessThanOrEqualTo(BattleConstants.maxDodgeChance),
      );
    });
  });
}
