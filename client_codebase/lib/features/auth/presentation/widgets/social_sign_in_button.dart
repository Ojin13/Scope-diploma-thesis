import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({
    required this.onPressed,
    this.disabled = false,
    super.key,
  });

  final VoidCallback onPressed;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: disabled ? null : onPressed,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 2),
      backgroundColor: AppColorType.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppImage.asset(
            assetPath: 'lib/app/assets/images/google_logo.png',
            width: 24,
            height: 24,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppText.body(
            'Sign in with Google',
            bigBody: true,
            colorType: AppColorType.black,
          ),
        ],
      ),
    );
  }
}
