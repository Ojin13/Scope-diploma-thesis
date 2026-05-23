// Buff/debuff system types.

enum EffectCategory { buff, debuff, dot, crowdControl }

enum ModifierType {
  // Percentage modifier: +0.20 = +20%, -0.30 = -30%.
  percent,
  // flat added when equipment arrives
}

enum StackBehavior {
  // Reapplying refreshes duration to original value. Intensity never stacks.
  refreshDuration,
}

enum EffectVisualHint {
  // Offensive buff (war cry, rallying anthem) → gold aura.
  offensive,

  // Defensive buff (protection, shield, bodyguard) → blue aura.
  defensive,

  // General effect (all others) → green aura.
  general,
}

enum StatType {
  armor,
  strength,
  intelligence,
  speed,
  luck,
  vitality,
  damageReduction,
  dodge,
}

class ActiveEffect {
  const ActiveEffect({
    required this.id,
    required this.sourceSkillId,
    required this.sourceUnitId,
    required this.category,
    required this.modType,
    required this.magnitude,
    required this.remainingTurns,
    required this.stackBehavior,
    required this.isDispellable,
    this.statTarget,
    this.visualHint = EffectVisualHint.general,
  });

  final String id;

  final String sourceSkillId;

  final String sourceUnitId;

  final EffectCategory category;

  final StatType? statTarget;

  final ModifierType modType;

  final double magnitude;

  final int remainingTurns;

  final StackBehavior stackBehavior;

  final bool isDispellable;

  final EffectVisualHint visualHint;

  ActiveEffect copyWith({int? remainingTurns}) {
    return ActiveEffect(
      id: id,
      sourceSkillId: sourceSkillId,
      sourceUnitId: sourceUnitId,
      category: category,
      modType: modType,
      magnitude: magnitude,
      remainingTurns: remainingTurns ?? this.remainingTurns,
      stackBehavior: stackBehavior,
      isDispellable: isDispellable,
      statTarget: statTarget,
      visualHint: visualHint,
    );
  }
}
