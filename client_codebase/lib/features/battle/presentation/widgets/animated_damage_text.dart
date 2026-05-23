import 'package:flutter/material.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/models/battle_damage_info.dart';
import 'package:scope_design/scope_design.dart';

class AnimatedDamageText extends StatefulWidget {
  const AnimatedDamageText({
    required this.info,
    required this.onComplete,
    super.key,
  });

  final BattleDamageInfo info;
  final VoidCallback onComplete;

  @override
  State<AnimatedDamageText> createState() => _AnimatedDamageTextState();
}

class _AnimatedDamageTextState extends State<AnimatedDamageText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _translateAnimation;
  late final Animation<double> _opacityAnimation;
  late final bool _isMinimalFloat;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: BattleAnimationConfig.damageNumberDuration,
    );

    final isCrit = widget.info.isCritical;
    _isMinimalFloat =
        widget.info.wasDodged ||
        widget.info.wasParried ||
        widget.info.isSkipped;
    final popScale = isCrit
        ? BattleAnimationConfig.damageNumberCritPopScale
        : BattleAnimationConfig.damageNumberPopScale;
    final floatDistance = _isMinimalFloat
        ? BattleAnimationConfig.damageNumberFloatDistance * 0.45
        : BattleAnimationConfig.damageNumberFloatDistance;

    final targetScale = _isMinimalFloat ? 1.0 : popScale;
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 0.3,
          end: targetScale,
        ).chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: ConstantTween<double>(targetScale),
        weight: 60,
      ),
    ]).animate(_controller);

    _translateAnimation =
        Tween<double>(
          begin: 0,
          end: -floatDistance,
        ).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        );

    const holdWeight = 62.5;
    const fadeWeight = 37.5;
    _opacityAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: ConstantTween<double>(1),
        weight: holdWeight,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1,
          end: 0,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: fadeWeight,
      ),
    ]).animate(_controller);

    _controller
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onComplete();
        }
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _translateAnimation.value),
          child: Opacity(
            opacity: _opacityAnimation.value.clamp(0.0, 1.0),
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: child,
            ),
          ),
        );
      },
      child: _buildText(),
    );
  }

  Widget _buildText() {
    final info = widget.info;

    if (info.isPurified) {
      return AppText.body(
        'PURIFIED',
        bigBody: true,
        colorType: AppColorType.progressGreen,
        fontFamily: AppFontFamily.eightBitDragon,
        boldText: true,
      );
    }

    if (info.isSkipped) {
      return AppText.body(
        'SKIPPED',
        bigBody: true,
        colorType: AppColorType.ternary,
        boldText: true,
        fontFamily: AppFontFamily.eightBitDragon,
      );
    }

    if (info.wasDodged) {
      return AppText.body(
        'MISS',
        bigBody: true,
        colorType: AppColorType.textLight,
        fontFamily: AppFontFamily.eightBitDragon,
        boldText: true,
      );
    }

    if (info.wasParried) {
      return OverflowBox(
        maxHeight: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText.body(
              'PARRIED',
              colorType: AppColorType.primary,
              fontFamily: AppFontFamily.eightBitDragon,
              bigBody: true,
              boldText: true,
            ),
            const SizedBox(height: AppSpacing.xxs),
            Image.asset(
              'lib/app/assets/images/decorations/shield.png',
              width: 100,
              height: 100,
            ),
          ],
        ),
      );
    }

    if (info.isHeal) {
      return AppText.body(
        '+${info.damage}',
        bigBody: true,
        colorType: AppColorType.progressGreen,
        boldText: true,
      );
    }

    if (info.isResource) {
      return AppText.body(
        '+${info.damage}',
        bigBody: true,
        colorType: AppColorType.secondary,
        boldText: true,
      );
    }

    final colorType = info.isCritical
        ? AppColorType.ternary
        : AppColorType.errorLight;

    final text = info.isCritical ? 'CRIT! -${info.damage}' : '-${info.damage}';
    if (info.isCritical) {
      return AppText.body(
        text,
        bigBody: true,
        colorType: colorType,
        boldText: true,
        fontFamily: AppFontFamily.eightBitDragon,
      );
    }
    return AppText.body(
      text,
      bigBody: true,
      colorType: colorType,
      boldText: true,
      fontFamily: AppFontFamily.eightBitDragon,
    );
  }
}
