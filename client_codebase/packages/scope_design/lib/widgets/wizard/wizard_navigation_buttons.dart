import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

// Back and Continue buttons for multi-step wizards.
class WizardNavigationButtons extends StatelessWidget {
  const WizardNavigationButtons({
    required this.currentPage,
    required this.totalPages,
    required this.onNext,
    required this.onBack,
    super.key,
    this.isNextEnabled = true,
    this.isSubmitting = false,
    this.lastPageButtonText,
  });

  final int currentPage;
  final int totalPages;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final bool isNextEnabled;
  final bool isSubmitting;

  // Label for the action button on the last page. Defaults to Continue.
  final String? lastPageButtonText;

  bool get _isFirstPage => currentPage == 0;
  bool get _isLastPage => currentPage >= totalPages - 1;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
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
                text: _isLastPage
                    ? (lastPageButtonText ?? 'Continue')
                    : 'Continue',
                onPressed: isNextEnabled && !isSubmitting ? onNext : () {},
                disabled: !isNextEnabled || isSubmitting,
                fullWidth: true,
              ),
            ),

            const SizedBox(width: AppSpacing.sm),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
