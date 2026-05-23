import 'dart:math';

import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_mode.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

class AutoBattleResult {
  const AutoBattleResult({
    required this.unitA,
    required this.unitB,
    required this.events,
  });

  final BattleUnit unitA;
  final BattleUnit unitB;
  final List<BattleEvent> events;
}

class AutoBattleSimulator {
  const AutoBattleSimulator({
    required this.damageCalculator,
    required this.effectSystem,
  });

  final DamageCalculator damageCalculator;
  final EffectSystem effectSystem;

  AutoBattleResult run({
    required BattleUnit unitA,
    required BattleUnit unitB,
    BattleMode mode = BattleMode.dungeon,
  }) {
    final events = <BattleEvent>[];

    var a = unitA;
    var b = unitB;

    final speedA = effectSystem.getEffectiveStat(StatType.speed, a);
    final speedB = effectSystem.getEffectiveStat(StatType.speed, b);
    var aActsNext = speedA >= speedB;

    while (a.isAlive && b.isAlive) {
      final attacker = aActsNext ? a : b;
      final defender = aActsNext ? b : a;

      final attack = _basicAttackParamsFor(attacker);

      final result = damageCalculator.calculate(
        attacker: attacker,
        defender: defender,
        damageType: attack.damageType,
        skillMultiplier: attack.multiplier,
        mode: mode,
      );

      final newHp = min(defender.currentHp - result.damage, defender.maxHp);

      if (aActsNext) {
        b = b.copyWith(currentHp: newHp);
      } else {
        a = a.copyWith(currentHp: newHp);
      }

      events.add(
        DamageDealt(
          attackerId: attacker.id,
          targetId: defender.id,
          damage: result.damage,
          damageType: attack.damageType,
          isCritical: result.isCritical,
          wasDodged: result.wasDodged,
          wasParried: result.wasParried,
          isKillShot: newHp <= 0,
        ),
      );

      if (newHp <= 0) {
        events.add(
          UnitDefeated(unitId: defender.id, killerId: attacker.id),
        );
        break;
      }

      aActsNext = !aActsNext;
    }

    return AutoBattleResult(unitA: a, unitB: b, events: events);
  }

  // Resolves the unit's basic-attack DealDamage effect to get the damage type + multiplier for
  // a 1v1 swing. Falls back to neutral physical 1.0x if the loadout doesn't expose a basic
  // attack (shouldn't happen in production).
  _BasicAttackParams _basicAttackParamsFor(BattleUnit attacker) {
    final basicSkill = SkillRegistry.basicAttackForSkillIds(attacker.skillIds);
    if (basicSkill != null) {
      for (final effect in basicSkill.effects) {
        if (effect is DealDamage) {
          return _BasicAttackParams(
            damageType: effect.damageType,
            multiplier: effect.multiplier,
          );
        }
      }
    }
    return const _BasicAttackParams(
      damageType: DamageType.physical,
      multiplier: 1,
    );
  }
}

class _BasicAttackParams {
  const _BasicAttackParams({
    required this.damageType,
    required this.multiplier,
  });
  final DamageType damageType;
  final double multiplier;
}
