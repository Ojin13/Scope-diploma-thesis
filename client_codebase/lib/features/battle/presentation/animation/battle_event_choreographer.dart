import 'dart:math';

import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_delivery_mode.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_display_state.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';
import 'package:scope/features/battle/presentation/models/battle_damage_info.dart';

// Maps each BattleEvent to an ordered list of AnimationSteps. This is where all "artistic
// direction" lives. The orchestrator executes these steps in order and waits where needed.
class BattleEventChoreographer {
  BattleEventChoreographer(this._displayState);

  final BattleAnimationDisplayState _displayState;

  // Tracks an in-flight tendril effect (e.g. unwilling-pull style skills) that was extended on
  // a SkillUsed event and must be retracted after the matching PositionSwapped event finishes
  // its slide.
  String? _pendingTendrilAttackerId;

  // Returns true if skillId resolves to a skill whose effects include a ForcePositionSwap.
  // Detected at runtime so any new pull-style skill (player or monster) automatically gets the
  // tendril visual without having to be added to an allowlist here.
  bool _isPullSkill(String skillId) {
    final skillDef = SkillRegistry.all[skillId];
    if (skillDef == null) {
      return false;
    }
    return skillDef.effects.any((effect) => effect is ForcePositionSwap);
  }

  List<AnimationStep> choreograph(BattleEvent event) {
    return switch (event) {
      TurnStarted(:final unitId) => _choreographTurnStarted(unitId),
      TurnSkipped(:final unitId) => _choreographTurnSkipped(unitId),
      DamageDealt() => _choreographDamageDealt(event),
      HealingApplied() => _choreographHealingApplied(event),
      EffectTriggered() => _choreographEffectTriggered(event),
      UnitDefeated() => _choreographUnitDefeated(event),
      PositionSwapped() => _choreographPositionSwapped(event),
      FormationShifted() => _choreographFormationShifted(event),
      StatusRemoved() => _choreographStatusRemoved(event),
      SkillUsed() => _choreographSkillUsed(event),
      EffectApplied() => _choreographEffectApplied(event),
      EffectExpired() => _choreographEffectExpired(event),
      BattleEnded() => const [],
      TimelineChanged() => const [],
      ChargesChanged() => const [],
    };
  }

  List<AnimationStep> choreographDamageBatch(List<DamageDealt> events) {
    if (events.isEmpty) {
      return const [];
    }
    if (events.length == 1) {
      return _choreographDamageDealt(events.first);
    }

    final first = events.first;
    final attacker = _displayState.displayedUnits[first.attackerId];

    final steps = <AnimationStep>[];
    final lunge = _buildAttackLunge(attacker, first);
    if (lunge != null) {
      steps.add(lunge);
    }

    final projectileSteps = events
        .map((event) => _buildAttackProjectile(attacker, event))
        .cast<AnimationStep>()
        .toList();
    steps.add(ParallelStep(projectileSteps));

    final hasImpact = events.any(
      (event) => !event.wasDodged && !event.wasParried,
    );
    final hasCritical = events.any((event) => event.isCritical);
    if (hasImpact) {
      steps.add(
        HitstopStep(
          hasCritical
              ? BattleAnimationConfig.hitstopCritical
              : BattleAnimationConfig.hitstopNormal,
        ),
      );
    }

    final impactSteps = <AnimationStep>[];

    // Track running HP per target so cumulative damage is correct when multiple events in a
    // batch hit the same unit (defense in depth - _collectDamageBatch already prevents
    // same-target batching).
    final runningHp = <String, int>{};

    for (final event in events) {
      final target = _displayState.displayedUnits[event.targetId];
      final maxHp = target?.maxHp ?? 1;
      final oldHp = runningHp[event.targetId] ?? target?.currentHp ?? 0;
      final batchNegated = event.wasDodged || event.wasParried;
      final newHp = batchNegated ? oldHp : min(oldHp - event.damage, maxHp);
      runningHp[event.targetId] = newHp;

      final info = BattleDamageInfo(
        damage: event.damage,
        isCritical: event.isCritical,
        wasDodged: event.wasDodged,
        wasParried: event.wasParried,
        targetSide: target?.side,
      );

      if (!event.wasDodged && !event.wasParried) {
        impactSteps
          ..add(
            FlashStep(unitId: event.targetId, flashType: FlashType.white),
          )
          ..add(
            ShakeStep(unitId: event.targetId, isCritical: event.isCritical),
          );
      }

      impactSteps.add(DamageNumberStep(unitId: event.targetId, info: info));

      if (!event.wasDodged && !event.wasParried) {
        impactSteps
          ..add(
            ApplyStateStep(() {
              final currentTarget =
                  _displayState.displayedUnits[event.targetId];
              if (currentTarget != null) {
                _displayState.displayedUnits[event.targetId] = currentTarget
                    .copyWith(
                      currentHp: newHp,
                    );
              }
            }),
          )
          ..add(
            HpDrainStep(
              unitId: event.targetId,
              fromHp: oldHp,
              toHp: newHp,
              maxHp: maxHp,
            ),
          );
      }

      if (event.isKillShot) {
        impactSteps.add(
          ApplyStateStep(() {
            _displayState.dyingUnitIds.add(event.targetId);
          }),
        );
      }
    }

    if (hasImpact) {
      impactSteps.add(
        HapticStep(
          hasCritical ? HapticIntensity.medium : HapticIntensity.light,
        ),
      );
    }
    final hasKillShot = events.any((event) => event.isKillShot);
    if (hasCritical && !hasKillShot) {
      impactSteps.add(const ScreenShakeStep());
    }

    steps
      ..add(ParallelStep(impactSteps))
      ..add(const WaitStep(BattleAnimationConfig.postImpactPause));
    return steps;
  }

  List<AnimationStep> _choreographTurnStarted(String unitId) {
    // Clear any stale tendril left over from a previous turn (e.g. when a skill emitted
    // SkillUsed but no follow-up PositionSwapped because the swap was a no-op). Also clear the
    // pending bookkeeping.
    _pendingTendrilAttackerId = null;

    return [
      const ClearAllTendrilsStep(),
      HighlightUnitStep(unitId),
      StatsDisplayStep(unitId),
      TurnStartPulseStep(unitId),
      const WaitStep(BattleAnimationConfig.turnStartedPause),
    ];
  }

  List<AnimationStep> _choreographTurnSkipped(String unitId) {
    return [
      DamageNumberStep(
        unitId: unitId,
        info: const BattleDamageInfo(
          damage: 0,
          isCritical: false,
          wasDodged: false,
          isSkipped: true,
        ),
      ),
      const WaitStep(BattleAnimationConfig.turnSkippedPause),
    ];
  }

  List<AnimationStep> _choreographDamageDealt(DamageDealt event) {
    final attacker = _displayState.displayedUnits[event.attackerId];
    final target = _displayState.displayedUnits[event.targetId];

    final oldHp = target?.currentHp ?? 0;
    final maxHp = target?.maxHp ?? 1;
    final wasNegated = event.wasDodged || event.wasParried;
    final newHp = wasNegated ? oldHp : min(oldHp - event.damage, maxHp);

    final damageInfo = BattleDamageInfo(
      damage: event.damage,
      isCritical: event.isCritical,
      wasDodged: event.wasDodged,
      wasParried: event.wasParried,
      targetSide: target?.side,
    );

    final steps = <AnimationStep>[];

    final lungeStep = _buildAttackLunge(attacker, event);
    if (lungeStep != null) {
      steps.add(lungeStep);
    }

    final projectileStep = _buildAttackProjectile(attacker, event);
    final isInstantOverlayProjectile = projectileStep.isInstantOnTarget;

    steps.add(projectileStep);

    if (!wasNegated && !isInstantOverlayProjectile) {
      steps.add(
        HitstopStep(
          event.isCritical
              ? BattleAnimationConfig.hitstopCritical
              : BattleAnimationConfig.hitstopNormal,
        ),
      );
    }

    final impactSteps = <AnimationStep>[
      if (!wasNegated) ...[
        FlashStep(unitId: event.targetId, flashType: FlashType.white),
        ShakeStep(unitId: event.targetId, isCritical: event.isCritical),
        HapticStep(
          event.isCritical ? HapticIntensity.medium : HapticIntensity.light,
        ),
      ],
      if (event.isCritical && !event.isKillShot) const ScreenShakeStep(),
      DamageNumberStep(unitId: event.targetId, info: damageInfo),
      if (!wasNegated)
        ApplyStateStep(() {
          final currentTarget = _displayState.displayedUnits[event.targetId];
          if (currentTarget != null) {
            _displayState.displayedUnits[event.targetId] = currentTarget
                .copyWith(
                  currentHp: newHp,
                );
          }
        }),
      if (!wasNegated)
        HpDrainStep(
          unitId: event.targetId,
          fromHp: oldHp,
          toHp: newHp,
          maxHp: maxHp,
        ),
      if (event.isKillShot)
        ApplyStateStep(() {
          _displayState.dyingUnitIds.add(event.targetId);
        }),
    ];

    steps
      ..add(ParallelStep(impactSteps))
      ..add(const WaitStep(BattleAnimationConfig.postImpactPause));
    return steps;
  }

  AnimationStep? _buildAttackLunge(BattleUnit? attacker, DamageDealt event) {
    if (attacker == null) {
      return null;
    }

    final lungeType =
        attacker.classAttackConfig.lungeStyle == AttackLungeStyle.cast
        ? LungeType.cast
        : LungeType.melee;

    return LungeStep(
      unitId: event.attackerId,
      targetUnitId: event.targetId,
      lungeType: lungeType,
    );
  }

  ProjectileStep _buildAttackProjectile(
    BattleUnit? attacker,
    DamageDealt event,
  ) {
    if (attacker == null) {
      return _buildFallbackProjectile(event);
    }

    final config = attacker.classAttackConfig;
    final projectileType = switch (config.projectileStyle) {
      AttackProjectileStyle.melee => ProjectileType.meleeProjectile,
      AttackProjectileStyle.magic => ProjectileType.magicProjectile,
      AttackProjectileStyle.arrow => ProjectileType.arrowProjectile,
      AttackProjectileStyle.claws => ProjectileType.clawsProjectile,
    };

    final isInstant = config.projectileStyle == AttackProjectileStyle.claws;
    final isArc = config.projectileStyle == AttackProjectileStyle.arrow;

    return ProjectileStep(
      fromUnitId: isInstant ? event.targetId : event.attackerId,
      toUnitId: event.targetId,
      projectileType: projectileType,
      isInstantOnTarget: isInstant,
      isArc: isArc,
      duration: Duration(milliseconds: isInstant ? 250 : 300),
    );
  }

  ProjectileStep _buildFallbackProjectile(DamageDealt event) {
    final type = event.damageType == DamageType.magical
        ? ProjectileType.magicProjectile
        : ProjectileType.meleeProjectile;
    return ProjectileStep(
      fromUnitId: event.attackerId,
      toUnitId: event.targetId,
      projectileType: type,
      duration: const Duration(milliseconds: 300),
    );
  }

  List<AnimationStep> _choreographHealingApplied(HealingApplied event) {
    final target = _displayState.displayedUnits[event.targetId];
    final oldHp = target?.currentHp ?? 0;
    final maxHp = target?.maxHp ?? 1;
    final newHp = (oldHp + event.amount).clamp(0, maxHp);

    final healInfo = BattleDamageInfo(
      damage: event.amount,
      isCritical: false,
      wasDodged: false,
      isHeal: true,
      targetSide: target?.side,
    );

    return [
      LungeStep(
        unitId: event.healerId,
        targetUnitId: event.targetId,
        lungeType: LungeType.cast,
      ),
      ProjectileStep(
        fromUnitId: event.healerId,
        toUnitId: event.targetId,
        projectileType: ProjectileType.magicProjectile,
        duration: const Duration(milliseconds: 280),
      ),
      ParallelStep([
        FlashStep(unitId: event.targetId, flashType: FlashType.green),
        AuraPulseStep(unitId: event.targetId, auraType: AuraType.green),
        const HapticStep(HapticIntensity.light),
        DamageNumberStep(unitId: event.targetId, info: healInfo),
        ApplyStateStep(() {
          final currentTarget = _displayState.displayedUnits[event.targetId];
          if (currentTarget != null) {
            _displayState.displayedUnits[event.targetId] = currentTarget
                .copyWith(
                  currentHp: newHp,
                );
          }
        }),
        HpDrainStep(
          unitId: event.targetId,
          fromHp: oldHp,
          toHp: newHp,
          maxHp: maxHp,
        ),
      ]),
      const WaitStep(BattleAnimationConfig.postImpactPause),
    ];
  }

  List<AnimationStep> _choreographEffectTriggered(EffectTriggered event) {
    final steps = <AnimationStep>[];

    if (event.damage != null && event.damage! > 0) {
      final target = _displayState.displayedUnits[event.unitId];
      final oldHp = target?.currentHp ?? 0;
      final maxHp = target?.maxHp ?? 1;
      final newHp = min(oldHp - event.damage!, maxHp);

      steps.addAll([
        ParallelStep([
          FlashStep(unitId: event.unitId, flashType: FlashType.purple),
          ShakeStep(unitId: event.unitId),
          DamageNumberStep(
            unitId: event.unitId,
            info: BattleDamageInfo(
              damage: event.damage!,
              isCritical: false,
              wasDodged: false,
              targetSide: target?.side,
            ),
          ),
          ApplyStateStep(() {
            final currentTarget = _displayState.displayedUnits[event.unitId];
            if (currentTarget != null) {
              _displayState.displayedUnits[event.unitId] = currentTarget
                  .copyWith(
                    currentHp: newHp,
                  );
            }
          }),
          HpDrainStep(
            unitId: event.unitId,
            fromHp: oldHp,
            toHp: newHp,
            maxHp: maxHp,
          ),
        ]),
        const WaitStep(BattleAnimationConfig.effectPause),
      ]);
    } else {
      steps.add(const WaitStep(BattleAnimationConfig.effectPause));
    }

    return steps;
  }

  List<AnimationStep> _choreographUnitDefeated(UnitDefeated event) {
    return [
      const HapticStep(HapticIntensity.heavy),
      DeathStep(event.unitId),
      ApplyStateStep(() {
        _displayState.dyingUnitIds.remove(event.unitId);
      }),
      const WaitStep(BattleAnimationConfig.unitDefeatedPause),
    ];
  }

  List<AnimationStep> _choreographPositionSwapped(PositionSwapped event) {
    final steps = <AnimationStep>[
      ApplyStateStep(() {
        final unit = _displayState.displayedUnits[event.unitId];
        final target = _displayState.displayedUnits[event.targetId];
        if (unit != null) {
          _displayState.displayedUnits[event.unitId] = unit.copyWith(
            position: event.unitNewPosition,
          );
        }
        if (target != null) {
          _displayState.displayedUnits[event.targetId] = target.copyWith(
            position: event.targetNewPosition,
          );
        }
      }),
      const WaitStep(BattleAnimationConfig.positionSwappedPause),
    ];

    final pendingAttackerId = _pendingTendrilAttackerId;
    if (pendingAttackerId != null) {
      _pendingTendrilAttackerId = null;
      steps.add(
        TendrilReleaseStep(
          attackerId: pendingAttackerId,
          duration: const Duration(milliseconds: 200),
        ),
      );
    }

    return steps;
  }

  List<AnimationStep> _choreographFormationShifted(FormationShifted event) {
    return [
      ApplyStateStep(() {
        for (final entry in event.newPositions.entries) {
          final unit = _displayState.displayedUnits[entry.key];
          if (unit != null) {
            _displayState.displayedUnits[entry.key] = unit.copyWith(
              position: entry.value,
            );
          }
        }
      }),
      const WaitStep(BattleAnimationConfig.formationShiftedPause),
    ];
  }

  List<AnimationStep> _choreographStatusRemoved(StatusRemoved event) {
    return [
      ApplyStateStep(() {
        final unit = _displayState.displayedUnits[event.unitId];
        if (unit == null) {
          return;
        }
        final updatedEffects = unit.activeEffects
            .where((effect) => effect.id != event.removedEffectId)
            .toList();
        _displayState.displayedUnits[event.unitId] = unit.copyWith(
          activeEffects: updatedEffects,
        );
      }),
      DamageNumberStep(
        unitId: event.unitId,
        info: const BattleDamageInfo(
          damage: 0,
          isCritical: false,
          wasDodged: false,
          isPurified: true,
        ),
      ),
      FlashStep(unitId: event.unitId, flashType: FlashType.green),
      AuraPulseStep(unitId: event.unitId, auraType: AuraType.green),
      const WaitStep(BattleAnimationConfig.statusRemovedPause),
    ];
  }

  List<AnimationStep> _choreographSkillUsed(SkillUsed event) {
    if (event.targetId != null && _isPullSkill(event.skillId)) {
      _pendingTendrilAttackerId = event.casterId;
      return [
        TendrilExtendStep(
          attackerId: event.casterId,
          targetId: event.targetId!,
          duration: const Duration(milliseconds: 300),
        ),
      ];
    }

    final caster = _displayState.displayedUnits[event.casterId];
    final casterName = caster?.name ?? event.casterId;
    final calloutText = '$casterName used ${event.skillName}';

    return [
      SetBattleStatusTextStep(calloutText),
      const WaitStep(BattleAnimationConfig.skillUsedPause),
      const ClearBattleStatusTextStep(),
    ];
  }

  List<AnimationStep> _choreographEffectApplied(EffectApplied event) {
    final auraType = _resolveAuraType(event);
    final flashType = auraType == AuraType.purple
        ? FlashType.purple
        : FlashType.green;

    final steps = <AnimationStep>[];
    final projectile = _buildEffectProjectile(event);
    if (projectile != null) {
      steps.add(projectile);
    }

    steps
      ..add(
        ApplyStateStep(() {
          final target = _displayState.displayedUnits[event.targetId];
          if (target == null) {
            return;
          }
          final updatedEffects = List<ActiveEffect>.from(target.activeEffects);
          final existingEffectIndex = updatedEffects.indexWhere(
            (effect) => effect.id == event.effectId,
          );
          if (existingEffectIndex >= 0) {
            final existingEffect = updatedEffects[existingEffectIndex];
            updatedEffects[existingEffectIndex] = existingEffect.copyWith(
              remainingTurns: 1,
            );
          } else {
            if (event.activeEffect != null) {
              updatedEffects.add(event.activeEffect!);
            }
          }
          _displayState.displayedUnits[event.targetId] = target.copyWith(
            activeEffects: updatedEffects,
          );
        }),
      )
      ..add(
        ParallelStep([
          FlashStep(unitId: event.targetId, flashType: flashType),
          AuraPulseStep(unitId: event.targetId, auraType: auraType),
        ]),
      )
      ..add(const WaitStep(BattleAnimationConfig.effectPause));
    return steps;
  }

  AuraType _resolveAuraType(EffectApplied event) {
    if (event.category == EffectCategory.debuff ||
        event.category == EffectCategory.crowdControl) {
      return AuraType.purple;
    }

    final hint = event.activeEffect?.visualHint ?? EffectVisualHint.general;
    return switch (hint) {
      EffectVisualHint.offensive => AuraType.gold,
      EffectVisualHint.defensive => AuraType.blue,
      EffectVisualHint.general => AuraType.green,
    };
  }

  AnimationStep? _buildEffectProjectile(EffectApplied event) {
    if (event.sourceId == event.targetId) {
      return null;
    }

    if (event.deliveryMode != EffectDeliveryMode.projectile) {
      return null;
    }

    return ProjectileStep(
      fromUnitId: event.sourceId,
      toUnitId: event.targetId,
      projectileType: ProjectileType.magicProjectile,
      duration: const Duration(milliseconds: 270),
    );
  }

  List<AnimationStep> _choreographEffectExpired(EffectExpired event) {
    return [
      ApplyStateStep(() {
        final unit = _displayState.displayedUnits[event.unitId];
        if (unit == null) {
          return;
        }
        final updatedEffects = unit.activeEffects
            .where((effect) => effect.id != event.effectId)
            .toList();
        _displayState.displayedUnits[event.unitId] = unit.copyWith(
          activeEffects: updatedEffects,
        );
      }),
      const WaitStep(BattleAnimationConfig.effectExpiredPause),
    ];
  }
}
