import 'dart:math';

import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_animation_mixin.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';
import 'package:scope/features/battle/presentation/helpers/effect_visual_helper.dart';
import 'package:scope/features/battle/presentation/widgets/animated_damage_text.dart';
import 'package:scope/features/battle/presentation/widgets/animated_hp_bar.dart';
import 'package:scope/features/battle/presentation/widgets/battle_letter_fallback.dart';
import 'package:scope/features/battle/presentation/widgets/target_arrow_indicator.dart';
import 'package:scope_design/scope_design.dart';

class BattlefieldUnitSquare extends StatefulWidget {
  const BattlefieldUnitSquare({
    required this.unit,
    required this.isPlayerSide,
    required this.unitRegistry,
    this.isActiveUnit = false,
    this.isValidTarget = false,
    this.isTargetingActive = false,
    this.isInspected = false,
    this.formationScale = 1.0,
    this.onTap,
    super.key,
  });

  final BattleUnit unit;
  final bool isPlayerSide;
  final BattleUnitRegistry unitRegistry;
  final bool isActiveUnit;
  final bool isValidTarget;
  final bool isTargetingActive;
  final bool isInspected;

  // Visual scale applied to the sprite only (not the HP bar/effects stack above). Used by
  // FormationRow to enlarge surviving units as teammates fall.
  final double formationScale;
  final VoidCallback? onTap;

  static const double squareSize = 90;

  @override
  State<BattlefieldUnitSquare> createState() => _BattlefieldUnitSquareState();
}

class _BattlefieldUnitSquareState extends State<BattlefieldUnitSquare>
    with
        TickerProviderStateMixin,
        BattleUnitAnimationMixin<BattlefieldUnitSquare> {
  final GlobalKey _unitKey = GlobalKey();
  final GlobalKey<AnimatedHpBarState> _hpBarKey = GlobalKey();

  AnimationController? _turnStartController;
  AnimationController? _auraController;
  AnimationController? _deathController;
  double _turnStartGlowOpacity = 0;
  double _auraOpacity = 0;
  double _auraScale = 1;
  Color _auraColor = Colors.transparent;
  double _deathOpacity = 1;
  double _deathYOffset = 0;
  bool _isDeathAnimationComplete = false;

  @override
  BattleUnitRegistry get unitRegistry => widget.unitRegistry;

  @override
  String get animationUnitId => widget.unit.id;

  @override
  bool get isPlayerSide => widget.isPlayerSide;

  @override
  GlobalKey get unitKey => _unitKey;

  @override
  GlobalKey<AnimatedHpBarState> get hpBarKey => _hpBarKey;

  // Lifecycle

  @override
  void initState() {
    super.initState();
    registerUnit();
  }

  @override
  void didUpdateWidget(covariant BattlefieldUnitSquare oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.unit.id != widget.unit.id) {
      unregisterUnit(oldWidget.unit.id);
      registerUnit();
    }
  }

  @override
  void dispose() {
    unregisterUnit(widget.unit.id);
    disposeAnimationControllers();
    _turnStartController?.dispose();
    _auraController?.dispose();
    _deathController?.dispose();
    super.dispose();
  }

  @override
  Offset calculateLungeTarget(LungeType lungeType, Offset? targetOffset) {
    if (lungeType == LungeType.cast || targetOffset == null) {
      final direction = isPlayerSide ? 1.0 : -1.0;
      return Offset(
        BattleAnimationConfig.lungeRangedBobDistance * direction,
        0,
      );
    }

    final myPos = unitRegistry.getUnitPosition(animationUnitId);
    if (myPos == null) {
      return Offset.zero;
    }
    final delta = targetOffset - myPos;
    final distance = delta.distance;
    if (distance <= 0) {
      return Offset.zero;
    }
    const maxDistance = BattleAnimationConfig.lungeMeleeDistancePx;
    final clamped = min(maxDistance, distance * 0.35);
    return delta / distance * clamped;
  }

  @override
  Future<void> playTurnStartIndicator() async {
    if (!mounted) {
      return;
    }

    _turnStartController?.dispose();
    _turnStartController = AnimationController(
      vsync: this,
      duration: BattleAnimationConfig.turnStartPulseDuration,
    );

    _turnStartController!.addListener(() {
      if (!mounted) {
        return;
      }
      final t = _turnStartController!.value;
      final pulse = sin(t * pi);
      setState(() {
        _turnStartGlowOpacity = pulse * 0.7;
      });
    });

    _turnStartController!.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {
          _turnStartGlowOpacity = 0;
        });
      }
    });

    try {
      await _turnStartController!.forward().orCancel;
    } on TickerCanceled {
      // Widget was disposed while animation was running.
      return;
    }
  }

  @override
  Future<void> pulseAura(AuraType auraType) async {
    if (!mounted) {
      return;
    }

    _auraController?.dispose();
    _auraController = AnimationController(
      vsync: this,
      duration: BattleAnimationConfig.auraPulseDuration,
    );

    _auraColor = switch (auraType) {
      AuraType.gold => Colors.amberAccent,
      AuraType.purple => Colors.purpleAccent,
      AuraType.blue => Colors.lightBlueAccent,
      AuraType.green => Colors.greenAccent,
    };

    _auraController!.addListener(() {
      if (!mounted) {
        return;
      }
      final t = _auraController!.value;
      final pulse = sin(t * pi);
      const scaleRange = BattleAnimationConfig.auraPulseScale - 1;
      setState(() {
        _auraOpacity = pulse * 0.45;
        _auraScale = 1 + (scaleRange * Curves.easeOutBack.transform(t));
      });
    });

    _auraController!.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {
          _auraOpacity = 0;
          _auraScale = 1;
        });
      }
    });

    try {
      await _auraController!.forward().orCancel;
    } on TickerCanceled {
      // Widget was disposed while animation was running.
      return;
    }
  }

  @override
  Future<void> playDeath() async {
    if (_isDeathAnimationComplete) {
      return;
    }

    flash(FlashType.white);
    await Future<void>.delayed(BattleAnimationConfig.deathFlashHold);
    await shake(isCritical: true);
    if (!mounted) {
      return;
    }

    _deathController?.dispose();
    _deathController = AnimationController(
      vsync: this,
      duration: BattleAnimationConfig.deathCollapseDuration,
    );

    _deathController!
      ..addListener(() {
        if (!mounted) {
          return;
        }
        final t = Curves.easeOut.transform(_deathController!.value);
        setState(() {
          _deathYOffset = -BattlefieldUnitSquare.squareSize * t;
          _deathOpacity = 1 - t;
        });
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _isDeathAnimationComplete = true;
          if (mounted) {
            setState(() {
              _deathOpacity = 0;
            });
          }
        }
      });

    try {
      await _deathController!.forward().orCancel;
    } on TickerCanceled {
      // Widget was disposed while animation was running.
      return;
    }
  }

  @override
  void resetAdditionalAnimations() {
    _turnStartController?.reset();
    _auraController?.reset();
    _deathController?.reset();
    _isDeathAnimationComplete = false;

    if (mounted) {
      setState(() {
        _turnStartGlowOpacity = 0;
        _auraOpacity = 0;
        _auraScale = 1;
        _deathOpacity = 1;
        _deathYOffset = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final fraction = widget.unit.maxHp > 0
        ? (widget.unit.currentHp / widget.unit.maxHp).clamp(0.0, 1.0)
        : 0.0;

    final square = Stack(
      children: [
        if (_auraOpacity > 0)
          Positioned.fill(
            child: IgnorePointer(
              child: Transform.scale(
                scale: _auraScale,
                child: Container(
                  decoration: BoxDecoration(
                    color: _auraColor.withValues(alpha: _auraOpacity),
                    borderRadius: BorderRadius.circular(
                      AppRadius.minimumRadius,
                    ),
                  ),
                ),
              ),
            ),
          ),

        SizedBox(
          width: BattlefieldUnitSquare.squareSize,
          height: BattlefieldUnitSquare.squareSize,
          child: _UnitContent(
            imagePath: widget.unit.imagePath,
            name: widget.unit.name,
          ),
        ),
        if (_turnStartGlowOpacity > 0)
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
                  border: Border.all(
                    color: Colors.white.withValues(
                      alpha: _turnStartGlowOpacity,
                    ),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
        if (flashOpacity > 0)
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  color: flashColor.withValues(alpha: flashOpacity),
                  borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
                ),
              ),
            ),
          ),
      ],
    );

    final activeScale = widget.isActiveUnit ? 1.3 : 1.0;

    return SizedBox(
      width: BattlefieldUnitSquare.squareSize,
      child: AnimatedScale(
        scale: activeScale,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: Transform.translate(
          offset: Offset(shakeOffset, _deathYOffset) + lungeOffset,
          child: Opacity(
            opacity: _deathOpacity.clamp(0.0, 1.0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 44,
                      child:
                          (widget.isTargetingActive && widget.isValidTarget) ||
                              widget.isInspected
                          ? const TargetArrowIndicator()
                          : null,
                    ),
                    if (widget.unit.activeEffects.isNotEmpty) ...[
                      _EffectIcons(effects: widget.unit.activeEffects),
                      const SizedBox(height: AppSpacing.xxs),
                    ],
                    AppText.mini(
                      '${widget.unit.currentHp}/${widget.unit.maxHp}',
                      colorType: AppColorType.textLight,
                      boldText: true,
                    ),

                    const SizedBox(height: AppSpacing.xs),
                    SizedBox(
                      width: BattlefieldUnitSquare.squareSize / 2,
                      child: AnimatedHpBar(
                        key: _hpBarKey,
                        fraction: fraction,
                        maxHp: widget.unit.maxHp,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SizedBox(
                      height:
                          BattlefieldUnitSquare.squareSize *
                          (widget.formationScale - 1),
                    ),
                    SizedBox(
                      width: BattlefieldUnitSquare.squareSize,
                      height: BattlefieldUnitSquare.squareSize,
                      child: OverflowBox(
                        alignment: Alignment.bottomCenter,
                        maxWidth:
                            BattlefieldUnitSquare.squareSize *
                            widget.formationScale,
                        maxHeight:
                            BattlefieldUnitSquare.squareSize *
                            widget.formationScale,
                        child: Transform.scale(
                          scale: widget.formationScale,
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                            key: _unitKey,
                            onTap: widget.onTap,
                            child: square,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 0,
                  left: -40,
                  right: -40,
                  bottom: 0,
                  child: IgnorePointer(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        for (final entry in damageEntries)
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            height: 44,
                            child: Center(
                              child: AnimatedDamageText(
                                key: ValueKey(entry.id),
                                info: entry.info,
                                onComplete: () => removeDamageEntry(entry.id),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UnitContent extends StatelessWidget {
  const _UnitContent({required this.imagePath, required this.name});

  final String imagePath;
  final String name;

  @override
  Widget build(BuildContext context) {
    if (imagePath.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
        child: Image.asset(
          imagePath,
          width: BattlefieldUnitSquare.squareSize,
          height: BattlefieldUnitSquare.squareSize,
          fit: BoxFit.fitHeight,
          errorBuilder: (_, _, _) => BattleLetterFallback(name: name),
        ),
      );
    }
    return BattleLetterFallback(name: name);
  }
}

class _EffectIcons extends StatelessWidget {
  const _EffectIcons({required this.effects});

  final List<ActiveEffect> effects;

  @override
  Widget build(BuildContext context) {
    const maxVisibleEffects = 4;
    final visibleEffects = effects.take(maxVisibleEffects);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: visibleEffects.map((effect) {
        final visual = resolveEffectVisual(effect);
        final backgroundColorType = effect.category == EffectCategory.buff
            ? AppColorType.primaryDeep
            : AppColorType.error;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
          child: AppContainer(
            width: 12,
            height: 12,
            backgroundColor: backgroundColorType,
            customRadius: AppRadius.minimumRadius,
            child: _EffectIcon(visual: visual),
          ),
        );
      }).toList(),
    );
  }
}

class _EffectIcon extends StatelessWidget {
  const _EffectIcon({required this.visual});

  final EffectVisualData visual;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        visual.icon,
        size: 8,
        color: Colors.white,
      ),
    );
  }
}
