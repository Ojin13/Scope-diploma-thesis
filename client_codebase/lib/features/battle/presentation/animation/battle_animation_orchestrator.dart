import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_display_state.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';
import 'package:scope/features/battle/presentation/animation/battle_event_choreographer.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';

class BattleAnimationOrchestrator {
  BattleAnimationOrchestrator({
    required BattleUnitRegistry registry,
    required BattleAnimationDisplayState displayState,
    required BattleEventChoreographer choreographer,
    required VoidCallback onStateUpdate,
    required VoidCallback onComplete,
    required bool Function() isMounted,
  }) : _registry = registry,
       _displayState = displayState,
       _choreographer = choreographer,
       _onStateUpdate = onStateUpdate,
       _onComplete = onComplete,
       _isMounted = isMounted;

  final BattleUnitRegistry _registry;
  final BattleAnimationDisplayState _displayState;
  final BattleEventChoreographer _choreographer;
  final VoidCallback _onStateUpdate;
  final VoidCallback _onComplete;
  final bool Function() _isMounted;
  final Random _random = Random();

  int _generation = 0;
  bool _isRunning = false;

  // Whether an animation sequence is currently in progress.
  bool get isRunning => _isRunning;

  Future<void> processQueue(List<BattleEvent> events) async {
    cancel();
    final gen = ++_generation;
    _isRunning = true;

    for (var i = 0; i < events.length; i++) {
      if (gen != _generation || !_isMounted()) return;

      if (events[i] case final DamageDealt damageEvent) {
        final damageBatch = _collectDamageBatch(events, i, damageEvent);
        if (damageBatch.length > 1) {
          final steps = _choreographer.choreographDamageBatch(damageBatch);
          for (final step in steps) {
            if (gen != _generation || !_isMounted()) return;
            await _executeStep(step, gen);
          }
          i += damageBatch.length - 1;
          continue;
        }
      }

      final steps = _choreographer.choreograph(events[i]);

      if (steps.isEmpty) {
        _applyInstantEvent(events[i]);
        while (i + 1 < events.length &&
            _choreographer.choreograph(events[i + 1]).isEmpty) {
          i++;
          _applyInstantEvent(events[i]);
        }
        _onStateUpdate();
        continue;
      }

      // Eagerly apply any trailing instant events (e.g. TimelineChanged) so they land in the same
      // frame as the first choreographed step. This ensures the turn order bar slides in parallel
      // with the unit highlight rather than waiting until after all steps finish.
      while (i + 1 < events.length &&
          _choreographer.choreograph(events[i + 1]).isEmpty) {
        i++;
        _applyInstantEvent(events[i]);
      }

      for (final step in steps) {
        if (gen != _generation || !_isMounted()) return;
        await _executeStep(step, gen);
      }
    }

    if (gen == _generation && _isMounted()) {
      _isRunning = false;
      _onComplete();
    }
  }

  // Cancel any in-progress animation sequence.
  void cancel() {
    _generation++;
    _isRunning = false;
    _displayState.battlefieldShakeOffset = Offset.zero;
    _displayState.battleStatusText = null;
  }

  void _applyInstantEvent(BattleEvent event) {
    switch (event) {
      case TimelineChanged(:final preview):
        _displayState.displayedTimeline = preview;
      case ChargesChanged(:final unitId, :final newCharges):
        final unit = _displayState.displayedUnits[unitId];
        if (unit != null) {
          _displayState.displayedUnits[unitId] = unit.copyWith(
            currentCharges: newCharges,
          );
        }
      case BattleEnded():
        break;
      default:
        // Non-zero-duration events should not reach here.
        break;
    }
  }

  Future<void> _executeStep(AnimationStep step, int gen) async {
    if (gen != _generation || !_isMounted()) return;

    switch (step) {
      case WaitStep(:final duration):
        await Future<void>.delayed(duration);

      case ApplyStateStep(:final apply):
        apply();
        _onStateUpdate();

      case HighlightUnitStep(:final unitId):
        _displayState.highlightedUnitId = unitId;
        _onStateUpdate();

      case StatsDisplayStep(:final unitId):
        _displayState.statsDisplayUnitId = unitId;
        _onStateUpdate();

      case TimelineUpdateStep(:final preview):
        if (preview is List<TimelineEntry>) {
          _displayState.displayedTimeline = preview;
          _onStateUpdate();
        }

      case HpDrainStep(:final unitId, :final fromHp, :final toHp, :final maxHp):
        final controller = _registry.getController(unitId);
        controller?.animateHpDrain(fromHp: fromHp, toHp: toHp, maxHp: maxHp);

      case DamageNumberStep(:final unitId, :final info):
        _registry.getController(unitId)?.showDamageNumber(info);

      case SetBattleStatusTextStep(:final text):
        _displayState.battleStatusText = text;
        _onStateUpdate();

      case ClearBattleStatusTextStep():
        _displayState.battleStatusText = null;
        _onStateUpdate();

      case ShakeStep(:final unitId, :final isCritical):
        final controller = _registry.getController(unitId);
        if (controller != null) {
          await controller.shake(isCritical: isCritical);
        }

      case FlashStep(:final unitId, :final flashType):
        final controller = _registry.getController(unitId);
        controller?.flash(flashType);

      case HapticStep(:final intensity):
        switch (intensity) {
          case HapticIntensity.light:
            await HapticFeedback.lightImpact();
          case HapticIntensity.medium:
            await HapticFeedback.mediumImpact();
          case HapticIntensity.heavy:
            await HapticFeedback.heavyImpact();
        }

      case ProjectileStep(
        :final fromUnitId,
        :final toUnitId,
        :final projectileType,
        :final isArc,
        :final isInstantOnTarget,
        :final duration,
      ):
        final overlay = _registry.projectileOverlay;
        if (overlay != null) {
          final from = isInstantOnTarget
              ? _registry.getUnitPosition(toUnitId)
              : _registry.getUnitPosition(fromUnitId);
          final to = _registry.getUnitPosition(toUnitId);
          if (from != null && to != null) {
            await overlay.fireProjectile(
              from: from,
              to: to,
              projectileType: projectileType,
              isArc: isArc,
              isInstantOnTarget: isInstantOnTarget,
              duration: duration,
            );
          }
        }

      case LungeStep(:final unitId, :final targetUnitId, :final lungeType):
        final controller = _registry.getController(unitId);
        if (controller != null) {
          final targetOffset = _registry.getUnitPosition(targetUnitId);
          await controller.lunge(
            lungeType: lungeType,
            targetOffset: targetOffset,
          );
        }

      case HitstopStep(:final duration):
        await Future<void>.delayed(duration);

      case TurnStartPulseStep(:final unitId):
        final controller = _registry.getController(unitId);
        if (controller != null) {
          await controller.playTurnStartIndicator();
        }

      case AuraPulseStep(:final unitId, :final auraType):
        final controller = _registry.getController(unitId);
        if (controller != null) {
          await controller.pulseAura(auraType);
        }

      case DeathStep(:final unitId):
        final controller = _registry.getController(unitId);
        if (controller != null) {
          await controller.playDeath();
        }

      case ScreenShakeStep(:final intense):
        await _runScreenShake(gen: gen, intense: intense);

      case ParallelStep(:final steps):
        await Future.wait(
          steps.map((s) => _executeStep(s, gen)),
        );

      case TendrilExtendStep(
        :final attackerId,
        :final targetId,
        :final duration,
      ):
        final overlay = _registry.tendrilOverlay;
        if (overlay != null) {
          await overlay.attachTendril(
            attackerId: attackerId,
            targetId: targetId,
            extendDuration: duration,
          );
        }

      case TendrilReleaseStep(:final attackerId, :final duration):
        final overlay = _registry.tendrilOverlay;
        if (overlay != null) {
          await overlay.releaseTendril(
            attackerId: attackerId,
            retractDuration: duration,
          );
        }

      case ClearAllTendrilsStep():
        _registry.tendrilOverlay?.clearAll();
    }
  }

  Future<void> _runScreenShake({
    required int gen,
    required bool intense,
  }) async {
    final total = BattleAnimationConfig.screenShakeDuration.inMilliseconds;
    final amplitude = intense
        ? BattleAnimationConfig.screenShakeAmplitudeStrong
        : BattleAnimationConfig.screenShakeAmplitude;

    var elapsed = 0;
    while (elapsed < total) {
      if (gen != _generation || !_isMounted()) {
        return;
      }

      final t = elapsed / total;
      final decay = 1 - t;
      final dx = (_random.nextDouble() * 2 - 1) * amplitude * decay;
      final dy = (_random.nextDouble() * 2 - 1) * amplitude * 0.5 * decay;

      _displayState.battlefieldShakeOffset = Offset(dx, dy);
      _onStateUpdate();

      await Future<void>.delayed(BattleAnimationConfig.screenShakeFrame);
      elapsed += BattleAnimationConfig.screenShakeFrame.inMilliseconds;
    }

    if (gen == _generation && _isMounted()) {
      _displayState.battlefieldShakeOffset = Offset.zero;
      _onStateUpdate();
    }
  }

  List<DamageDealt> _collectDamageBatch(
    List<BattleEvent> events,
    int startIndex,
    DamageDealt first,
  ) {
    final batch = <DamageDealt>[first];
    final seenTargets = <String>{first.targetId};
    var index = startIndex + 1;

    while (index < events.length) {
      final next = events[index];
      if (next is! DamageDealt) {
        break;
      }
      if (next.attackerId != first.attackerId) {
        break;
      }
      // Only batch events targeting different units (AoE). Consecutive attacks on the same target
      // (e.g. from auto-battle speed advantage) must play as separate animations to keep HP
      // tracking correct.
      if (seenTargets.contains(next.targetId)) {
        break;
      }
      seenTargets.add(next.targetId);
      batch.add(next);
      index++;
    }

    return batch;
  }
}
