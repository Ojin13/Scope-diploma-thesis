import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

// Visual + textual metadata for a status effect. Background and icon colors are derived from
// the effect's category at the render site (green for buffs, red for everything else, white
// icon), so this struct only carries the icon glyph and the display strings.
class EffectVisualData {
  const EffectVisualData({
    required this.icon,
    required this.displayName,
    required this.description,
  });

  final IconData icon;

  final String displayName;

  final String description;
}

EffectVisualData resolveEffectVisual(ActiveEffect effect) {
  final definition = EffectRegistry.lookup(effect.id);
  if (definition != null) {
    return EffectVisualData(
      icon: definition.icon,
      displayName: definition.displayName,
      description: definition.description,
    );
  }
  return switch (effect.category) {
    EffectCategory.buff => EffectVisualData(
      icon: Icons.arrow_upward,
      displayName: effect.id,
      description: 'A beneficial effect is active.',
    ),
    EffectCategory.debuff => EffectVisualData(
      icon: Icons.arrow_downward,
      displayName: effect.id,
      description: 'A harmful effect is active.',
    ),
    EffectCategory.dot => EffectVisualData(
      icon: Icons.schedule,
      displayName: effect.id,
      description: 'Damage over time.',
    ),
    EffectCategory.crowdControl => EffectVisualData(
      icon: Icons.block,
      displayName: effect.id,
      description: 'Movement or actions are restricted.',
    ),
  };
}
