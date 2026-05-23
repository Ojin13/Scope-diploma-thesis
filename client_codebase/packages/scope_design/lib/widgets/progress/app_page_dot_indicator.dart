import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';

// Row of dots for a PageView. The active one stretches into a pill.
class AppPageDotIndicator extends StatelessWidget {
  const AppPageDotIndicator({
    required this.currentPage,
    required this.totalPages,
    super.key,
    this.activeColor = AppColorType.primary,
    this.inactiveColor = AppColorType.containerDecoration,
    this.dotSize = AppSpacing.sm,
    this.activeDotWidth = AppSpacing.mdx,
    this.spacing = AppSpacing.xs,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  final int currentPage;
  final int totalPages;
  final AppColorType activeColor;
  final AppColorType inactiveColor;
  final double dotSize;
  final double activeDotWidth;
  final double spacing;
  final Duration animationDuration;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: animationDuration,
          curve: Curves.easeInOut,
          width: isActive ? activeDotWidth : dotSize,
          height: dotSize,
          margin: EdgeInsets.symmetric(horizontal: spacing),
          decoration: BoxDecoration(
            color: appColors.getColor(isActive ? activeColor : inactiveColor),
            borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
          ),
        );
      }),
    );
  }
}
