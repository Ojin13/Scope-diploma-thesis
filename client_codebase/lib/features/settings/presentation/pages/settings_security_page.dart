import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_design/scope_design.dart';

class SettingsSecurityPage extends StatelessWidget {
  const SettingsSecurityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Account security',
      body: SingleChildScrollView(
        child: BlocBuilder<AuthBloc, AuthBlocState>(
          builder: (context, state) {
            final isAnonymous = state.currentUser?.isAnonymous ?? true;
            final hasPasswordProvider = state.hasPasswordProvider;

            return Column(
              children: [
                const SizedBox(height: AppSpacing.smx),
                if (!isAnonymous) ...[
                  _buildSecurityOption(
                    context,
                    title: 'Generate New Recovery Code',
                    description: 'Invalidates your current recovery code',
                    icon: Icons.vpn_key,
                    onTap: () {
                      const SettingsRecoveryCodeRoute().push<void>(context);
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (hasPasswordProvider) ...[
                    _buildSecurityOption(
                      context,
                      title: 'Change Password',
                      description: 'Update your account password',
                      icon: Icons.lock,
                      onTap: () {
                        const ChangePasswordRoute().push<void>(context);
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                ],
                if (!isAnonymous) ...[
                  _buildSecurityOption(
                    context,
                    title: 'Transfer to New Device',
                    description: 'Set up another device by scanning a QR code',
                    icon: Icons.qr_code,
                    onTap: () {
                      const KeyTransferQrRoute().push<void>(context);
                    },
                  ),
                ],
                const SizedBox(height: AppSpacing.sm),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSecurityOption(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return MenuCardWithColorIcon(
      icon: icon,
      title: title,
      description: description,
      onTap: onTap,
      iconBackgroundColor: isDestructive
          ? AppColorType.errorTransparent
          : AppColorType.primaryTransparent,
      iconColor: isDestructive ? AppColorType.error : AppColorType.primary,
      titleColor: isDestructive ? AppColorType.error : AppColorType.textPrimary,
    );
  }
}
