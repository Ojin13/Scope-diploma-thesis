import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';

class AppContainer extends StatelessWidget {
  const AppContainer({
    super.key,
    this.child,
    this.backgroundColor,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.minWidth,
    this.maxWidth,
    this.minHeight,
    this.maxHeight,
    this.showBorder = false,
    this.borderColor,
    this.borderWidth,
    this.customRadius,
    this.roundBL = true,
    this.roundBR = true,
    this.roundTL = true,
    this.roundTR = true,
    this.largeRadius = false,
    this.useDashedBorder = false,
    this.backgroundOpacity,
    this.onTap,
  });

  final Widget? child;
  final AppColorType? backgroundColor;
  final double? backgroundOpacity;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? width;
  final double? height;
  final double? minWidth;
  final double? maxWidth;
  final double? minHeight;
  final double? maxHeight;
  final bool showBorder;
  final AppColorType? borderColor;
  final double? borderWidth;
  final bool roundTR;
  final bool roundTL;
  final bool roundBR;
  final bool roundBL;
  final bool largeRadius;
  final double? customRadius;
  final bool useDashedBorder;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();

    final borderRadius = BorderRadius.only(
      topLeft: roundTL ? Radius.circular(_radiusValue) : Radius.zero,
      topRight: roundTR ? Radius.circular(_radiusValue) : Radius.zero,
      bottomLeft: roundBL ? Radius.circular(_radiusValue) : Radius.zero,
      bottomRight: roundBR ? Radius.circular(_radiusValue) : Radius.zero,
    );

    final hasConstraints =
        minWidth != null ||
        maxWidth != null ||
        minHeight != null ||
        maxHeight != null;

    final borderColorValue =
        appColors?.getColor(borderColor ?? AppColorType.containerDark) ??
        Colors.transparent;

    var backgroundColorValue = appColors?.getColor(
      backgroundColor ?? AppColorType.container,
    );

    if (backgroundOpacity != null && backgroundColorValue != null) {
      backgroundColorValue = backgroundColorValue.withValues(
        alpha: backgroundOpacity,
      );
    }

    final styledContainer = Container(
      width: width,
      height: height,
      padding: padding,
      constraints: hasConstraints
          ? BoxConstraints(
              minWidth: minWidth ?? 0.0,
              maxWidth: maxWidth ?? double.infinity,
              minHeight: minHeight ?? 0.0,
              maxHeight: maxHeight ?? double.infinity,
            )
          : null,
      decoration: onTap == null
          ? BoxDecoration(
              color: backgroundColorValue,
              borderRadius: borderRadius,
            )
          : null,
      foregroundDecoration: showBorder && !useDashedBorder
          ? BoxDecoration(
              borderRadius: borderRadius,
              border: Border.all(
                color: borderColorValue,
                width: borderWidth ?? 1.0,
              ),
            )
          : null,
      child: child,
    );

    Widget containerWithInteraction = styledContainer;
    if (onTap != null) {
      containerWithInteraction = tappableContainerBuilder(
        onTap: onTap,
        borderRadius: borderRadius,
        appColors: appColors,
        backgroundColor: backgroundColorValue,
        child: (showBorder && useDashedBorder)
            ? _dottedBorderBuilder(styledContainer, borderColorValue)
            : styledContainer,
      );
    } else if (showBorder && useDashedBorder) {
      containerWithInteraction = _dottedBorderBuilder(
        styledContainer,
        borderColorValue,
      );
    }

    // Margin goes on the outermost wrapper so tap ripples are not inset.
    if (margin != null) {
      containerWithInteraction = Container(
        margin: margin,
        child: containerWithInteraction,
      );
    }

    return containerWithInteraction;
  }

  Widget tappableContainerBuilder({
    required Widget child,
    required VoidCallback? onTap,
    required BorderRadius borderRadius,
    AppColors? appColors,
    Color? backgroundColor,
  }) {
    return Material(
      color: backgroundColor ?? Colors.transparent,
      borderRadius: borderRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        highlightColor: appColors
            ?.getColor(AppColorType.inputColor)
            .withAlpha(125),
        splashColor: appColors
            ?.getColor(AppColorType.inputColor)
            .withAlpha(100),
        child: child,
      ),
    );
  }

  Widget _dottedBorderBuilder(Widget child, Color borderColorValue) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        dashPattern: [10, 5],
        strokeWidth: borderWidth ?? 2,
        color: borderColorValue,
        radius: Radius.circular(_radiusValue),
      ),
      child: child,
    );
  }

  double get _radiusValue {
    return customRadius ??
        (largeRadius ? AppRadius.baseRadius : AppRadius.smallRadius);
  }
}
