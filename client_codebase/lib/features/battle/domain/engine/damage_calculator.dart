import 'dart:math';

import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_mode.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

// Context passed through the modifier pipeline. Mutable: modifiers set flags (isCritical,
// wasDodged) during execution. Never shared across calls - one DamageContext per
// DamageCalculator.calculate.
class DamageContext {
  DamageContext({
    required this.attacker,
    required this.defender,
    required this.damageType,
    required this.skillMultiplier,
    required this.random,
    required this.effectSystem,
    this.mode = BattleMode.dungeon,
  });

  final BattleUnit attacker;
  final BattleUnit defender;
  final DamageType damageType;
  final double skillMultiplier;
  final Random random;
  final EffectSystem effectSystem;
  final BattleMode mode;

  // Set by CriticalHitModifier during pipeline execution.
  bool isCritical = false;

  // Set by DodgeModifier during pipeline execution.
  bool wasDodged = false;

  // Set by ParryModifier during pipeline execution.
  bool wasParried = false;
}

// Abstract modifier in the damage pipeline. Each step is a pure function that transforms the
// current damage value. New modifiers can be inserted without changing existing ones.
mixin DamageModifier {
  int modify(int currentDamage, DamageContext context);
}

class RawDamageCalculator implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    final statType = switch (context.damageType) {
      DamageType.physical => StatType.strength,
      DamageType.magical => StatType.intelligence,
    };
    final stat = context.effectSystem.getEffectiveStat(
      statType,
      context.attacker,
    );
    var raw = (stat * context.skillMultiplier).round();

    if (context.damageType == DamageType.magical) {
      raw = (raw * context.attacker.combatSheet.magicDamageMultiplier).round();
    }

    return raw;
  }
}

class DamageVarianceModifier implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    final roll = context.random.nextDouble();
    final factor =
        BattleConstants.damageVarianceMin +
        roll * (1.0 - BattleConstants.damageVarianceMin);
    return (currentDamage * factor).round();
  }
}

class DefenseReductionModifier implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    var defense = switch (context.damageType) {
      DamageType.physical =>
        context.effectSystem
            .getEffectiveStat(StatType.armor, context.defender)
            .toDouble(),
      DamageType.magical => context.effectSystem.getEffectiveMagicDefense(
        context.defender,
      ),
    };

    if (context.damageType == DamageType.physical) {
      final penetration = context.attacker.combatSheet.armorPenetration;
      defense = defense * (1 - penetration);
    }

    final reduction = defense / (defense + BattleConstants.defenseK);
    return (currentDamage * (1 - reduction)).round();
  }
}

class CriticalHitModifier implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    final critChance = context.effectSystem.getEffectiveCritChance(
      context.attacker,
    );
    context.isCritical = context.random.nextDouble() < critChance;
    if (context.isCritical) {
      return (currentDamage * context.attacker.combatSheet.critDamageMultiplier)
          .round();
    }
    return currentDamage;
  }
}

class DodgeModifier implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    final dodgeChance = context.effectSystem.getEffectiveDodgeChance(
      context.defender,
    );
    context.wasDodged = context.random.nextDouble() < dodgeChance;
    if (context.wasDodged) {
      return 0;
    }
    return currentDamage;
  }
}

class ParryModifier implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    if (context.wasDodged) {
      return 0;
    }
    var parryChance = context.effectSystem.getEffectiveParryChance(
      context.defender,
    );
    if (parryChance <= 0) {
      return currentDamage;
    }
    if (context.damageType == DamageType.magical) {
      parryChance *= BattleConstants.magicParryEffectiveness;
    }
    context.wasParried = context.random.nextDouble() < parryChance;
    if (context.wasParried) {
      return 0;
    }
    return currentDamage;
  }
}

class DamageReductionModifier implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    if (context.wasDodged || context.wasParried) {
      return 0;
    }
    final reduction = context.effectSystem.getDamageReductionPercent(
      context.defender,
    );
    if (reduction <= 0) {
      return currentDamage;
    }
    return (currentDamage * (1 - reduction)).round();
  }
}

class ArenaDamageMultiplierModifier implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    if (context.mode != BattleMode.arena) {
      return currentDamage;
    }
    return (currentDamage * BattleConstants.arenaDamageMultiplier).round();
  }
}

class MinimumDamageModifier implements DamageModifier {
  @override
  int modify(int currentDamage, DamageContext context) {
    if (context.wasDodged || context.wasParried) {
      return 0;
    }
    return currentDamage < BattleConstants.minimumDamage
        ? BattleConstants.minimumDamage
        : currentDamage;
  }
}

// Immutable result of a damage calculation. Carries the final damage value along with flags
// needed for DamageDealt event generation.
class DamageResult {
  const DamageResult({
    required this.damage,
    required this.isCritical,
    required this.wasDodged,
    required this.wasParried,
  });

  final int damage;

  final bool isCritical;

  final bool wasDodged;

  final bool wasParried;
}

// Damage calculator using an ordered modifier pipeline.
//
// All randomness flows through the injected Random instance,
// making the calculator fully deterministic with a seeded Random.
//
// Pipeline order:
// 1. RawDamageCalculator - stat * multiplier
// 2. DamageVarianceModifier - random x [0.8, 1.0]
// 3. DefenseReductionModifier - percentage-based defense reduction
// 4. CriticalHitModifier - 1.5x on crit roll
// 5. DodgeModifier - 0 on dodge roll
// 6. ParryModifier - 0 on parry roll (physical only, Knight perk)
// 7. DamageReductionModifier - % damage reduction (Shield Wall, etc.)
// 8. ArenaDamageMultiplierModifier - 0.5x in arena (PvP), no-op otherwise
// 9. MinimumDamageModifier - floor at 1 (unless dodged/parried)
class DamageCalculator {
  DamageCalculator({
    required this.effectSystem,
    Random? random,
  }) : _random = random ?? Random();

  final EffectSystem effectSystem;
  final Random _random;

  final List<DamageModifier> _pipeline = [
    RawDamageCalculator(),
    DamageVarianceModifier(),
    DefenseReductionModifier(),
    CriticalHitModifier(),
    DodgeModifier(),
    ParryModifier(),
    DamageReductionModifier(),
    ArenaDamageMultiplierModifier(),
    MinimumDamageModifier(),
  ];

  final List<DamageModifier> _deterministicPipeline = [
    RawDamageCalculator(),
    DefenseReductionModifier(),
    ArenaDamageMultiplierModifier(),
    MinimumDamageModifier(),
  ];

  double estimateDeterministic({
    required BattleUnit attacker,
    required BattleUnit defender,
    required DamageType damageType,
    required double skillMultiplier,
    BattleMode mode = BattleMode.dungeon,
  }) {
    final context = DamageContext(
      attacker: attacker,
      defender: defender,
      damageType: damageType,
      skillMultiplier: skillMultiplier,
      random: Random(), // unused - deterministic modifiers ignore it
      effectSystem: effectSystem,
      mode: mode,
    );

    var damage = 0;
    for (final modifier in _deterministicPipeline) {
      damage = modifier.modify(damage, context);
    }
    return damage.toDouble();
  }

  DamageResult calculate({
    required BattleUnit attacker,
    required BattleUnit defender,
    required DamageType damageType,
    required double skillMultiplier,
    BattleMode mode = BattleMode.dungeon,
  }) {
    final context = DamageContext(
      attacker: attacker,
      defender: defender,
      damageType: damageType,
      skillMultiplier: skillMultiplier,
      random: _random,
      effectSystem: effectSystem,
      mode: mode,
    );

    var damage = 0;
    for (final modifier in _pipeline) {
      damage = modifier.modify(damage, context);
    }

    return DamageResult(
      damage: damage,
      isCritical: context.isCritical,
      wasDodged: context.wasDodged,
      wasParried: context.wasParried,
    );
  }
}
