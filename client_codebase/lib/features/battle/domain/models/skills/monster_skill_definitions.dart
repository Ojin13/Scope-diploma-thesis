part of '../skill_registry.dart';

const _monsterBaseBrawlerStrike = SkillDefinition(
  id: 'monster_base_brawler_strike',
  name: 'Savage Strike',
  description: 'A brutal frontline strike.',
  detailedDescription:
      'A wild, unrelenting physical strike aimed at whoever stands at '
      'the front of the enemy formation. Deals standard physical '
      "damage - the brawler's simplest, most reliable attack.",
  imagePath: 'lib/app/assets/images/skills/monster_physical.png',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 1),
  ],
);

const _monsterBaseMagicalBeastVoidBolt = SkillDefinition(
  id: 'monster_base_magical_beast_void_bolt',
  name: 'Void Bolt',
  description: 'A dark magic projectile that can hit any enemy.',
  detailedDescription:
      'Spit a crackling bolt of void energy at any single enemy, front '
      'or back. Deals standard magical damage and ignores formation '
      'position entirely.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.singleAny,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 1),
  ],
);

const _monsterBaseFlyingSwoop = SkillDefinition(
  id: 'monster_base_flying_swoop',
  name: 'Swoop Swipe',
  description: 'A fast aerial strike that can reach any enemy.',
  detailedDescription:
      'Dive in from above and rake any enemy with claws or talons. '
      'Deals slightly less physical damage than a grounded strike, but '
      'reaches the back row freely.',
  imagePath: 'lib/app/assets/images/skills/monster_physical.png',
  targetScope: TargetScope.singleAny,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 0.8),
  ],
);

const _monsterBaseShamanHexStrike = SkillDefinition(
  id: 'monster_base_shaman_hex_strike',
  name: 'Hex Strike',
  description: 'A cursed frontline strike.',
  detailedDescription:
      'A weak melee strike laced with dark magic, aimed at the enemy '
      'in front. Deals reduced physical damage compared to a normal '
      'attack - the shaman is no brawler.',
  imagePath: 'lib/app/assets/images/skills/monster_physical.png',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 0.6),
  ],
);

const _monsterCrushingBlow = SkillDefinition(
  id: 'monster_crushing_blow',
  name: 'Crushing Blow',
  description: 'A devastating heavy hit.',
  detailedDescription:
      'A massive overhead strike aimed at the frontline enemy. Deals '
      'heavy physical damage capable of one-shotting fragile targets.',
  imagePath: 'lib/app/assets/images/skills/monster_physical.png',
  targetScope: TargetScope.singleFrontOnly,
  cooldownTurns: 3,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 1.4),
  ],
);

const _monsterDarkBurst = SkillDefinition(
  id: 'monster_dark_burst',
  name: 'Dark Burst',
  description: 'A wave of dark energy that hits all enemies.',
  detailedDescription:
      'Release a sweeping wave of dark magic that washes over the '
      'entire enemy party, dealing modest magical damage to every foe '
      'at once.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.allEnemies,
  cooldownTurns: 3,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 0.7),
  ],
);

const _monsterShadowDive = SkillDefinition(
  id: 'monster_shadow_dive',
  name: 'Shadow Dive',
  description: 'Dive through shadows to wound and slow a target.',
  detailedDescription:
      'Slip into the shadows and re-emerge behind any enemy, slashing '
      'them with physical damage and leaving them sluggish for a brief '
      'time.',
  imagePath: 'lib/app/assets/images/skills/monster_physical.png',
  targetScope: TargetScope.singleAny,
  cooldownTurns: 2,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 1.05),
    ApplyStatus(
      effectId: 'shadow_dive_slow',
      category: EffectCategory.debuff,
      duration: 1,
      statTarget: StatType.speed,
      modType: ModifierType.percent,
      magnitude: -0.2,
      deliveryMode: EffectDeliveryMode.onHit,
    ),
  ],
);

const _monsterCorrosiveVenom = SkillDefinition(
  id: 'monster_corrosive_venom',
  name: 'Corrosive Venom',
  description: 'Corrosive venom that damages and weakens armor.',
  detailedDescription:
      'Spit a stream of acidic venom at any enemy. Deals magical damage '
      "and eats away at the target's armor, weakening their defenses "
      'for a couple of rounds.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.singleAny,
  cooldownTurns: 2,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 0.9),
    ApplyStatus(
      effectId: 'corrosive_venom',
      category: EffectCategory.debuff,
      duration: 2,
      statTarget: StatType.armor,
      modType: ModifierType.percent,
      magnitude: -0.25,
      deliveryMode: EffectDeliveryMode.onHit,
    ),
  ],
);

const _monsterDarkMend = SkillDefinition(
  id: 'monster_dark_mend',
  name: 'Dark Mend',
  description: 'Dark restorative magic that heals an ally.',
  detailedDescription:
      'Channel twisted restorative magic into a wounded ally, knitting '
      'their wounds back together with dark energy.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.singleAlly,
  cooldownTurns: 2,
  effects: [
    ApplyHeal(
      scalingStat: StatType.intelligence,
      multiplier: 0.9,
      maxHpCapPercent: 0.35,
    ),
  ],
);

const _monsterSoulSiphon = SkillDefinition(
  id: 'monster_soul_siphon',
  name: 'Soul Siphon',
  description: 'Drain life from an enemy to restore your own.',
  detailedDescription:
      'Sink ethereal tendrils into any enemy, dealing magical damage '
      'and siphoning a portion of the harm done back into the caster '
      'as healing.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.singleAny,
  cooldownTurns: 2,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 1.1),
    ApplyHeal(
      scalingStat: StatType.intelligence,
      multiplier: 0.5,
      maxHpCapPercent: 0.2,
      healsCaster: true,
    ),
  ],
);

const _monsterRendingClaw = SkillDefinition(
  id: 'monster_rending_claw',
  name: 'Rending Claw',
  description: 'A vicious claw strike that can hit any enemy.',
  detailedDescription:
      'Lash out with rending claws at any enemy on the field, front or '
      'back. Deals heavy physical damage with no extra side effects - '
      'just raw, focused harm.',
  imagePath: 'lib/app/assets/images/skills/monster_physical.png',
  targetScope: TargetScope.singleAny,
  cooldownTurns: 2,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 1.3),
  ],
);

const _monsterFrostNova = SkillDefinition(
  id: 'monster_frost_nova',
  name: 'Frost Nova',
  description: 'An icy blast that damages and slows all enemies.',
  detailedDescription:
      'Detonate a frigid blast of ice that washes over the entire '
      'enemy party. Deals magical damage to all foes and chills them, '
      'sharply reducing their speed for the next few rounds.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.allEnemies,
  cooldownTurns: 3,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 0.5),
    ApplyStatus(
      effectId: 'frost_nova_slow',
      category: EffectCategory.debuff,
      duration: 2,
      statTarget: StatType.speed,
      modType: ModifierType.percent,
      magnitude: -0.3,
      deliveryMode: EffectDeliveryMode.onHit,
    ),
  ],
);

const _monsterVenomCloud = SkillDefinition(
  id: 'monster_venom_cloud',
  name: 'Venom Cloud',
  description: 'Release a toxic cloud that poisons and weakens armor.',
  detailedDescription:
      'Belch out a churning cloud of toxic vapor that engulfs the '
      'entire enemy party. Deals light magical damage to every foe '
      'and corrodes their armor for a couple of rounds.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.allEnemies,
  cooldownTurns: 3,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 0.4),
    ApplyStatus(
      effectId: 'venom_cloud',
      category: EffectCategory.debuff,
      duration: 2,
      statTarget: StatType.armor,
      modType: ModifierType.percent,
      magnitude: -0.15,
      deliveryMode: EffectDeliveryMode.onHit,
    ),
  ],
);

const _monsterBlindingFlash = SkillDefinition(
  id: 'monster_blinding_flash',
  name: 'Blinding Flash',
  description: 'A brilliant flash that damages and reduces enemy luck.',
  detailedDescription:
      'Unleash a blinding burst of light over the enemy party. Deals '
      'magical damage to all foes and dulls their fortune, briefly '
      'reducing their luck and making crits and dodges far rarer.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.allEnemies,
  cooldownTurns: 3,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 0.5),
    ApplyStatus(
      effectId: 'blinding_flash',
      category: EffectCategory.debuff,
      duration: 1,
      statTarget: StatType.luck,
      modType: ModifierType.percent,
      magnitude: -0.3,
      deliveryMode: EffectDeliveryMode.onHit,
    ),
  ],
);

const _monsterManaSiphon = SkillDefinition(
  id: 'monster_mana_siphon',
  name: 'Mana Siphon',
  description: "Drain a target's arcane reserves, blocking charge gain.",
  detailedDescription:
      'Reach into a single enemy and siphon away their inner power, '
      'leaving them unable to gather any new charges for the next two '
      'turns. Existing charges are not consumed and may still be spent.',
  imagePath: 'lib/app/assets/images/skills/monster_magical.png',
  targetScope: TargetScope.singleAny,
  cooldownTurns: 3,
  effects: [
    ApplyStatus(
      effectId: 'mana_siphon',
      category: EffectCategory.debuff,
      duration: 2,
      modType: ModifierType.percent,
      magnitude: 0,
      visualHint: EffectVisualHint.offensive,
    ),
  ],
);

const _monsterUnwillingPull = SkillDefinition(
  id: 'monster_unwilling_pull',
  name: 'Unwilling Pull',
  description: 'Drag a backline enemy to the front.',
  detailedDescription:
      'Lash out with shadowy chains and drag a fragile back-row enemy '
      'into the frontline, exposing them to melee attacks for the rest '
      'of the fight unless they swap back.',
  imagePath: 'lib/app/assets/images/skills/monster_physical.png',
  targetScope: TargetScope.singleAny,
  cooldownTurns: 3,
  effects: [ForcePositionSwap()],
);
