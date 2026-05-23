import 'package:flutter/material.dart';

import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class AppCircularProgressBar extends StatefulWidget {
  const AppCircularProgressBar({
    required this.value,
    required this.maxValue,
    super.key,
    this.loaderColor = AppColorType.primary,
    this.backgroundColor = AppColorType.containerDark,
    this.useHpLikeColors = false,
    this.showCenterIcon = false,
    this.centerIcon,
    this.centerIconForCompletion,
    this.badHabitVariation = false,
    this.daysSinceLastCompletion = 0,
  });

  final double value;
  final double maxValue;
  final AppColorType loaderColor;
  final AppColorType backgroundColor;
  final bool useHpLikeColors;
  final bool showCenterIcon;
  final IconData? centerIcon;
  final IconData? centerIconForCompletion;
  final bool badHabitVariation;
  final int daysSinceLastCompletion;

  @override
  State<AppCircularProgressBar> createState() => _AppCircularProgressBarState();
}

class _AppCircularProgressBarState extends State<AppCircularProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late Animation<Color?> _progressColorAnimation;
  late Animation<Color?> _labelColorAnimation;
  double _previousValue = 0;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _previousValue = widget.value;

    _animation = Tween<double>(
      begin: 0,
      end: widget.value,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final appColors = Theme.of(context).extension<AppColors>()!;

      _progressColorAnimation = ColorTween(
        begin: getProgressColor(0, appColors),
        end: getProgressColor(widget.value / widget.maxValue, appColors),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

      _labelColorAnimation = ColorTween(
        begin: getProgressColor(0, appColors, skipRedForIcon: true),
        end: getProgressColor(
          widget.value / widget.maxValue,
          appColors,
          skipRedForIcon: true,
        ),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

      _controller.forward();
      _isInitialized = true;
    }
  }

  @override
  void didUpdateWidget(AppCircularProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.value != widget.value) {
      final appColors = Theme.of(context).extension<AppColors>()!;
      _previousValue = _animation.value;

      _animation = Tween<double>(
        begin: _previousValue,
        end: widget.value,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

      _progressColorAnimation = ColorTween(
        begin: getProgressColor(_previousValue / widget.maxValue, appColors),
        end: getProgressColor(widget.value / widget.maxValue, appColors),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

      _labelColorAnimation = ColorTween(
        begin: getProgressColor(
          _previousValue / widget.maxValue,
          appColors,
          skipRedForIcon: true,
        ),
        end: getProgressColor(
          widget.value / widget.maxValue,
          appColors,
          skipRedForIcon: true,
        ),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

      _controller
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final animatedProgress = widget.badHabitVariation
            ? widget.daysSinceLastCompletion == 0
                  ? 1.0
                  : 0.0
            : (_animation.value / widget.maxValue).clamp(0.0, 1.0);

        return Stack(
          children: [
            SizedBox(
              width: 55,
              height: 55,
              child: CircularProgressIndicator(
                value: animatedProgress,
                strokeWidth: 6,
                strokeCap: StrokeCap.round,

                color: widget.useHpLikeColors
                    ? _progressColorAnimation.value
                    : appColors.getColor(widget.loaderColor),
                backgroundColor: appColors
                    .getColor(
                      widget.badHabitVariation
                          ? AppColorType.errorLight
                          : widget.backgroundColor,
                    )
                    .withAlpha(widget.badHabitVariation ? 40 : 255),
              ),
            ),

            if (widget.showCenterIcon) ...[
              Center(
                child: AppIcon(
                  size: 28,
                  icon: (isCompleted && widget.centerIconForCompletion != null)
                      ? widget.badHabitVariation
                            ? widget.daysSinceLastCompletion == 0
                                  ? widget.centerIconForCompletion!
                                  : widget.centerIcon!
                            : widget.centerIconForCompletion!
                      : widget.centerIcon ?? Icons.access_time_rounded,

                  customColorForAnimations: widget.useHpLikeColors
                      ? widget.badHabitVariation
                            ? widget.daysSinceLastCompletion == 0
                                  ? appColors.getColor(AppColorType.errorLight)
                                  : appColors
                                        .getColor(AppColorType.textPrimary)
                                        .withAlpha(150)
                            : _labelColorAnimation.value
                      : appColors.getColor(widget.loaderColor),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Color getProgressColor(
    double percentage,
    AppColors appColors, {
    bool skipRedForIcon = false,
  }) {
    if (widget.badHabitVariation) {
      if (widget.daysSinceLastCompletion == 0) {
        return appColors.getColor(AppColorType.errorLight);
      }
    }

    if (!widget.useHpLikeColors) {
      return appColors.getColor(widget.loaderColor);
    }

    if (percentage < redThreshold) {
      if (skipRedForIcon) {
        return appColors.getColor(AppColorType.textLight);
      }

      return appColors.getColor(AppColorType.progressRed);
    } else if (percentage < orangeThreshold) {
      return appColors.getColor(AppColorType.progressOrange);
    } else if (percentage < yellowThreshold) {
      return appColors.getColor(AppColorType.progressYellow);
    } else {
      return appColors.getColor(AppColorType.progressGreen);
    }
  }

  bool get isCompleted => widget.value >= widget.maxValue;
  double get progressPercentage =>
      (widget.value / widget.maxValue).clamp(0.0, 1.0);

  double redThreshold = 0.25;
  double orangeThreshold = 0.50;
  double yellowThreshold = 0.75;
}
