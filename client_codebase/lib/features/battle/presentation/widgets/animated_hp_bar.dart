import 'package:flutter/material.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope_design/scope_design.dart';

class AnimatedHpBar extends StatefulWidget {
  const AnimatedHpBar({
    required this.fraction,
    required this.maxHp,
    this.barHeight = 8,
    super.key,
  });

  final double fraction;

  final int maxHp;

  final double barHeight;

  @override
  State<AnimatedHpBar> createState() => AnimatedHpBarState();
}

class AnimatedHpBarState extends State<AnimatedHpBar>
    with TickerProviderStateMixin {
  late AnimationController _hpController;
  late AnimationController _ghostController;
  late AnimationController _lowHpPulseController;
  late double _displayedFraction;
  late double _ghostFraction;
  double _lowHpPulseValue = 1;

  @override
  void initState() {
    super.initState();
    _displayedFraction = widget.fraction.clamp(0.0, 1.0);
    _ghostFraction = _displayedFraction;

    _hpController = AnimationController(
      vsync: this,
      duration: BattleAnimationConfig.hpDrainDuration,
    );
    _ghostController = AnimationController(
      vsync: this,
      duration: BattleAnimationConfig.ghostBarDuration,
    );
    _lowHpPulseController =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 700),
        )..addListener(() {
          if (mounted) {
            setState(() {
              _lowHpPulseValue = 0.75 + (_lowHpPulseController.value * 0.25);
            });
          }
        });
    _syncLowHpPulse();
  }

  void animateTo(double targetFraction) {
    final target = targetFraction.clamp(0.0, 1.0);
    final oldFraction = _displayedFraction;
    final oldGhost = _ghostFraction;

    // Animate real bar.
    _hpController
      ..reset()
      ..duration = BattleAnimationConfig.hpDrainDuration;

    final hpTween = Tween<double>(begin: oldFraction, end: target);
    late Animation<double> hpAnimation;
    hpAnimation = hpTween.animate(
      CurvedAnimation(parent: _hpController, curve: Curves.easeOut),
    );

    void hpListener() {
      if (mounted) {
        setState(() {
          _displayedFraction = hpAnimation.value;
        });
      }
    }

    _hpController
      ..removeListener(hpListener)
      ..addListener(hpListener)
      ..forward();

    _syncLowHpPulse(targetFraction: target);

    Future<void>.delayed(BattleAnimationConfig.ghostBarDelay).then((_) {
      if (!mounted) return;
      _ghostController
        ..reset()
        ..duration = BattleAnimationConfig.ghostBarDuration;

      final ghostTween = Tween<double>(begin: oldGhost, end: target);
      late Animation<double> ghostAnimation;
      ghostAnimation = ghostTween.animate(
        CurvedAnimation(parent: _ghostController, curve: Curves.easeOut),
      );

      void ghostListener() {
        if (mounted) {
          setState(() {
            _ghostFraction = ghostAnimation.value;
          });
        }
      }

      _ghostController
        ..removeListener(ghostListener)
        ..addListener(ghostListener)
        ..forward();
    });
  }

  void _syncLowHpPulse({double? targetFraction}) {
    final fraction = (targetFraction ?? _displayedFraction).clamp(0.0, 1.0);
    final shouldPulse = fraction <= 0.25;
    if (shouldPulse) {
      if (!_lowHpPulseController.isAnimating) {
        _lowHpPulseController.repeat(reverse: true);
      }
    } else {
      _lowHpPulseController
        ..stop()
        ..value = 1;
      _lowHpPulseValue = 1;
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedHpBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // When HP changes externally (e.g. sync from bloc state), snap to target.
    if (widget.fraction != oldWidget.fraction && !_hpController.isAnimating) {
      _displayedFraction = widget.fraction.clamp(0.0, 1.0);
      _ghostFraction = _displayedFraction;
      _syncLowHpPulse(targetFraction: _displayedFraction);
    }
  }

  @override
  void dispose() {
    _hpController.dispose();
    _ghostController.dispose();
    _lowHpPulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();

    final colorType = _displayedFraction > 0.5
        ? AppColorType.progressGreen
        : _displayedFraction > 0.25
        ? AppColorType.progressYellow
        : AppColorType.progressRed;

    final borderColor =
        appColors?.getColor(AppColorType.containerDecoration) ?? Colors.green;
    final baseBarColor = appColors?.getColor(colorType) ?? Colors.green;
    final barColor = baseBarColor.withValues(alpha: _lowHpPulseValue);
    final trackColor = appColors!.getColor(AppColorType.black);
    final ghostColor = barColor.withValues(alpha: 0.4);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(2),
      ),
      height: widget.barHeight,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: Stack(
          children: [
            // Track background.
            Container(color: trackColor),
            // Ghost bar (trails behind real bar).
            FractionallySizedBox(
              widthFactor: _ghostFraction.clamp(0.0, 1.0),
              child: Container(color: ghostColor),
            ),
            // Real bar.
            FractionallySizedBox(
              widthFactor: _displayedFraction.clamp(0.0, 1.0),
              child: Container(color: barColor),
            ),
          ],
        ),
      ),
    );
  }
}
