import 'dart:math';

import 'package:flutter/material.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_animation_controller.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';
import 'package:scope/features/battle/presentation/models/battle_damage_info.dart';
import 'package:scope/features/battle/presentation/widgets/animated_hp_bar.dart';

class DamageEntry {
  const DamageEntry({required this.id, required this.info});
  final int id;
  final BattleDamageInfo info;
}

mixin BattleUnitAnimationMixin<T extends StatefulWidget>
    on State<T>, TickerProviderStateMixin<T>
    implements BattleUnitAnimationController {
  BattleUnitRegistry get unitRegistry;
  String get animationUnitId;
  bool get isPlayerSide;
  GlobalKey get unitKey;
  GlobalKey<AnimatedHpBarState> get hpBarKey;

  AnimationController? _shakeCtrl;
  AnimationController? _flashCtrl;
  AnimationController? _lungeCtrl;

  double _shakeOffset = 0;
  double _flashOpacity = 0;
  Color _flashColor = Colors.white;
  Offset _lungeOffset = Offset.zero;

  final List<DamageEntry> _damageEntries = [];
  int _damageIdCounter = 0;

  // Current horizontal shake offset for Transform.translate.
  double get shakeOffset => _shakeOffset;

  // Current flash overlay opacity.
  double get flashOpacity => _flashOpacity;

  Color get flashColor => _flashColor;

  Offset get lungeOffset => _lungeOffset;

  List<DamageEntry> get damageEntries => _damageEntries;

  void registerUnit() {
    unitRegistry.register(animationUnitId, this, unitKey);
  }

  // Unregister a unit ID from the registry (e.g. on dispose or ID change).
  void unregisterUnit(String unitId) {
    unitRegistry.unregister(unitId);
  }

  // Dispose all shared animation controllers. Call from State.dispose before calling
  // super.dispose().
  void disposeAnimationControllers() {
    _shakeCtrl?.dispose();
    _flashCtrl?.dispose();
    _lungeCtrl?.dispose();
  }

  @override
  void showDamageNumber(BattleDamageInfo info) {
    final id = _damageIdCounter++;
    setState(() {
      _damageEntries.add(DamageEntry(id: id, info: info));
    });
  }

  void removeDamageEntry(int id) {
    setState(() {
      _damageEntries.removeWhere((entry) => entry.id == id);
    });
  }

  @override
  void animateHpDrain({
    required int fromHp,
    required int toHp,
    required int maxHp,
  }) {
    final targetFraction = maxHp > 0 ? (toHp / maxHp).clamp(0.0, 1.0) : 0.0;
    hpBarKey.currentState?.animateTo(targetFraction);
  }

  @override
  Future<void> shake({bool isCritical = false}) async {
    if (!mounted) {
      return;
    }

    _shakeCtrl?.dispose();

    final duration = isCritical
        ? BattleAnimationConfig.critShakeDuration
        : BattleAnimationConfig.shakeDuration;
    final intensity = isCritical
        ? BattleAnimationConfig.critShakeIntensity
        : BattleAnimationConfig.shakeIntensity;

    _shakeCtrl = AnimationController(vsync: this, duration: duration);

    _shakeCtrl!.addListener(() {
      if (!mounted) {
        return;
      }
      final t = _shakeCtrl!.value;
      final decay = 1.0 - t;
      final oscillation = sin(t * pi * 7) * intensity * decay;
      setState(() {
        _shakeOffset = oscillation;
      });
    });

    _shakeCtrl!.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {
          _shakeOffset = 0;
        });
      }
    });

    try {
      await _shakeCtrl!.forward().orCancel;
    } on TickerCanceled {
      // Widget was disposed while animation was running.
      return;
    }
  }

  @override
  void flash(FlashType flashType) {
    _flashCtrl?.dispose();
    _flashCtrl = AnimationController(
      vsync: this,
      duration: BattleAnimationConfig.flashDuration,
    );

    _flashColor = switch (flashType) {
      FlashType.white => Colors.white,
      FlashType.green => Colors.greenAccent,
      FlashType.purple => Colors.purpleAccent,
    };

    _flashCtrl!
      ..addListener(() {
        if (!mounted) {
          return;
        }
        final t = _flashCtrl!.value;
        final opacity = t < 0.5 ? t * 2 * 0.65 : (1.0 - t) * 2 * 0.65;
        setState(() {
          _flashOpacity = opacity;
        });
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() {
            _flashOpacity = 0;
          });
        }
      })
      ..forward();
  }

  // Lunge

  // Compute the lunge destination offset. Called by lunge before starting the animation. Each
  // widget provides its own targeting logic.
  Offset calculateLungeTarget(LungeType lungeType, Offset? targetOffset);

  @override
  Future<void> lunge({
    required LungeType lungeType,
    required Offset? targetOffset,
  }) async {
    if (!mounted) {
      return;
    }

    _lungeCtrl?.dispose();
    _lungeCtrl = AnimationController(
      vsync: this,
      duration: BattleAnimationConfig.lungeDuration,
    );

    final lungeTarget = calculateLungeTarget(lungeType, targetOffset);

    _lungeCtrl!.addListener(() {
      if (!mounted) {
        return;
      }
      final t = _lungeCtrl!.value;
      final factor = t < 0.5
          ? Curves.easeOut.transform(t * 2)
          : 1 - Curves.easeIn.transform((t - 0.5) * 2);
      setState(() {
        _lungeOffset = lungeTarget * factor;
      });
    });

    _lungeCtrl!.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {
          _lungeOffset = Offset.zero;
        });
      }
    });

    try {
      await _lungeCtrl!.forward().orCancel;
    } on TickerCanceled {
      // Widget was disposed while animation was running.
      return;
    }
  }

  @override
  Future<void> playTurnStartIndicator() async {
    // No turn-start pulse by default (boss phase auto-plays). Override in widgets that need it.
  }

  @override
  Future<void> pulseAura(AuraType auraType) async {
    // No aura pulse by default. Override in widgets that need it.
  }

  @override
  Future<void> playDeath() async {
    // Simple death: flash and shake for impact but keep the unit visible. Override in widgets
    // that need a full collapse/fade animation.
    flash(FlashType.white);
    await Future<void>.delayed(BattleAnimationConfig.deathFlashHold);
    await shake(isCritical: true);
  }

  // Reset

  // Override to reset widget-specific animation controllers and state (e.g. turnStart, aura,
  // death). Called at the end of resetAnimations.
  void resetAdditionalAnimations() {
    // No-op by default.
  }

  @override
  void resetAnimations() {
    _shakeCtrl?.reset();
    _flashCtrl?.reset();
    _lungeCtrl?.reset();

    if (mounted) {
      setState(() {
        _shakeOffset = 0;
        _flashOpacity = 0;
        _lungeOffset = Offset.zero;
        _damageEntries.clear();
      });
    }

    resetAdditionalAnimations();
  }
}
