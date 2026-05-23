import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

// Menu card with a colored icon tile, title, description and optional chevron.
class MenuCardWithColorIcon extends StatelessWidget {
  const MenuCardWithColorIcon({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
    this.iconBackgroundColor = AppColorType.primaryTransparent,
    this.iconColor = AppColorType.primary,
    this.titleColor = AppColorType.textPrimary,
    this.backgroundColor,
    this.showChevron = true,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;
  final AppColorType iconBackgroundColor;
  final AppColorType iconColor;
  final AppColorType titleColor;
  final AppColorType? backgroundColor;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: backgroundColor,
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppContainer(
              backgroundColor: iconBackgroundColor,
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: AppIcon(icon: icon, color: iconColor),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.body(title, colorType: titleColor),
                    AppText.small(
                      description,
                      colorType: AppColorType.textLight,
                    ),
                  ],
                ),
              ),
            ),
            if (showChevron)
              const Center(
                child: AppIcon(
                  icon: Icons.chevron_right,
                  color: AppColorType.textLight,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
