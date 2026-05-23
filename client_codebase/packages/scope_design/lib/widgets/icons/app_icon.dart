import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';

class AppIcon extends StatelessWidget {
  const AppIcon({
    required this.icon,
    super.key,
    this.color,
    this.size = 24.0,
    this.customColorForAnimations,
  });

  final IconData icon;
  final double size;
  final AppColorType? color;
  final Color? customColorForAnimations;

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: size,
      color:
          customColorForAnimations ??
          Theme.of(
            context,
          ).extension<AppColors>()!.getColor(color ?? AppColorType.primary),
    );
  }
}
