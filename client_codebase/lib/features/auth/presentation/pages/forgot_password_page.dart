import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/app/ui/widgets/brand_logo.dart';
import 'package:scope/features/auth/presentation/widgets/forgot_password_form.dart';
import 'package:scope_design/scope_design.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      noAppBar: true,
      includePadding: false,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.xl),

              const BrandLogo(
                width: 120,
                height: 120,
              ).animate().fade(duration: 300.ms),

              const SizedBox(height: AppSpacing.lg),

              AppText.title(
                'Reset Password',
                textAlign: TextAlign.center,
                noPadding: true,
              ).animate().fade(delay: 100.ms, duration: 300.ms),

              const SizedBox(height: AppSpacing.sm),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: AppText.medium(
                  'Enter your email address and we will send you '
                  'a link to reset your password',
                  textAlign: TextAlign.center,
                  colorType: AppColorType.textLight,
                  noPadding: true,
                ),
              ).animate().fade(delay: 200.ms, duration: 300.ms),

              const SizedBox(height: AppSpacing.md),

              AppContainer(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: const ForgotPasswordForm().animate().fade(
                  delay: 300.ms,
                  duration: 300.ms,
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              AppButton.text(
                text: 'Back to login',
                onPressed: () {
                  context.pop();
                },
                textColor: AppColorType.primary,
              ).animate().fade(delay: 400.ms, duration: 300.ms),

              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
