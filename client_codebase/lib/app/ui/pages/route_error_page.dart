import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope_design/scope_design.dart';

class RouteErrorPage extends StatelessWidget {
  const RouteErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();
    final backgroundColor = appColors!.getColor(AppColorType.backgroundColor);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64),
                const SizedBox(height: AppSpacing.lg),
                AppText.heading('Page Not Found'),
                const SizedBox(height: AppSpacing.md),
                AppText.body(
                  'The page you are looking for does not exist.',
                  textAlign: TextAlign.center,
                  colorType: AppColorType.textDark,
                ),
                const SizedBox(height: AppSpacing.xl),
                AppButton.largePrimary(
                  text: 'Go Home',
                  fullWidth: true,
                  onPressed: () => const HabitListRoute().go(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
