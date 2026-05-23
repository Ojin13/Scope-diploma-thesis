import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class MenuItemCard extends StatelessWidget {
  const MenuItemCard({
    required this.icon,
    required this.title,
    required this.onTap,
    this.showChevron = true,
    this.centerContent = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool showChevron;
  final bool centerContent;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        mainAxisAlignment: centerContent
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        children: [
          AppIcon(icon: icon, color: AppColorType.textPrimary),
          const SizedBox(width: AppSpacing.md),
          if (centerContent)
            AppText.body(title)
          else
            Expanded(child: AppText.body(title)),
          if (showChevron)
            const AppIcon(
              icon: Icons.chevron_right,
              color: AppColorType.textLight,
            ),
        ],
      ),
    );
  }
}
