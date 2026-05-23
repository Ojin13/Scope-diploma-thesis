import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

class BattleStartCtaOverlay extends StatelessWidget {
  const BattleStartCtaOverlay({required this.visible, super.key});

  final bool visible;

  @override
  Widget build(BuildContext context) {
    if (!visible) {
      return const SizedBox.shrink();
    }

    return Positioned.fill(
      child: IgnorePointer(
        child: Center(
          child: AppContainer(
            backgroundColor: AppColorType.containerDark,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            showBorder: true,
            borderColor: AppColorType.ternary,
            borderWidth: 1,
            child: AppText.title(
              'Get Ready!',
              boldText: true,
              colorType: AppColorType.ternary,
            ),
          ),
        ),
      ),
    );
  }
}
