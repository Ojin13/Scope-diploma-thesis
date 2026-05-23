import 'package:flutter/material.dart';

import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class TryAgainPlaceholder extends StatelessWidget {
  const TryAgainPlaceholder({
    required this.message,
    required this.onTryAgain,
    super.key,
    this.buttonText,
  });

  final String? buttonText;
  final String message;
  final VoidCallback onTryAgain;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // TODO(dev): Replace with custom error image
        const AppIcon(
          icon: Icons.error_outline,
          size: 64,
          color: AppColorType.error,
        ),
        const SizedBox(height: AppSpacing.md),
        AppText.body(message),
        const SizedBox(height: AppSpacing.sm),
        AppButton.largePrimary(
          text: buttonText ?? 'Try again',
          onPressed: onTryAgain,
        ),
      ],
    );
  }
}
