import 'package:flutter/material.dart';

import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class AppTooltip extends StatelessWidget {
  const AppTooltip({
    required this.message,
    super.key,
    this.iconColor = AppColorType.primary,
  });
  final String message;
  final AppColorType iconColor;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      enableFeedback: true,
      showDuration: const Duration(seconds: 999),
      triggerMode: TooltipTriggerMode.tap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      textStyle: AppTextStyles.body.copyWith(
        color: Theme.of(
          context,
        ).extension<AppColors>()?.getColor(AppColorType.containerDark),
      ),
      decoration: BoxDecoration(
        color: (Theme.of(context).extension<AppColors>()?.getColor(
          AppColorType.textPrimary,
        ))!.withAlpha(250),
        borderRadius: BorderRadius.circular(AppRadius.smallRadius),
      ),
      message: message,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: AppIcon(
          icon: Icons.info_outline_rounded,
          size: 16,
          color: iconColor,
        ),
      ),
    );
  }
}
