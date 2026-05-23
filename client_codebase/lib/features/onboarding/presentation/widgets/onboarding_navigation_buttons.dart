import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope_design/scope_design.dart';

class OnboardingNavigationButtons extends StatelessWidget {
  const OnboardingNavigationButtons({
    required this.currentPage,
    required this.totalPages,
    required this.onNext,
    required this.onBack,
    required this.onSkip,
    super.key,
    this.isNextEnabled = true,
  });

  final int currentPage;
  final int totalPages;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSkip;
  final bool isNextEnabled;

  bool get _isFirstPage => currentPage == 0;
  bool get _isAccountPage => currentPage >= totalPages - 1;

  @override
  Widget build(BuildContext context) {
    // account creation page has its own buttons
    if (_isAccountPage) {
      return const SizedBox.shrink();
    }

    return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    if (!_isFirstPage)
                      Expanded(
                        child: AppButton.text(
                          text: 'Back',
                          onPressed: onBack,
                          textColor: AppColorType.textLight,
                        ),
                      )
                    else
                      const Spacer(),

                    const SizedBox(width: AppSpacing.sm),

                    Expanded(
                      flex: 2,
                      child: AppButton.largePrimary(
                        text: _isFirstPage ? 'Get Started' : 'Continue',
                        onPressed: isNextEnabled ? onNext : () {},
                        disabled: !isNextEnabled,
                        fullWidth: true,
                      ),
                    ),

                    const SizedBox(width: AppSpacing.sm),

                    if (!_isFirstPage)
                      Expanded(
                        child: AppButton.text(
                          text: 'Skip',
                          onPressed: onSkip,
                          textColor: AppColorType.textLight,
                        ),
                      )
                    else
                      const Spacer(),
                  ],
                ),
              ],
            ),
          ),
        )
        .animate()
        .fade(duration: 400.ms, delay: 600.ms)
        .slideY(begin: 0.3, duration: 400.ms, delay: 600.ms);
  }
}
