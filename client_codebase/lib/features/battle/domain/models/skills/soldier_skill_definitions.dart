part of '../skill_registry.dart';

const _shieldStrike = SkillDefinition(
  id: 'knight_sword_strike',
  name: 'Sword Strike',
  description: 'A reliable melee strike with your sword.',
  detailedDescription:
      'A straightforward physical attack with your sword aimed at the '
      'enemy in front of you. Deals standard physical damage and serves '
      "as the knight's bread-and-butter strike.",
  imagePath: 'lib/app/assets/images/skills/knight/knight_sword_strike.png',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.physical, multiplier: 1),
  ],
);

const _taunt = SkillDefinition(
  id: 'knight_taunt',
  name: 'Taunt',
  description:
      'Leap to the front and force all enemies to target you for a '
      'short while.',
  detailedDescription:
      'Charge to the front of your formation, swapping places with whichever '
      'ally stands there, and bellow a fierce challenge that draws every '
      "enemy's ire. For a brief time, single-target attacks from foes are "
      'forced to land on the knight, protecting fragile allies in the back. '
      'If the knight is already in the front, no swap occurs.',
  imagePath: 'lib/app/assets/images/skills/knight/knight_taunt.png',
  targetScope: TargetScope.selfOnly,
  chargeCost: 4,
  effects: [
    ForcePositionSwap(),
    ForceTarget(duration: BattleConstants.tauntDuration),
  ],
);

const _heavyBlow = SkillDefinition(
  id: 'knight_heavy_blow',
  name: 'Heavy Blow',
  description: 'A devastating melee strike.',
  detailedDescription:
      'Wind up and unleash a crushing blow on the enemy in front of you. '
      'Deals heavy physical damage - far stronger than a regular sword '
      'strike - at the cost of charge.',
  imagePath: 'lib/app/assets/images/skills/knight/knight_heavy_blow.png',
  targetScope: TargetScope.singleFrontOnly,
  chargeCost: 6,
  effects: [
    DealDamage(
      damageType: DamageType.physical,
      multiplier: BattleConstants.heavyBlowMultiplier,
    ),
  ],
);

const _shieldWall = SkillDefinition(
  id: 'knight_shield_wall',
  name: 'Shield Wall',
  description: 'Raise your shield to greatly reduce incoming damage.',
  detailedDescription:
      'Brace behind your shield, sharply reducing all damage taken for '
      'the next round. Ideal for soaking a heavy enemy turn or buying '
      'time for your healers to recover.',
  imagePath: 'lib/app/assets/images/skills/knight/knight_shield_wall.png',
  targetScope: TargetScope.selfOnly,
  chargeCost: 6,
  effects: [
    ApplyStatus(
      effectId: 'shield_wall',
      category: EffectCategory.buff,
      duration: BattleConstants.shieldWallDuration,
      statTarget: StatType.damageReduction,
      modType: ModifierType.percent,
      visualHint: EffectVisualHint.defensive,
      magnitude: BattleConstants.shieldWallDamageReduction,
    ),
  ],
);

const _arcaneBolt = SkillDefinition(
  id: 'mage_arcane_bolt',
  name: 'Arcane Bolt',
  description: 'A bolt of arcane energy that can hit any enemy.',
  detailedDescription:
      'Hurl a focused bolt of arcane energy at any enemy on the field, '
      "front or back. Deals standard magical damage - the mage's "
      'reliable ranged attack.',
  imagePath: 'lib/app/assets/images/skills/mage/mage_arcane_bolt.png',
  targetScope: TargetScope.singleAny,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 1),
  ],
);

const _fireball = SkillDefinition(
  id: 'mage_fireball',
  name: 'Fireball',
  description: 'A fiery explosion that hits all enemies.',
  detailedDescription:
      'Conjure a roaring fireball that detonates among the enemy ranks, '
      'splashing magical damage onto every foe. Each enemy takes less '
      'damage than a focused bolt would deal, but the total payoff '
      'against a full party is significant.',
  imagePath: 'lib/app/assets/images/skills/mage/mage_fireball.png',
  targetScope: TargetScope.allEnemies,
  chargeCost: 4,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 0.6),
  ],
);

const _frostSpike = SkillDefinition(
  id: 'mage_frost_spike',
  name: 'Frost Spike',
  description: 'A chilling bolt that damages and slows the target.',
  detailedDescription:
      'Lance an enemy with a shard of ice. Deals magical damage and '
      'leaves the target chilled, sharply reducing their speed and '
      'pushing their next turn further back in the order.',
  imagePath: 'lib/app/assets/images/skills/mage/mage_frost_spike.png',
  targetScope: TargetScope.singleAny,
  chargeCost: 4,
  effects: [
    DealDamage(
      damageType: DamageType.magical,
      multiplier: BattleConstants.frostSpikeDamageMultiplier,
    ),
    ApplyStatus(
      effectId: 'frost_spike',
      category: EffectCategory.debuff,
      duration: BattleConstants.frostSpikeDebuffDuration,
      statTarget: StatType.speed,
      modType: ModifierType.percent,
      magnitude: BattleConstants.frostSpikeSpeedDebuff,
      deliveryMode: EffectDeliveryMode.onHit,
    ),
  ],
);

const _arcaneSurge = SkillDefinition(
  id: 'mage_arcane_surge',
  name: 'Arcane Surge',
  description: 'Channel raw arcane power for a devastating magic attack.',
  detailedDescription:
      'Channel raw arcane power into a single overwhelming blast aimed '
      "at any enemy. Deals enormous magical damage - the mage's "
      'signature finisher when charges are available.',
  imagePath: 'lib/app/assets/images/skills/mage/mage_arcane_surge.png',
  targetScope: TargetScope.singleAny,
  chargeCost: 8,
  effects: [
    DealDamage(
      damageType: DamageType.magical,
      multiplier: BattleConstants.arcaneSurgeMultiplier,
    ),
  ],
);

const _staffStrike = SkillDefinition(
  id: 'healer_staff_strike',
  name: 'Staff Strike',
  description: 'Channel healing magic offensively through your staff.',
  detailedDescription:
      'Channel a burst of magical energy through your staff into the '
      'frontline enemy. Deals modest magical damage - a way for the '
      'healer to contribute on turns when no one needs healing.',
  imagePath: 'lib/app/assets/images/skills/healer/healer_staff_strike.png',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 0.9),
  ],
);

const _healingTouch = SkillDefinition(
  id: 'healer_healing_touch',
  name: 'Healing Touch',
  description: 'Restore HP to a single ally.',
  detailedDescription:
      'Lay your hand on a wounded ally and channel restorative magic '
      'into them, restoring a meaningful chunk of their health. The '
      "healer's core single-target heal.",
  imagePath: 'lib/app/assets/images/skills/healer/healer_healing_touch.png',
  targetScope: TargetScope.singleAlly,
  chargeCost: 3,
  effects: [
    ApplyHeal(
      scalingStat: StatType.intelligence,
      multiplier: 1,
      maxHpCapPercent: BattleConstants.healCapPercent,
    ),
  ],
);

const _purify = SkillDefinition(
  id: 'healer_purify',
  name: 'Purify',
  description: 'Remove all debuffs from an ally.',
  detailedDescription:
      'Wash an ally in cleansing light, stripping every debuff and '
      'curse currently afflicting them. Useful for freeing teammates '
      'from slows, weakens, and similar afflictions.',
  imagePath: 'lib/app/assets/images/skills/healer/healer_purify.png',
  targetScope: TargetScope.singleAlly,
  chargeCost: 4,
  effects: [
    RemoveStatus(targetCategory: EffectCategory.debuff),
  ],
);

const _healerComeCloser = SkillDefinition(
  id: 'healer_come_closer',
  name: 'Come Closer',
  description: 'Drag a backline enemy to the front of their formation.',
  detailedDescription:
      'Lash out with a beckoning tendril of light to seize a fragile '
      'back-row enemy and yank them to the front of their formation, '
      'forcing them to swap places with whoever stood in the way.',
  imagePath: 'lib/app/assets/images/skills/healer/healer_come_closer.png',
  targetScope: TargetScope.singleAny,
  chargeCost: 6,
  effects: [ForcePositionSwap()],
);

const _inspiringStrike = SkillDefinition(
  id: 'bard_inspiring_strike',
  name: 'Inspiring Strike',
  description: 'A magical strike that inspires nearby allies.',
  detailedDescription:
      'A graceful strike infused with magical resonance, dealing modest '
      "magical damage to the enemy in front of you. The bard's basic "
      'attack - reliable and steady.',
  imagePath: 'lib/app/assets/images/skills/bard/bard_inspiring_strike.png',
  targetScope: TargetScope.singleFrontOnly,
  isBasicAttack: true,
  effects: [
    DealDamage(damageType: DamageType.magical, multiplier: 0.9),
  ],
);

const _warCry = SkillDefinition(
  id: 'bard_war_cry',
  name: 'War Cry',
  description: 'Rally all allies, boosting their damage for a few rounds.',
  detailedDescription:
      'Let out a thunderous battle cry that fills your entire party '
      'with courage. For the next couple of rounds, every ally hits '
      'noticeably harder. A devastating opener before a damage burst.',
  imagePath: 'lib/app/assets/images/skills/bard/bard_war_cry.png',
  targetScope: TargetScope.allAllies,
  chargeCost: 3,
  effects: [
    ApplyStatus(
      effectId: 'war_cry',
      category: EffectCategory.buff,
      duration: BattleConstants.warCryDuration,
      statTarget: StatType.strength,
      modType: ModifierType.percent,
      visualHint: EffectVisualHint.offensive,
      magnitude: BattleConstants.warCryDamageBonus,
    ),
  ],
);

const _discordantNote = SkillDefinition(
  id: 'bard_discordant_note',
  name: 'Discordant Note',
  description: "A jarring note that weakens an enemy's armor and dodge.",
  detailedDescription:
      'Strike a piercing, dissonant chord that disorients a single foe. '
      'Their armor weakens and they become much easier to hit, leaving '
      'them vulnerable to follow-up attacks from your party.',
  imagePath: 'lib/app/assets/images/skills/bard/bard_discordant_note.png',
  targetScope: TargetScope.singleAny,
  chargeCost: 4,
  effects: [
    ApplyStatus(
      effectId: 'discordant_note_armor',
      category: EffectCategory.debuff,
      duration: BattleConstants.discordantNoteDebuffDuration,
      statTarget: StatType.armor,
      modType: ModifierType.percent,
      magnitude: BattleConstants.discordantNoteArmorDebuff,
    ),
    ApplyStatus(
      effectId: 'discordant_note_dodge',
      category: EffectCategory.debuff,
      duration: BattleConstants.discordantNoteDebuffDuration,
      statTarget: StatType.dodge,
      modType: ModifierType.percent,
      magnitude: BattleConstants.discordantNoteDodgeDebuff,
    ),
  ],
);

const _rallyingAnthem = SkillDefinition(
  id: 'bard_rallying_anthem',
  name: 'Rallying Anthem',
  description: 'An inspiring song that greatly boosts ally speed.',
  detailedDescription:
      'Sing an uplifting anthem that quickens the step of every ally. '
      'For a few rounds, the entire party acts much more often, '
      'flooding the turn order with extra attacks.',
  imagePath: 'lib/app/assets/images/skills/bard/bard_rallying_anthem.png',
  targetScope: TargetScope.allAllies,
  chargeCost: 6,
  effects: [
    ApplyStatus(
      effectId: 'rallying_anthem',
      category: EffectCategory.buff,
      duration: BattleConstants.rallyingAnthemDuration,
      statTarget: StatType.speed,
      modType: ModifierType.percent,
      visualHint: EffectVisualHint.offensive,
      magnitude: BattleConstants.rallyingAnthemSpeedBuff,
    ),
  ],
);
