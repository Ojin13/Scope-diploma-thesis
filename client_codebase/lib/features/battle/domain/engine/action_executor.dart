import 'package:scope/features/battle/domain/engine/battle_state_handle.dart';
import 'package:scope/features/battle/domain/engine/combat_resolver.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/engine/position_manager.dart';
import 'package:scope/features/battle/domain/engine/resource_manager.dart';
import 'package:scope/features/battle/domain/engine/target_resolver.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';

class ActionExecutor {
  ActionExecutor({
    required this.handle,
    required this.combatResolver,
    required this.resourceManager,
    required this.effectSystem,
    required this.positionManager,
    required this.skillDefinitions,
    TargetResolver? targetResolver,
  }) : _targetResolver = targetResolver ?? TargetResolver(positionManager);

  final BattleStateHandle handle;
  final CombatResolver combatResolver;
  final ResourceManager resourceManager;
  final EffectSystem effectSystem;
  final PositionManager positionManager;
  final TargetResolver _targetResolver;
  final Map<String, SkillDefinition> skillDefinitions;

  List<BattleEvent> execute(BattleAction action) {
    final events = <BattleEvent>[];

    switch (action.type) {
      case ActionType.useSkill:
        _executeSkill(action, events);
      case ActionType.swap:
        _executeSwap(action, events);
      case ActionType.defend:
        break; // FUTURE: defend
      case ActionType.skipTurn:
        events.add(
          TurnSkipped(unitId: action.sourceId, reason: 'skipped'),
        );
    }

    // Track last action for AI repeat penalty. Every attack - including the class basic attack -
    // is now a useSkill action, so action.skillId is always populated for combat actions.
    final actionSkillId = action.skillId;
    if (actionSkillId != null) {
      final actingUnit = handle.unit(action.sourceId);
      handle.updateUnit(actingUnit.copyWith(lastActionSkillId: actionSkillId));
    }

    return events;
  }

  void _executeSkill(BattleAction action, List<BattleEvent> events) {
    final skillDef = skillDefinitions[action.skillId];
    if (skillDef == null) {
      return;
    }

    final caster = handle.unit(action.sourceId);

    if (!caster.canSpendCharges && skillDef.costsCharges) {
      return;
    }
    if (!resourceManager.isSkillReady(caster, skillDef.id)) {
      return;
    }
    if (skillDef.costsCharges &&
        caster.canSpendCharges &&
        !caster.hasEnoughCharges(skillDef.chargeCost)) {
      return;
    }
    _validateSkillAction(action, skillDef, caster);

    // Emit skill used event.
    events.add(
      SkillUsed(
        casterId: caster.id,
        skillId: skillDef.id,
        skillName: skillDef.name,
        targetId: action.targetId,
      ),
    );

    if (skillDef.costsCharges && caster.canSpendCharges) {
      final updatedCaster = handle.unit(caster.id);
      final newCharges = (updatedCaster.currentCharges - skillDef.chargeCost)
          .clamp(0, updatedCaster.maxCharges);
      handle.updateUnit(updatedCaster.copyWith(currentCharges: newCharges));
      events.add(
        ChargesChanged(
          unitId: caster.id,
          newCharges: newCharges,
          change: -skillDef.chargeCost,
        ),
      );
    }

    // Grant the post-action charge bonus to player casters. Skills earn the same +1 as basic
    // attacks so the player isn't punished for casting (the skill's listed charge cost remains
    // the only resource trade-off).
    if (caster.gainsPostActionCharges) {
      resourceManager.grantActionCharges(caster, events);
    }

    final targets = _resolveSkillTargets(action, skillDef);
    if (targets.isEmpty) {
      return;
    }

    for (final effect in skillDef.effects) {
      switch (effect) {
        case DealDamage(:final damageType, :final multiplier):
          for (final target in targets) {
            if (!handle.unit(target.id).isAlive) continue;
            combatResolver.applySingleAttack(
              attackerId: caster.id,
              targetId: target.id,
              damageType: damageType,
              skillMultiplier: multiplier,
              events: events,
            );
          }
        case ApplyHeal(
          :final scalingStat,
          :final multiplier,
          :final maxHpCapPercent,
          :final healsCaster,
        ):
          if (healsCaster) {
            combatResolver.applyHeal(
              healerId: caster.id,
              targetId: caster.id,
              scalingStat: scalingStat,
              multiplier: multiplier,
              maxHpCapPercent: maxHpCapPercent,
              events: events,
            );
          } else {
            for (final target in targets) {
              combatResolver.applyHeal(
                healerId: caster.id,
                targetId: target.id,
                scalingStat: scalingStat,
                multiplier: multiplier,
                maxHpCapPercent: maxHpCapPercent,
                events: events,
              );
            }
          }
        case ApplyStatus(
          :final effectId,
          :final category,
          :final duration,
          :final statTarget,
          :final modType,
          :final magnitude,
          :final deliveryMode,
          :final visualHint,
        ):
          for (final target in targets) {
            combatResolver.applyStatusEffect(
              sourceId: caster.id,
              sourceSkillId: skillDef.id,
              targetId: target.id,
              effectId: effectId,
              category: category,
              duration: duration,
              statTarget: statTarget,
              modType: modType,
              magnitude: magnitude,
              deliveryMode: deliveryMode,
              visualHint: visualHint,
              events: events,
            );
          }
        case ForceTarget(:final duration):
          final tauntEffect = ActiveEffect(
            id: EffectRegistry.tauntId,
            sourceSkillId: skillDef.id,
            sourceUnitId: caster.id,
            category: EffectCategory.buff,
            modType: ModifierType.percent,
            magnitude: 0,
            remainingTurns: duration,
            stackBehavior: StackBehavior.refreshDuration,
            isDispellable: true,
          );
          final updatedCaster = effectSystem.applyEffect(
            handle.unit(caster.id),
            tauntEffect,
          );
          handle.updateUnit(updatedCaster);
          events.add(
            EffectApplied(
              sourceId: caster.id,
              targetId: caster.id,
              effectId: EffectRegistry.tauntId,
              category: EffectCategory.buff,
              activeEffect: tauntEffect,
            ),
          );
        case RemoveStatus(:final targetCategory, :final count):
          for (final target in targets) {
            var removed = 0;
            while (count == null || removed < count) {
              final result = effectSystem.removeFirstEffect(
                handle.unit(target.id),
                targetCategory,
              );
              if (result.removed == null) {
                break;
              }
              handle.updateUnit(result.unit);

              // Sync maxHp if a vitality effect was dispelled.
              if (result.removed!.statTarget == StatType.vitality) {
                combatResolver.recalculateMaxHpIfNeeded(target.id);
              }

              events.add(
                StatusRemoved(
                  unitId: target.id,
                  removedEffectId: result.removed!.id,
                  removedCategory: result.removed!.category,
                ),
              );
              removed++;
            }
          }
        case ForcePositionSwap():
          if (targets.isEmpty) break;
          final pullTarget = targets.first;
          if (pullTarget.position == FormationPosition.front) break;

          final sideUnits = pullTarget.isPlayer
              ? handle.state.alivePlayerUnits
              : handle.state.aliveEnemyUnits;
          final frontUnit = positionManager.unitAtPosition(
            sideUnits,
            FormationPosition.front,
          );
          if (frontUnit == null || frontUnit.id == pullTarget.id) break;

          const pullTargetNewPos = FormationPosition.front;
          final frontUnitNewPos = pullTarget.position;

          handle
            ..updateUnit(
              handle.unit(pullTarget.id).copyWith(position: pullTargetNewPos),
            )
            ..updateUnit(
              handle.unit(frontUnit.id).copyWith(position: frontUnitNewPos),
            );

          events.add(
            PositionSwapped(
              unitId: pullTarget.id,
              targetId: frontUnit.id,
              unitNewPosition: pullTargetNewPos,
              targetNewPosition: frontUnitNewPos,
            ),
          );
      }
    }

    if (skillDef.hasCooldown) {
      resourceManager.setSkillCooldown(casterId: caster.id, skillDef: skillDef);
    }
  }

  void _validateSkillAction(
    BattleAction action,
    SkillDefinition skillDef,
    BattleUnit caster,
  ) {
    assert(
      !skillDef.costsCharges || caster.hasEnoughCharges(skillDef.chargeCost),
      'Not enough charges for ${skillDef.id}',
    );
    assert(
      resourceManager.isSkillReady(caster, skillDef.id),
      '${skillDef.id} is on cooldown for ${caster.id}',
    );
    assert(
      caster.canSpendCharges || !skillDef.costsCharges,
      'Enemy unit ${caster.id} cannot spend charges for ${skillDef.id}',
    );
  }

  // Resolve targets for a skill based on its target scope and the action. Delegates to the
  // shared TargetResolver so scoring (monster AI) and execution use identical rules.
  List<BattleUnit> _resolveSkillTargets(
    BattleAction action,
    SkillDefinition skillDef,
  ) {
    return _targetResolver.forAction(
      caster: handle.unit(action.sourceId),
      skillDef: skillDef,
      state: handle.state,
      targetId: action.targetId,
    );
  }

  void _executeSwap(BattleAction action, List<BattleEvent> events) {
    final source = handle.unit(action.sourceId);
    final target = handle.unit(action.targetId!);

    assert(source.isPlayer, 'Only player units can swap');
    assert(target.isAlive, 'Cannot swap with dead unit');
    assert(source.side == target.side, 'Cannot swap with enemy');

    final sourceNewPos = target.position;
    final targetNewPos = source.position;

    handle
      ..updateUnit(source.copyWith(position: sourceNewPos))
      ..updateUnit(target.copyWith(position: targetNewPos));

    events.add(
      PositionSwapped(
        unitId: source.id,
        targetId: target.id,
        unitNewPosition: sourceNewPos,
        targetNewPosition: targetNewPos,
      ),
    );
  }
}
