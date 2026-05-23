import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Settings',
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: AppSpacing.smx),
        child: Column(
          children: [
            _buildSectionTitle('Application settings', Icons.settings_outlined),
            const SizedBox(height: AppSpacing.sm),
            MenuItemCard(
              icon: Icons.palette_outlined,
              title: 'Appearance',
              onTap: () => const SettingsAppearanceRoute().push<void>(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            MenuItemCard(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              onTap: () =>
                  const SettingsNotificationsRoute().push<void>(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            MenuItemCard(
              icon: Icons.bug_report_outlined,
              title: 'Support & Bug Report',
              onTap: () => const SettingsSupportRoute().push<void>(context),
            ),
            BlocBuilder<AuthBloc, AuthBlocState>(
              builder: (context, state) {
                final isAnonymous = state.currentUser?.isAnonymous ?? true;
                return Column(
                  children: [
                    const SizedBox(height: AppSpacing.lg),
                    _buildSectionTitle(
                      'Account and Data',
                      Icons.cabin_outlined,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    MenuItemCard(
                      icon: Icons.account_circle_rounded,
                      title: 'Your Account',
                      onTap: () =>
                          const SettingsAccountRoute().push<void>(context),
                    ),
                    if (!isAnonymous) ...[
                      const SizedBox(height: AppSpacing.sm),
                      MenuItemCard(
                        icon: Icons.lock,
                        title: 'Security',
                        onTap: () =>
                            const SettingsSecurityRoute().push<void>(context),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    MenuItemCard(
                      icon: Icons.back_hand_rounded,
                      title: 'Privacy',
                      onTap: () =>
                          const SettingsPrivacyRoute().push<void>(context),
                    ),
                    if (!isAnonymous) ...[
                      const SizedBox(height: AppSpacing.sm),
                      MenuItemCard(
                        icon: Icons.sync_outlined,
                        title: 'Synchronization',
                        onTap: () =>
                            const SettingsSyncRoute().push<void>(context),
                      ),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          AppIcon(
            icon: icon,
            color: AppColorType.primary,
            size: AppSpacing.md,
          ),
          const SizedBox(width: AppSpacing.sm),

          AppText.body(
            title,
            boldText: true,
            colorType: AppColorType.textLight,
          ),
        ],
      ),
    );
  }
}
