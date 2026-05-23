import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

class OnboardingProgressIndicator extends StatelessWidget {
  const OnboardingProgressIndicator({
    required this.currentStep,
    required this.totalSteps,
    super.key,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(
      context,
    ).extension<AppColors>()!.getColor(AppColorType.primary);
    final inactiveColor = Theme.of(
      context,
    ).extension<AppColors>()!.getColor(AppColorType.containerDark);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        children: List.generate(totalSteps, (index) {
          final isActive = index <= currentStep;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
              decoration: BoxDecoration(
                color: isActive ? primaryColor : inactiveColor,
                borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
              ),
            ),
          );
        }),
      ),
    );
  }
}
