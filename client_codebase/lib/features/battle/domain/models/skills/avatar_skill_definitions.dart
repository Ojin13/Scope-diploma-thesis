part of '../skill_registry.dart';

// Avatar basic attacks (boss phase 1v1 auto-battle) Each avatar class has a single
// isBasicAttack: true skill. The boss-phase AutoBattleSimulator reads the damage type +
// multiplier from these via SkillRegistry.basicAttackForSkillIds(unit.skillIds).

const _avatarKnightBasicAttack = SkillDefinition(
  id: 'avatar_knight_basic_attack',
  name: 'Sword Strike',
  description: "The knight's reliable physical strike.",
  imagePath: '',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 1),
  ],
);

const _avatarWizardBasicAttack = SkillDefinition(
  id: 'avatar_wizard_basic_attack',
  name: 'Arcane Bolt',
  description: "The wizard's basic magical bolt.",
  imagePath: '',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 1),
  ],
);

const _avatarArcherBasicAttack = SkillDefinition(
  id: 'avatar_archer_basic_attack',
  name: 'Quick Shot',
  description: "The archer's rapid physical shot.",
  imagePath: '',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 1),
  ],
);

const _avatarRogueBasicAttack = SkillDefinition(
  id: 'avatar_rogue_basic_attack',
  name: 'Backstab',
  description: "The rogue's precise physical strike.",
  imagePath: '',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 1),
  ],
);
