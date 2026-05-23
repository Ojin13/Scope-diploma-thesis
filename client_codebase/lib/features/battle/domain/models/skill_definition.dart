import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_delivery_mode.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';

// Data-driven skill definition. Each skill is a composition of SkillEffects with targeting
// and cost rules. Both basic attacks and active skills are represented as SkillDefinition
// instances - basic attacks simply have no charge cost.
class SkillDefinition {
  const SkillDefinition({
    required this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.targetScope,
    required this.effects,
    String? detailedDescription,
    this.chargeCost = 0,
    this.cooldownTurns = 0,
    this.isBasicAttack = false,
  }) : _detailedDescription = detailedDescription;

  final String id;

  final String name;

  final String description;

  final String? _detailedDescription;

  // Long-form, flavorful description shown in the skill detail sheet. Should describe damage
  // type, targeting, and side effects in plain language - no formulas, multipliers, or raw
  // numbers. Falls back to description when no detailed text is provided.
  String get detailedDescription => _detailedDescription ?? description;

  // Path to the local skill icon image asset.
  final String imagePath;

  final TargetScope targetScope;

  final int chargeCost;

  final int cooldownTurns;

  final List<SkillEffect> effects;

  // Whether this skill is the caster's class basic attack - the free 0-cost action they fall
  // back to when no skill is selected. Exactly one skill per class/monster-type should be
  // tagged.
  final bool isBasicAttack;

  // Whether this skill costs charges to use.
  bool get costsCharges => chargeCost > 0;

  // Whether this skill has a cooldown after cast.
  bool get hasCooldown => cooldownTurns > 0;

  // Whether the skill targets exactly one unit (vs. self or a group). Used by the AI to decide
  // whether to score each candidate target separately and by choreography to pick single- vs.
  // multi-hit animations.
  bool get isSingleTarget =>
      targetScope == TargetScope.singleFrontOnly ||
      targetScope == TargetScope.singleAny ||
      targetScope == TargetScope.singleAlly;
}

sealed class SkillEffect {
  const SkillEffect();
}

class DealDamage extends SkillEffect {
  const DealDamage({
    required this.damageType,
    required this.multiplier,
  });

  // Whether damage is physical (scaled by damage stat, reduced by armor) or magical (scaled by
  // intelligence, reduced by magic defense).
  final DamageType damageType;

  final double multiplier;
}

class ApplyHeal extends SkillEffect {
  const ApplyHeal({
    required this.scalingStat,
    required this.multiplier,
    required this.maxHpCapPercent,
    this.healsCaster = false,
  });

  final StatType scalingStat;

  final double multiplier;

  final double maxHpCapPercent;

  // When true, the heal is applied to the caster instead of the resolved targets. Used for
  // life-drain skills that deal damage to an enemy but heal the caster (e.g., Soul Siphon).
  final bool healsCaster;
}

class ApplyStatus extends SkillEffect {
  const ApplyStatus({
    required this.effectId,
    required this.category,
    required this.duration,
    required this.modType,
    required this.magnitude,
    this.statTarget,
    this.chance = 1.0,
    this.deliveryMode = EffectDeliveryMode.projectile,
    this.visualHint = EffectVisualHint.general,
  });

  final String effectId;

  final EffectCategory category;

  final int duration;

  final StatType? statTarget;

  final ModifierType modType;

  final double magnitude;

  final double chance;

  final EffectDeliveryMode deliveryMode;

  final EffectVisualHint visualHint;
}

class ForceTarget extends SkillEffect {
  const ForceTarget({required this.duration});

  final int duration;
}

class RemoveStatus extends SkillEffect {
  const RemoveStatus({required this.targetCategory, this.count});

  final EffectCategory targetCategory;

  final int? count;
}

class ForcePositionSwap extends SkillEffect {
  const ForcePositionSwap();
}
