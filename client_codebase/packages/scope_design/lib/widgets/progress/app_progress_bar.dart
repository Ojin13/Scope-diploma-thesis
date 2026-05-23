import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/counter/app_number_counter.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

import 'package:scope_design/widgets/text/app_text_styles.dart';

class AppProgressBar extends StatefulWidget {
  const AppProgressBar({
    required this.value,
    required this.maxValue,
    super.key,
    this.minValue = 0,
    this.height = 32,
    this.backgroundColor = AppColorType.inputColor,
    this.foregroundColor = AppColorType.primary,
    this.borderColor = AppColorType.containerHeader,
    this.labelColor = AppColorType.textPrimary,
    this.trailingValueColor = AppColorType.textLight,
    this.label,
    this.showLabel = true,
    this.centerLabel = false,
    this.labelAbove = false,
    this.animationDuration = const Duration(milliseconds: 300),
    this.trailingValue = false,
    this.largeLabel = false,
    this.customLabel,
    this.useHpLikeColors = false,
    this.showProgressDividers = true,
    this.dividerColor,
    this.numberOfDividers = 3,
    this.trailingValueAsPercentage = false,
    this.trailingValueSuffix,
  });
  final double value;
  final double maxValue;
  final double minValue;
  final double height;
  final AppColorType backgroundColor;
  final AppColorType foregroundColor;
  final AppColorType borderColor;
  final AppColorType labelColor;
  final AppColorType trailingValueColor;
  final String? label;
  final bool centerLabel;
  final bool showLabel;
  final bool labelAbove;
  final Duration animationDuration;
  final bool trailingValue;
  final bool largeLabel;
  final Widget? customLabel;
  final bool useHpLikeColors;
  final bool showProgressDividers;
  final AppColorType? dividerColor;
  final int numberOfDividers;
  final bool trailingValueAsPercentage;
  final String? trailingValueSuffix;

  @override
  State<AppProgressBar> createState() => _AppProgressBarState();
}

class _AppProgressBarState extends State<AppProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late Animation<Color?> _progressColorAnimation;
  double _previousValue = 0;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _previousValue = widget.minValue;
    _animation = Tween<double>(
      begin: widget.minValue,
      end: widget.value,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final appColors = Theme.of(context).extension<AppColors>()!;
      final range = widget.maxValue - widget.minValue;
      final initialProgress = range > 0
          ? ((widget.minValue - widget.minValue) / range).clamp(0.0, 1.0)
          : 0.0;
      final endProgress = range > 0
          ? ((widget.value - widget.minValue) / range).clamp(0.0, 1.0)
          : 0.0;

      _progressColorAnimation = ColorTween(
        begin: getProgressColor(initialProgress, appColors),
        end: getProgressColor(endProgress, appColors),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

      _isInitialized = true;
    }
  }

  @override
  void didUpdateWidget(AppProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.value != widget.value ||
        oldWidget.minValue != widget.minValue ||
        oldWidget.maxValue != widget.maxValue ||
        oldWidget.useHpLikeColors != widget.useHpLikeColors) {
      final appColors = Theme.of(context).extension<AppColors>()!;
      _previousValue = _animation.value;

      final range = widget.maxValue - widget.minValue;
      final previousProgress = range > 0
          ? ((_previousValue - widget.minValue) / range).clamp(0.0, 1.0)
          : 0.0;
      final endProgress = range > 0
          ? ((widget.value - widget.minValue) / range).clamp(0.0, 1.0)
          : 0.0;

      _animation = Tween<double>(
        begin: _previousValue,
        end: widget.value,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

      _progressColorAnimation = ColorTween(
        begin: getProgressColor(previousProgress, appColors),
        end: getProgressColor(endProgress, appColors),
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
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final range = widget.maxValue - widget.minValue;
        final progress = range > 0
            ? ((_animation.value - widget.minValue) / range).clamp(0.0, 1.0)
            : 0.0;

        return Column(
          children: [
            _buildAboveLabel(),
            AppContainer(
              width: double.infinity,
              height: widget.height,
              borderColor: widget.borderColor,
              borderWidth: 1,
              customRadius: 4,
              showBorder: true,
              backgroundColor: widget.backgroundColor,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      FractionallySizedBox(
                        widthFactor: progress,
                        child: widget.useHpLikeColors
                            ? Container(
                                decoration: BoxDecoration(
                                  color:
                                      _progressColorAnimation.value ??
                                      Theme.of(context)
                                          .extension<AppColors>()!
                                          .getColor(widget.foregroundColor),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              )
                            : AppContainer(
                                customRadius: 4,
                                backgroundColor: widget.foregroundColor,
                                child: Container(),
                              ),
                      ),
                      _buildInsideLabel(),
                      if (widget.showProgressDividers) ...[
                        ..._buildProgressDividers(constraints.maxWidth),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInsideLabel() {
    if (widget.showLabel && !widget.labelAbove) {
      return Padding(
        padding: const EdgeInsets.only(left: 6),
        child: Align(
          alignment: widget.centerLabel
              ? Alignment.center
              : Alignment.centerLeft,
          child:
              widget.customLabel ??
              _buildHPCounter(
                colorType: widget.labelColor,
                boldText: true,
              ),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildAboveLabel() {
    if (widget.showLabel && widget.labelAbove) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.only(
              bottom: widget.largeLabel ? AppSpacing.xs : AppSpacing.xxs,
            ),
            child: widget.customLabel != null
                ? widget.customLabel!
                : widget.label != null && widget.label!.isNotEmpty
                ? widget.largeLabel
                      ? AppText.medium(
                          widget.label,
                          colorType: widget.labelColor,
                          boldText: true,
                          noPadding: true,
                        )
                      : AppText.mini(
                          widget.label,
                          colorType: widget.labelColor,
                          boldText: true,
                          noPadding: true,
                        )
                : _buildHPCounter(
                    largeLabel: widget.largeLabel,
                    boldText: true,
                    colorType: widget.labelColor,
                  ),
          ),

          if (widget.trailingValue) ...[
            Padding(
              padding: EdgeInsets.only(
                bottom: widget.largeLabel ? AppSpacing.xs : AppSpacing.xxs,
              ),
              child: _buildHPCounter(
                showAsPercentage: widget.trailingValueAsPercentage,
                colorType: widget.trailingValueColor,
              ),
            ),
          ],
        ],
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildHPCounter({
    required AppColorType colorType,
    bool largeLabel = false,
    bool boldText = false,
    bool showAsPercentage = false,
  }) {
    final appColors = Theme.of(context).extension<AppColors>();

    final defaultSuffix = showAsPercentage
        ? '%'
        : ' / ${widget.maxValue.toInt()}';
    final suffix = widget.trailingValueSuffix != null
        ? '$defaultSuffix ${widget.trailingValueSuffix}'
        : defaultSuffix;

    final displayValue = showAsPercentage
        ? (widget.maxValue > 0
              ? ((_animation.value / widget.maxValue) * 100).toInt()
              : 0)
        : _animation.value.toInt();

    return Row(
      children: [
        AppNumberCounter(
          value: displayValue,
          textStyle: (largeLabel ? AppTextStyles.medium : AppTextStyles.small)
              .copyWith(
                fontWeight: boldText ? FontWeight.bold : FontWeight.normal,
                color: appColors!.getColor(colorType),
              ),
        ),
        if (largeLabel)
          AppText.medium(
            suffix,
            colorType: colorType,
            boldText: boldText,
          )
        else
          AppText.small(
            suffix,
            colorType: colorType,
            boldText: boldText,
          ),
      ],
    );
  }

  Color getProgressColor(double percentage, AppColors appColors) {
    if (!widget.useHpLikeColors) {
      return appColors.getColor(widget.foregroundColor);
    }

    if (percentage < redThreshold) {
      return appColors.getColor(AppColorType.progressRed);
    } else if (percentage < orangeThreshold) {
      return appColors.getColor(AppColorType.progressOrange);
    } else if (percentage < yellowThreshold) {
      return appColors.getColor(AppColorType.progressYellow);
    } else {
      return appColors.getColor(AppColorType.progressGreen);
    }
  }

  double get redThreshold => 0.2;
  double get orangeThreshold => 0.30;
  double get yellowThreshold => 0.50;

  List<Widget> _buildProgressDividers(double width) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    final color = widget.dividerColor ?? AppColorType.containerDecoration;
    final dividerColor = appColors.getColor(color);

    // N dividers split the bar into N+1 equal sections.
    final dividers = <Widget>[];
    for (var i = 0; i < widget.numberOfDividers; i++) {
      final position = (i + 1) / (widget.numberOfDividers + 1);
      dividers.add(
        Positioned(
          left: width * position,
          top: 0,
          bottom: 0,
          child: Container(width: 1, color: dividerColor),
        ),
      );
    }

    return dividers;
  }
}
