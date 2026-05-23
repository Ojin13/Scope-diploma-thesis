import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/effect_definition.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

abstract class EffectRegistry {
  // Stable id constants referenced from engine and AI code that has to construct or match a
  // specific effect (avoids magic strings at call sites).
  static const String tauntId = 'taunt';
  static const String manaSiphonId = 'mana_siphon';
  static const String shieldWallId = 'shield_wall';
  static const String warCryId = 'war_cry';
  static const String rallyingAnthemId = 'rallying_anthem';
  static const String frostSpikeId = 'frost_spike';

  static const Map<String, EffectDefinition> all = {
    warCryId: EffectDefinition(
      id: warCryId,
      category: EffectCategory.buff,
      displayName: 'War Cry',
      description: 'Increases physical damage dealt by all allies.',
      icon: Icons.campaign,
    ),
    rallyingAnthemId: EffectDefinition(
      id: rallyingAnthemId,
      category: EffectCategory.buff,
      displayName: 'Rallying Anthem',
      description: 'Boosts the speed of all allies.',
      icon: Icons.music_note,
    ),
    shieldWallId: EffectDefinition(
      id: shieldWallId,
      category: EffectCategory.buff,
      displayName: 'Shield Wall',
      description: 'Reduces incoming damage for one round.',
      icon: Icons.shield,
    ),
    'hire_bodyguard': EffectDefinition(
      id: 'hire_bodyguard',
      category: EffectCategory.buff,
      displayName: 'Bodyguard',
      description: 'A hired bodyguard absorbs incoming hits.',
      icon: Icons.shield,
    ),
    tauntId: EffectDefinition(
      id: tauntId,
      category: EffectCategory.buff,
      displayName: 'Taunting',
      description: 'Forces enemies to attack this unit.',
      icon: Icons.flag,
      isTaunt: true,
    ),

    frostSpikeId: EffectDefinition(
      id: frostSpikeId,
      category: EffectCategory.debuff,
      displayName: 'Frost Spike',
      description: "Frozen limbs reduce the target's speed.",
      icon: Icons.ac_unit,
    ),
    'shadow_dive_slow': EffectDefinition(
      id: 'shadow_dive_slow',
      category: EffectCategory.debuff,
      displayName: 'Shadow Chill',
      description: 'A creeping shadow slows the target.',
      icon: Icons.ac_unit,
    ),
    'frost_nova_slow': EffectDefinition(
      id: 'frost_nova_slow',
      category: EffectCategory.debuff,
      displayName: 'Frost Nova',
      description: 'An icy blast slows all enemies.',
      icon: Icons.ac_unit,
    ),
    'discordant_note_armor': EffectDefinition(
      id: 'discordant_note_armor',
      category: EffectCategory.debuff,
      displayName: 'Discordant Note (Armor)',
      description: "A jarring note weakens the target's armor.",
      icon: Icons.music_off,
    ),
    'discordant_note_dodge': EffectDefinition(
      id: 'discordant_note_dodge',
      category: EffectCategory.debuff,
      displayName: 'Discordant Note (Dodge)',
      description: "Disorientation reduces the target's dodge chance.",
      icon: Icons.music_off,
    ),
    'screeching_haze': EffectDefinition(
      id: 'screeching_haze',
      category: EffectCategory.debuff,
      displayName: 'Screeching Haze',
      description: 'A piercing screech disorients the target.',
      icon: Icons.music_off,
    ),
    'corrosive_venom': EffectDefinition(
      id: 'corrosive_venom',
      category: EffectCategory.debuff,
      displayName: 'Corrosive Venom',
      description: "Acid eats through the target's armor.",
      icon: Icons.science,
    ),
    'venom_cloud': EffectDefinition(
      id: 'venom_cloud',
      category: EffectCategory.debuff,
      displayName: 'Venom Cloud',
      description: 'A toxic cloud weakens the armor of all enemies.',
      icon: Icons.science,
    ),
    manaSiphonId: EffectDefinition(
      id: manaSiphonId,
      category: EffectCategory.debuff,
      displayName: 'Mana Siphon',
      description:
          'Drained reserves prevent any new charges from being gained.',
      icon: Icons.battery_alert,
      blocksChargeGain: true,
    ),
    'blinding_flash': EffectDefinition(
      id: 'blinding_flash',
      category: EffectCategory.debuff,
      displayName: 'Blinding Flash',
      description: 'Blinding light lowers the luck of all enemies.',
      icon: Icons.flash_off,
    ),
    'seismic_roar': EffectDefinition(
      id: 'seismic_roar',
      category: EffectCategory.debuff,
      displayName: 'Seismic Roar',
      description: 'A thunderous roar shakes all enemies.',
      icon: Icons.waves,
    ),

    'soul_siphon': EffectDefinition(
      id: 'soul_siphon',
      category: EffectCategory.dot,
      displayName: 'Soul Siphon',
      description: "Drains the target's vitality over time.",
      icon: Icons.bolt,
    ),
  };

  static EffectDefinition? lookup(String id) => all[id];
}
