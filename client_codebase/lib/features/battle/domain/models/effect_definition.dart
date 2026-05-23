import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

class EffectDefinition {
  const EffectDefinition({
    required this.id,
    required this.category,
    required this.displayName,
    required this.description,
    required this.icon,
    this.isTaunt = false,
    this.blocksChargeGain = false,
  });

  final String id;

  final EffectCategory category;

  final String displayName;

  final String description;

  // Icon glyph for the badge rendered on the unit card. Colors are derived from category at
  // the render site, not stored here.
  final IconData icon;

  // True for taunt-style effects that force single-target enemy attacks to redirect onto the
  // carrier. Detected by the engine to resolve targets.
  final bool isTaunt;

  // True for effects that prevent the carrier from gaining any charges (turn-start or
  // post-action). Currently only Mana Siphon.
  final bool blocksChargeGain;
}
