import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope_design/scope_design.dart';

class OnboardingStepTemplate extends StatelessWidget {
  const OnboardingStepTemplate({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.content,
    super.key,
    this.imageSize = 64,
    this.scrollable = true,
  });

  final String imagePath;
  final String title;
  final String subtitle;
  final Widget content;
  final double imageSize;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final body = Column(
      children: [
        const SizedBox(height: AppSpacing.xl),

        Image.asset(
              imagePath,
              width: imageSize,
              height: imageSize,
            )
            .animate()
            .scale(
              duration: 600.ms,
              curve: Curves.elasticOut,
              begin: Offset.zero,
            )
            .fade(duration: 400.ms),

        const SizedBox(height: AppSpacing.lg),

        AppText.title(
              title,
              textAlign: TextAlign.center,
              noPadding: true,
            )
            .animate()
            .fade(delay: 200.ms, duration: 500.ms)
            .slideY(
              begin: 0.3,
              delay: 200.ms,
              duration: 500.ms,
            ),

        const SizedBox(height: AppSpacing.sm),

        Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: AppText.medium(
                subtitle,
                textAlign: TextAlign.center,
                colorType: AppColorType.textLight,
                noPadding: true,
              ),
            )
            .animate()
            .fade(delay: 350.ms, duration: 500.ms)
            .slideY(
              begin: 0.2,
              delay: 350.ms,
              duration: 500.ms,
            ),

        const SizedBox(height: AppSpacing.xl),

        content.animate().fade(delay: 500.ms, duration: 500.ms),
      ],
    );

    if (scrollable) {
      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: body,
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: body,
    );
  }
}
