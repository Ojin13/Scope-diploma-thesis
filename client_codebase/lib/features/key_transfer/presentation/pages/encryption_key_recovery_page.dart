import 'package:flutter/material.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class KeyRecoveryPage extends StatelessWidget {
  const KeyRecoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: '',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppSpacing.xl),
            const AppIcon(
              icon: Icons.key,
              size: 64,
              color: AppColorType.primary,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppText.title(
              'Encryption Key Required',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            AppText.body(
              'Your data is encrypted. To access it on this device, you need to restore your encryption key.',
              textAlign: TextAlign.center,
              colorType: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.xl),
            _buildOption(
              context,
              icon: Icons.qr_code_scanner,
              title: 'Scan QR from Another Device',
              description:
                  'Use your existing device to transfer the key securely',
              onTap: () {
                const QrScannerRoute().push<void>(context);
              },
            ),
            const SizedBox(height: AppSpacing.md),
            _buildOption(
              context,
              icon: Icons.password,
              title: 'Enter Recovery Code',
              description: 'Use the recovery code you saved during setup',
              onTap: () {
                const RecoveryCodeEntryRoute().push<void>(context);
              },
            ),
            const SizedBox(height: AppSpacing.xl),
            AppText.small(
              "If you don't have access to another device or your recovery code, you won't be able to decrypt your existing data.",
              textAlign: TextAlign.center,
              colorType: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton.text(
              text: 'Sign Out',
              onPressed: () {
                getIt<AuthBloc>().add(const AuthBlocEvent.signOut());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          AppContainer(
            backgroundColor: AppColorType.primaryTransparent,
            padding: const EdgeInsets.all(AppSpacing.smx),
            child: AppIcon(icon: icon, size: 28, color: AppColorType.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(title, boldText: true),
                const SizedBox(height: AppSpacing.xxs),
                AppText.small(description, colorType: AppColorType.textLight),
              ],
            ),
          ),
          const AppIcon(
            icon: Icons.chevron_right,
            color: AppColorType.textLight,
          ),
        ],
      ),
    );
  }
}
