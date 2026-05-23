import 'package:flutter/material.dart';

import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class AppContextMenuItem {
  AppContextMenuItem({
    required this.value,
    required this.icon,
    required this.label,
    this.labelColor,
    this.boldLabel = false,
  });
  final String value;
  final IconData icon;
  final String label;
  final AppColorType? labelColor;
  final bool boldLabel;
}

class AppContextMenuButton extends StatelessWidget {
  const AppContextMenuButton({
    required this.items,
    required this.onItemSelected,
    super.key,
    this.buttonIcon = Icons.more_horiz_rounded,
    this.buttonIconColor = AppColorType.textDark,
  });

  final IconData? buttonIcon;
  final AppColorType? buttonIconColor;
  final List<AppContextMenuItem> items;
  final ValueChanged<String> onItemSelected;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();

    return PopupMenuButton<String>(
      color: appColors!.getColor(AppColorType.container),
      menuPadding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      tooltip: 'Open context menu',
      icon: AppIcon(icon: buttonIcon!, color: buttonIconColor),
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.smallRadius),
      ),
      onSelected: onItemSelected,
      itemBuilder: (BuildContext context) => items.map((item) {
        return PopupMenuItem<String>(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          value: item.value,
          child: Row(
            children: [
              AppIcon(
                icon: item.icon,
                color: item.labelColor ?? AppColorType.textPrimary,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.medium(
                item.label,
                boldText: item.boldLabel,
                colorType: item.labelColor ?? AppColorType.textPrimary,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
