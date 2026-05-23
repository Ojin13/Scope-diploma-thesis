import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/battle/domain/services/stat_allocation_projection_service.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';

const _knightBaseline = UnitBaseline(
  attackPower: 9,
  magicPower: 3,
  armorPoints: 2,
  magicDefensePoints: 1,
  maxHp: 120,
  speedPoints: 0,
  luckPoints: 0,
  baseDodgeChance: 0,
  basePhysicalDr: 0,
  baseMagicDr: 0,
  armorPenetration: 0,
  critDamageMultiplier: 1.5,
  magicDamageMultiplier: 1,
);

void main() {
  late StatAllocationProjectionService service;

  setUp(() {
    service = StatAllocationProjectionService(CombatSheetService());
  });

  String formatPercent(double ratio) {
    return '${(ratio * 100).toStringAsFixed(1)}%';
  }

  double physicalDr(int armorRating) {
    return armorRating / (armorRating + BattleConstants.defenseK);
  }

  double magicDr(int magicDefenseRating) {
    return magicDefenseRating / (magicDefenseRating + BattleConstants.defenseK);
  }

  group('StatAllocationProjectionService', () {
    test(
      'vitality preview shows battle-derived max HP current and projected',
      () {
        final result = service.build(
          baseline: _knightBaseline,
          persistedStats: const IdentityAttributesContainer(
            armor: 50,
            strength: 50,
            intelligence: 50,
            speed: 50,
            luck: 50,
            vitality: 50,
          ),
          pendingStats: const IdentityAttributesContainer(
            armor: 0,
            strength: 0,
            intelligence: 0,
            speed: 0,
            luck: 0,
            vitality: 5,
          ),
          basicAttackSkill:
              SkillRegistry.avatarBasicAttackByClass[AvatarClass.knight]!,
        );

        final preview = result.derivedPreviews[IdentityAttributes.vitality]!;
        expect(
          preview.primaryCurrent,
          'Max HP ${result.currentCombatSheet.maxHp}',
        );
        expect(
          preview.primaryProjected,
          'Max HP ${result.projectedCombatSheet.maxHp}',
        );
        expect(
          result.projectedCombatSheet.maxHp,
          greaterThan(result.currentCombatSheet.maxHp),
        );
      },
    );

    test('luck preview shows crit change with one-decimal precision', () {
      final result = service.build(
        baseline: _knightBaseline,
        persistedStats: const IdentityAttributesContainer(
          armor: 40,
          strength: 40,
          intelligence: 40,
          speed: 40,
          luck: 40,
          vitality: 40,
        ),
        pendingStats: const IdentityAttributesContainer(
          armor: 0,
          strength: 0,
          intelligence: 0,
          speed: 0,
          luck: 7,
          vitality: 0,
        ),
        basicAttackSkill:
            SkillRegistry.avatarBasicAttackByClass[AvatarClass.knight]!,
      );

      final preview = result.derivedPreviews[IdentityAttributes.luck]!;
      expect(
        preview.primaryCurrent,
        'Crit ${formatPercent(result.currentCombatSheet.critChance)}',
      );
      expect(
        preview.primaryProjected,
        'Crit ${formatPercent(result.projectedCombatSheet.critChance)}',
      );
    });

    test('speed preview shows dodge change with one-decimal precision', () {
      final result = service.build(
        baseline: _knightBaseline,
        persistedStats: const IdentityAttributesContainer(
          armor: 30,
          strength: 30,
          intelligence: 30,
          speed: 30,
          luck: 30,
          vitality: 30,
        ),
        pendingStats: const IdentityAttributesContainer(
          armor: 0,
          strength: 0,
          intelligence: 0,
          speed: 10,
          luck: 0,
          vitality: 0,
        ),
        basicAttackSkill:
            SkillRegistry.avatarBasicAttackByClass[AvatarClass.knight]!,
      );

      final preview = result.derivedPreviews[IdentityAttributes.speed]!;
      expect(
        preview.primaryCurrent,
        'Dodge ${formatPercent(result.currentCombatSheet.dodgeChance)}',
      );
      expect(
        preview.primaryProjected,
        'Dodge ${formatPercent(result.projectedCombatSheet.dodgeChance)}',
      );
    });

    test('armor preview shows armor rating and physical DR percent', () {
      final result = service.build(
        baseline: _knightBaseline,
        persistedStats: const IdentityAttributesContainer(
          armor: 55,
          strength: 45,
          intelligence: 45,
          speed: 45,
          luck: 45,
          vitality: 45,
        ),
        pendingStats: const IdentityAttributesContainer(
          armor: 8,
          strength: 0,
          intelligence: 0,
          speed: 0,
          luck: 0,
          vitality: 0,
        ),
        basicAttackSkill:
            SkillRegistry.avatarBasicAttackByClass[AvatarClass.knight]!,
      );

      final preview = result.derivedPreviews[IdentityAttributes.armor]!;
      final currentDr = physicalDr(result.currentCombatSheet.armorRating);
      final projectedDr = physicalDr(result.projectedCombatSheet.armorRating);

      expect(
        preview.primaryCurrent,
        'Armor ${result.currentCombatSheet.armorRating}',
      );
      expect(
        preview.primaryProjected,
        'Armor ${result.projectedCombatSheet.armorRating}',
      );
      expect(
        preview.secondaryCurrent,
        'Physical DR ${formatPercent(currentDr)}',
      );
      expect(
        preview.secondaryProjected,
        'Physical DR ${formatPercent(projectedDr)}',
      );
    });

    test('intelligence preview shows Magic DEF and Magic DR percent', () {
      final result = service.build(
        baseline: _knightBaseline,
        persistedStats: const IdentityAttributesContainer(
          armor: 50,
          strength: 50,
          intelligence: 50,
          speed: 50,
          luck: 50,
          vitality: 50,
        ),
        pendingStats: const IdentityAttributesContainer(
          armor: 0,
          strength: 0,
          intelligence: 6,
          speed: 0,
          luck: 0,
          vitality: 0,
        ),
        basicAttackSkill:
            SkillRegistry.avatarBasicAttackByClass[AvatarClass.knight]!,
      );

      final preview = result.derivedPreviews[IdentityAttributes.intelligence]!;
      final currentMagicDr = magicDr(
        result.currentCombatSheet.magicDefenseRating,
      );
      final projectedMagicDr = magicDr(
        result.projectedCombatSheet.magicDefenseRating,
      );

      expect(
        preview.primaryCurrent,
        'Magic DEF ${result.currentCombatSheet.magicDefenseRating}',
      );
      expect(
        preview.primaryProjected,
        'Magic DEF ${result.projectedCombatSheet.magicDefenseRating}',
      );
      expect(
        preview.secondaryCurrent,
        'Magic DR ${formatPercent(currentMagicDr)}',
      );
      expect(
        preview.secondaryProjected,
        'Magic DR ${formatPercent(projectedMagicDr)}',
      );
    });

    test('strength preview uses AP for knight and MP+note for mage', () {
      const persistedStats = IdentityAttributesContainer(
        armor: 45,
        strength: 45,
        intelligence: 45,
        speed: 45,
        luck: 45,
        vitality: 45,
      );
      const pendingStats = IdentityAttributesContainer(
        armor: 0,
        strength: 5,
        intelligence: 0,
        speed: 0,
        luck: 0,
        vitality: 0,
      );

      final knightResult = service.build(
        baseline: _knightBaseline,
        persistedStats: persistedStats,
        pendingStats: pendingStats,
        basicAttackSkill:
            SkillRegistry.avatarBasicAttackByClass[AvatarClass.knight]!,
      );
      final knightPreview =
          knightResult.derivedPreviews[IdentityAttributes.strength]!;
      expect(
        knightPreview.primaryCurrent,
        'Normal ATK ${knightResult.currentCombatSheet.attackPower}',
      );
      expect(
        knightPreview.primaryProjected,
        'Normal ATK ${knightResult.projectedCombatSheet.attackPower}',
      );
      expect(knightPreview.note, isNull);

      final mageResult = service.build(
        baseline: _knightBaseline,
        persistedStats: persistedStats,
        pendingStats: pendingStats,
        basicAttackSkill:
            SkillRegistry.avatarBasicAttackByClass[AvatarClass.wizard]!,
      );
      final magePreview =
          mageResult.derivedPreviews[IdentityAttributes.strength]!;
      expect(
        magePreview.primaryCurrent,
        'Normal ATK ${mageResult.currentCombatSheet.magicPower}',
      );
      expect(
        magePreview.primaryProjected,
        'Normal ATK ${mageResult.projectedCombatSheet.magicPower}',
      );
      expect(magePreview.note, 'Normal ATK uses INT');
    });

    test('avatarBaseline is forwarded to CombatSheetService', () {
      const baseline = UnitBaseline(
        attackPower: 80,
        magicPower: 40,
        armorPoints: 10,
        magicDefensePoints: 30,
        maxHp: 500,
        speedPoints: 5,
        luckPoints: 3,
        baseDodgeChance: 0,
        basePhysicalDr: 0,
        baseMagicDr: 0,
        armorPenetration: 0,
        critDamageMultiplier: 1.5,
        magicDamageMultiplier: 1,
      );

      final withBaseline = service.build(
        baseline: baseline,
        persistedStats: const IdentityAttributesContainer(
          armor: 50,
          strength: 50,
          intelligence: 50,
          speed: 50,
          luck: 50,
          vitality: 50,
        ),
        pendingStats: const IdentityAttributesContainer(
          armor: 5,
          strength: 0,
          intelligence: 0,
          speed: 0,
          luck: 0,
          vitality: 0,
        ),
        basicAttackSkill:
            SkillRegistry.avatarBasicAttackByClass[AvatarClass.knight]!,
      );

      final withoutBaseline = service.build(
        baseline: _knightBaseline,
        persistedStats: const IdentityAttributesContainer(
          armor: 50,
          strength: 50,
          intelligence: 50,
          speed: 50,
          luck: 50,
          vitality: 50,
        ),
        pendingStats: const IdentityAttributesContainer(
          armor: 5,
          strength: 0,
          intelligence: 0,
          speed: 0,
          luck: 0,
          vitality: 0,
        ),
        basicAttackSkill:
            SkillRegistry.avatarBasicAttackByClass[AvatarClass.knight]!,
      );

      expect(
        withBaseline.currentCombatSheet.armorRating,
        isNot(withoutBaseline.currentCombatSheet.armorRating),
      );
      expect(
        withBaseline.projectedCombatSheet.armorRating,
        greaterThan(withBaseline.currentCombatSheet.armorRating),
      );
    });

    test(
      'strength preview note shows hybrid blend for magic-primary class',
      () {
        const hybridBaseline = UnitBaseline(
          attackPower: 9,
          magicPower: 3,
          armorPoints: 2,
          magicDefensePoints: 1,
          maxHp: 120,
          speedPoints: 0,
          luckPoints: 0,
          baseDodgeChance: 0,
          basePhysicalDr: 0,
          baseMagicDr: 0,
          armorPenetration: 0,
          critDamageMultiplier: 1.5,
          magicDamageMultiplier: 1,
          strengthToMagicRatio: 0.2,
        );

        final result = service.build(
          baseline: hybridBaseline,
          persistedStats: const IdentityAttributesContainer(
            armor: 45,
            strength: 45,
            intelligence: 45,
            speed: 45,
            luck: 45,
            vitality: 45,
          ),
          pendingStats: const IdentityAttributesContainer(
            armor: 0,
            strength: 5,
            intelligence: 0,
            speed: 0,
            luck: 0,
            vitality: 0,
          ),
          basicAttackSkill:
              SkillRegistry.avatarBasicAttackByClass[AvatarClass.wizard]!,
        );

        final preview = result.derivedPreviews[IdentityAttributes.strength]!;
        expect(preview.note, 'Normal ATK uses INT + STR');
      },
    );

    test(
      'strength allocation increases projected magic power for hybrid class',
      () {
        const hybridBaseline = UnitBaseline(
          attackPower: 9,
          magicPower: 3,
          armorPoints: 2,
          magicDefensePoints: 1,
          maxHp: 120,
          speedPoints: 0,
          luckPoints: 0,
          baseDodgeChance: 0,
          basePhysicalDr: 0,
          baseMagicDr: 0,
          armorPenetration: 0,
          critDamageMultiplier: 1.5,
          magicDamageMultiplier: 1,
          strengthToMagicRatio: 0.2,
        );

        final result = service.build(
          baseline: hybridBaseline,
          persistedStats: const IdentityAttributesContainer(
            armor: 45,
            strength: 45,
            intelligence: 45,
            speed: 45,
            luck: 45,
            vitality: 45,
          ),
          pendingStats: const IdentityAttributesContainer(
            armor: 0,
            strength: 10,
            intelligence: 0,
            speed: 0,
            luck: 0,
            vitality: 0,
          ),
          basicAttackSkill:
              SkillRegistry.avatarBasicAttackByClass[AvatarClass.wizard]!,
        );

        expect(
          result.projectedCombatSheet.magicPower,
          greaterThan(result.currentCombatSheet.magicPower),
        );
      },
    );

    test(
      'non-hybrid magical class shows "Normal ATK uses INT" without STR',
      () {
        final result = service.build(
          baseline: _knightBaseline,
          persistedStats: const IdentityAttributesContainer(
            armor: 45,
            strength: 45,
            intelligence: 45,
            speed: 45,
            luck: 45,
            vitality: 45,
          ),
          pendingStats: const IdentityAttributesContainer(
            armor: 0,
            strength: 5,
            intelligence: 0,
            speed: 0,
            luck: 0,
            vitality: 0,
          ),
          basicAttackSkill:
              SkillRegistry.avatarBasicAttackByClass[AvatarClass.wizard]!,
        );

        final preview = result.derivedPreviews[IdentityAttributes.strength]!;
        expect(preview.note, 'Normal ATK uses INT');
      },
    );
  });
}
