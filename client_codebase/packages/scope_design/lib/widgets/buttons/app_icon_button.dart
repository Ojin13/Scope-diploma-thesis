import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    required this.icon,
    super.key,
    this.onPressed,
    this.disabled = false,
    this.ignorePadding = false,
    this.iconColor,
    this.backgroundColor,
    this.size,
    this.showBadge = false,
    this.badgeColor = AppColorType.error,
    this.showBorder = false,
    this.borderColor,
  });

  final AppColorType? iconColor;
  final AppColorType? backgroundColor;
  final VoidCallback? onPressed;
  final bool disabled;
  final IconData icon;
  final bool ignorePadding;
  final double? size;

  // Shows a small dot in the top-right corner of the icon.
  final bool showBadge;
  final AppColorType badgeColor;

  final bool showBorder;
  final AppColorType? borderColor;

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = backgroundColor;
    final effectiveIconColor = iconColor;
    final effectivePadding = ignorePadding
        ? EdgeInsets.zero
        : const EdgeInsets.all(8);

    return Opacity(
      opacity: disabled ? 0.25 : 1,
      child: AppContainer(
        backgroundColor: effectiveBackgroundColor ?? AppColorType.transparent,
        onTap: disabled ? null : onPressed,
        padding: effectivePadding,
        showBorder: showBorder,
        borderColor: borderColor,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AppIcon(
              icon: icon,
              size: size ?? 32,
              color: effectiveIconColor,
            ),
            if (showBadge) _buildBadge(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    return Positioned(
      top: -1,
      right: -1,
      child: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: appColors.getColor(badgeColor),
          shape: BoxShape.circle,
          border: Border.all(
            color: appColors.getColor(AppColorType.backgroundColor),
            width: 1.5,
          ),
        ),
      ),
    );
  }
}
