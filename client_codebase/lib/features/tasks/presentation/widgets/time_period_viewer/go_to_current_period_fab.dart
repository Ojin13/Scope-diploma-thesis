import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class GoToCurrentPeriodFab extends StatelessWidget {
  const GoToCurrentPeriodFab({
    required this.visible,
    required this.onPressed,
    super.key,
  });
  final bool visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedScale(
        scale: visible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          opacity: visible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          child: FloatingActionButton.small(
            heroTag: null,
            onPressed: onPressed,
            backgroundColor: Theme.of(
              context,
            ).extension<AppColors>()!.getColor(AppColorType.primaryTransparent),
            child: const AppIcon(
              icon: Icons.my_location_rounded,
              color: AppColorType.primary,
            ),
          ),
        ),
      ),
    );
  }
}
