import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attribute_derived_preview.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';

class StatAllocationProjectionResult {
  const StatAllocationProjectionResult({
    required this.currentCombatSheet,
    required this.projectedCombatSheet,
    required this.derivedPreviews,
  });

  final CombatSheet currentCombatSheet;
  final CombatSheet projectedCombatSheet;
  final Map<IdentityAttributes, IdentityAttributeDerivedPreview>
  derivedPreviews;
}

@injectable
class StatAllocationProjectionService {
  const StatAllocationProjectionService(this._combatSheetService);

  final CombatSheetService _combatSheetService;

  StatAllocationProjectionResult build({
    required UnitBaseline baseline,
    required IdentityAttributesContainer persistedStats,
    required IdentityAttributesContainer pendingStats,
    required SkillDefinition basicAttackSkill,
  }) {
    final currentIdentityAttributes = _toIdentityAttributes(
      stats: persistedStats,
    );
    final projectedIdentityAttributes = _toIdentityAttributes(
      stats: IdentityAttributesContainer(
        armor: persistedStats.armor + pendingStats.armor,
        strength: persistedStats.strength + pendingStats.strength,
        intelligence: persistedStats.intelligence + pendingStats.intelligence,
        speed: persistedStats.speed + pendingStats.speed,
        luck: persistedStats.luck + pendingStats.luck,
        vitality: persistedStats.vitality + pendingStats.vitality,
      ),
    );

    final currentCombatSheet = _combatSheetService.derive(
      baseline: baseline,
      identityAttributes: currentIdentityAttributes,
    );
    final projectedCombatSheet = _combatSheetService.derive(
      baseline: baseline,
      identityAttributes: projectedIdentityAttributes,
    );

    final strengthToMagicRatio = baseline.strengthToMagicRatio;

    final basicDamage = basicAttackSkill.effects.whereType<DealDamage>().first;

    final derivedPreviews = _buildDerivedPreviews(
      currentCombatSheet: currentCombatSheet,
      projectedCombatSheet: projectedCombatSheet,
      damageType: basicDamage.damageType,
      damageMultiplier: basicDamage.multiplier,
      strengthToMagicRatio: strengthToMagicRatio,
    );

    return StatAllocationProjectionResult(
      currentCombatSheet: currentCombatSheet,
      projectedCombatSheet: projectedCombatSheet,
      derivedPreviews: derivedPreviews,
    );
  }

  BattleCombatStats _toIdentityAttributes({
    required IdentityAttributesContainer stats,
  }) {
    return BattleCombatStats(
      armor: stats.armor,
      strength: stats.strength,
      intelligence: stats.intelligence,
      speed: stats.speed,
      luck: stats.luck,
      vitality: stats.vitality,
    );
  }

  Map<IdentityAttributes, IdentityAttributeDerivedPreview>
  _buildDerivedPreviews({
    required CombatSheet currentCombatSheet,
    required CombatSheet projectedCombatSheet,
    required DamageType damageType,
    required double damageMultiplier,
    required double strengthToMagicRatio,
  }) {
    final currentPhysicalDr = currentCombatSheet.physicalDamageReduction;
    final projectedPhysicalDr = projectedCombatSheet.physicalDamageReduction;
    final currentMagicDr = currentCombatSheet.magicDamageReduction;
    final projectedMagicDr = projectedCombatSheet.magicDamageReduction;
    final currentNormalAttack = _normalAttackDamage(
      combatSheet: currentCombatSheet,
      damageType: damageType,
      damageMultiplier: damageMultiplier,
    );
    final projectedNormalAttack = _normalAttackDamage(
      combatSheet: projectedCombatSheet,
      damageType: damageType,
      damageMultiplier: damageMultiplier,
    );

    final normalAttackNote = damageType == DamageType.magical
        ? (strengthToMagicRatio > 0
              ? 'Normal ATK uses INT + STR'
              : 'Normal ATK uses INT')
        : null;

    return {
      IdentityAttributes.vitality: IdentityAttributeDerivedPreview(
        primaryCurrent: 'Max HP ${currentCombatSheet.maxHp}',
        primaryProjected: 'Max HP ${projectedCombatSheet.maxHp}',
      ),
      IdentityAttributes.luck: IdentityAttributeDerivedPreview(
        primaryCurrent: 'Crit ${_formatPercent(currentCombatSheet.critChance)}',
        primaryProjected:
            'Crit ${_formatPercent(projectedCombatSheet.critChance)}',
      ),
      IdentityAttributes.speed: IdentityAttributeDerivedPreview(
        primaryCurrent:
            'Dodge ${_formatPercent(currentCombatSheet.dodgeChance)}',
        primaryProjected:
            'Dodge ${_formatPercent(projectedCombatSheet.dodgeChance)}',
      ),
      IdentityAttributes.intelligence: IdentityAttributeDerivedPreview(
        primaryCurrent: 'Magic DEF ${currentCombatSheet.magicDefenseRating}',
        primaryProjected:
            'Magic DEF ${projectedCombatSheet.magicDefenseRating}',
        secondaryCurrent: 'Magic DR ${_formatPercent(currentMagicDr)}',
        secondaryProjected: 'Magic DR ${_formatPercent(projectedMagicDr)}',
      ),
      IdentityAttributes.strength: IdentityAttributeDerivedPreview(
        primaryCurrent: 'Normal ATK $currentNormalAttack',
        primaryProjected: 'Normal ATK $projectedNormalAttack',
        note: normalAttackNote,
      ),
      IdentityAttributes.armor: IdentityAttributeDerivedPreview(
        primaryCurrent: 'Armor ${currentCombatSheet.armorRating}',
        primaryProjected: 'Armor ${projectedCombatSheet.armorRating}',
        secondaryCurrent: 'Physical DR ${_formatPercent(currentPhysicalDr)}',
        secondaryProjected:
            'Physical DR ${_formatPercent(projectedPhysicalDr)}',
      ),
    };
  }

  int _normalAttackDamage({
    required CombatSheet combatSheet,
    required DamageType damageType,
    required double damageMultiplier,
  }) {
    final basePower = switch (damageType) {
      DamageType.physical => combatSheet.attackPower,
      DamageType.magical => combatSheet.magicPower,
    };
    return (basePower * damageMultiplier).round();
  }

  String _formatPercent(double fraction) {
    return '${(fraction * 100).toStringAsFixed(1)}%';
  }
}
