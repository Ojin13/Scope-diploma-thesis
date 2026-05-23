import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope_design/scope_design.dart';

class QuestBeginsOverlay extends StatelessWidget {
  const QuestBeginsOverlay({
    required this.goalName,
    super.key,
  });

  final String goalName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppImage.asset(
                  assetPath: 'lib/app/assets/images/quests/scroll.png',
                  width: 150,
                )
                .animate()
                .scale(
                  begin: Offset.zero,
                  end: const Offset(1, 1),
                  duration: 600.ms,
                  curve: Curves.elasticOut,
                )
                .fade(duration: 400.ms),
            AppText.heading(
                  'Your Quest Begins!',
                  textAlign: TextAlign.center,
                )
                .animate()
                .fade(delay: 300.ms, duration: 400.ms)
                .slideY(begin: 0.3, duration: 400.ms),
            const SizedBox(height: AppSpacing.sm),
            AppText.body(
                  goalName,
                  colorType: AppColorType.ternary,
                  textAlign: TextAlign.center,
                  boldText: true,
                )
                .animate()
                .fade(delay: 500.ms, duration: 400.ms)
                .slideY(begin: 0.3, duration: 400.ms),
            const SizedBox(height: AppSpacing.md),
            AppText.body(
              'Prepare yourself, adventurer.',
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ).animate().fade(delay: 800.ms, duration: 500.ms),
          ],
        ),
      ),
    );
  }
}
