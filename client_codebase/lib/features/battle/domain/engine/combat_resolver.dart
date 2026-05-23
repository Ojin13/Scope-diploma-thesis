import 'package:scope/features/battle/domain/engine/battle_state_handle.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/engine/position_manager.dart';
import 'package:scope/features/battle/domain/engine/turn_manager.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_delivery_mode.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';
import 'package:scope/features/battle/domain/models/trigger_types.dart';

class CombatResolver {
  CombatResolver({
    required this.handle,
    required this.damageCalculator,
    required this.effectSystem,
    required this.positionManager,
    required this.turnManager,
  });

  final BattleStateHandle handle;
  final DamageCalculator damageCalculator;
  final EffectSystem effectSystem;
  final PositionManager positionManager;
  final TurnManager turnManager;

  // Cached preview from the last TimelineChanged event, reused by the engine to avoid
  // regenerating with potentially different state.
  List<TimelineEntry> lastPreview = const [];

  void applySingleAttack({
    required String attackerId,
    required String targetId,
    required DamageType damageType,
    required double skillMultiplier,
    required List<BattleEvent> events,
  }) {
    final attacker = handle.unit(attackerId);
    final target = handle.unit(targetId);

    final result = damageCalculator.calculate(
      attacker: attacker,
      defender: target,
      damageType: damageType,
      skillMultiplier: skillMultiplier,
    );

    final newHp = (target.currentHp - result.damage).clamp(0, target.maxHp);
    final updatedTarget = target.copyWith(currentHp: newHp);
    handle.updateUnit(updatedTarget);

    final isKillShot = !updatedTarget.isAlive;

    events.add(
      DamageDealt(
        attackerId: attackerId,
        targetId: targetId,
        damage: result.damage,
        damageType: damageType,
        isCritical: result.isCritical,
        wasDodged: result.wasDodged,
        wasParried: result.wasParried,
        isKillShot: isKillShot,
      ),
    );

    final postDamageEvents = effectSystem.resolveTriggers(
      TriggerType.postDamage,
      TriggerContext(
        sourceUnit: attacker,
        targetUnit: handle.unit(targetId),
        damageDealt: result.damage,
        state: handle.state,
      ),
    );
    events.addAll(postDamageEvents);

    if (isKillShot) {
      handleKill(
        attackerId: attackerId,
        targetId: targetId,
        events: events,
      );
    }
  }

  void handleKill({
    required String attackerId,
    required String targetId,
    required List<BattleEvent> events,
  }) {
    final deadUnit = handle.unit(targetId);

    final deathEvents = effectSystem.resolveTriggers(
      TriggerType.onDeath,
      TriggerContext(sourceUnit: deadUnit, state: handle.state),
    );
    events
      ..addAll(deathEvents)
      ..add(UnitDefeated(unitId: targetId, killerId: attackerId));

    final sideUnits = deadUnit.isPlayer
        ? handle.state.playerUnits
        : handle.state.enemyUnits;
    final shifts = positionManager.compressFormation(sideUnits, deadUnit);

    for (final entry in shifts.entries) {
      final shiftedUnit = handle.unit(entry.key);
      handle.updateUnit(shiftedUnit.copyWith(position: entry.value));
    }

    if (shifts.isNotEmpty) {
      events.add(
        FormationShifted(side: deadUnit.side, newPositions: shifts),
      );
    }
  }

  void applyHeal({
    required String healerId,
    required String targetId,
    required StatType scalingStat,
    required double multiplier,
    required double maxHpCapPercent,
    required List<BattleEvent> events,
  }) {
    final healer = handle.unit(healerId);
    final target = handle.unit(targetId);

    final statValue = effectSystem.getEffectiveStat(scalingStat, healer);
    var healAmount = (statValue * multiplier).round();

    final maxCap = (target.maxHp * maxHpCapPercent).round();
    healAmount = healAmount.clamp(0, maxCap);

    final missingHp = target.maxHp - target.currentHp;
    healAmount = healAmount.clamp(0, missingHp);

    if (healAmount <= 0) return;

    final newHp = target.currentHp + healAmount;
    handle.updateUnit(target.copyWith(currentHp: newHp));

    events.add(
      HealingApplied(
        healerId: healerId,
        targetId: targetId,
        amount: healAmount,
      ),
    );
  }

  // Status Effects

  // Apply a status effect to a target unit. For speed-targeting effects, recalculates the
  // target's ticksRemaining immediately using the FFX formula (preserving timeline position).
  void applyStatusEffect({
    required String sourceId,
    required String sourceSkillId,
    required String targetId,
    required String effectId,
    required EffectCategory category,
    required int duration,
    required StatType? statTarget,
    required ModifierType modType,
    required double magnitude,
    required EffectDeliveryMode deliveryMode,
    required EffectVisualHint visualHint,
    required List<BattleEvent> events,
  }) {
    final target = handle.unit(targetId);

    final double? oldEffectiveSpeed;
    if (statTarget == StatType.speed) {
      oldEffectiveSpeed = turnManager.getEffectiveSpeed(target, effectSystem);
    } else {
      oldEffectiveSpeed = null;
    }

    final activeEffect = ActiveEffect(
      id: effectId,
      sourceSkillId: sourceSkillId,
      sourceUnitId: sourceId,
      category: category,
      modType: modType,
      magnitude: magnitude,
      remainingTurns: duration,
      stackBehavior: StackBehavior.refreshDuration,
      isDispellable: true,
      statTarget: statTarget,
      visualHint: visualHint,
    );

    final updatedTarget = effectSystem.applyEffect(
      handle.unit(targetId),
      activeEffect,
    );
    handle.updateUnit(updatedTarget);

    events.add(
      EffectApplied(
        sourceId: sourceId,
        targetId: targetId,
        effectId: effectId,
        category: category,
        deliveryMode: deliveryMode,
        activeEffect: activeEffect,
      ),
    );

    if (statTarget == StatType.speed && oldEffectiveSpeed != null) {
      final newEffectiveSpeed = turnManager.getEffectiveSpeed(
        handle.unit(targetId),
        effectSystem,
      );
      final newTicks = turnManager.recalculateTicksOnSpeedChange(
        handle.unit(targetId).ticksRemaining,
        oldEffectiveSpeed,
        newEffectiveSpeed,
      );
      handle.updateUnit(
        handle.unit(targetId).copyWith(ticksRemaining: newTicks),
      );

      lastPreview = turnManager.generatePreview(
        handle.state.units,
        effectSystem,
      );
      events.add(TimelineChanged(preview: lastPreview));
    }

    if (statTarget == StatType.vitality) {
      recalculateMaxHpIfNeeded(targetId);
    }
  }

  // Max HP Recalculation

  // Recompute effective max HP for unitId after vitality effects change. Scales currentHp
  // proportionally so the unit keeps the same HP percentage. Dead units remain at 0 currentHp.
  void recalculateMaxHpIfNeeded(String unitId) {
    final unit = handle.unit(unitId);
    final newMaxHp = effectSystem.getEffectiveMaxHp(unit);
    if (newMaxHp == unit.maxHp) return;

    final oldMaxHp = unit.maxHp;
    final int newCurrentHp;
    if (!unit.isAlive) {
      newCurrentHp = 0;
    } else if (oldMaxHp > 0) {
      newCurrentHp = (unit.currentHp * newMaxHp / oldMaxHp).round().clamp(
        1,
        newMaxHp,
      );
    } else {
      newCurrentHp = newMaxHp;
    }

    handle.updateUnit(unit.copyWith(maxHp: newMaxHp, currentHp: newCurrentHp));
  }
}
