import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsPrivacyPage extends StatelessWidget {
  const SettingsPrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Privacy',
      body: BlocBuilder<SettingsBloc, SettingsBlocState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(top: AppSpacing.smx),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  'Help us improve the app by allowing collection of anonymous analytic events about how users actually use the app.',
                ),

                const SizedBox(height: AppSpacing.sm),

                AppText.medium(
                  'This does not include sharing of any personal data, only events like user created a new habit, defeated some monster, or bought some item in the shop and so on.',
                  colorType: AppColorType.textLight,
                ),

                const SizedBox(height: AppSpacing.md),

                AppContainer(
                  backgroundColor: AppColorType.container,
                  padding: const EdgeInsets.all(AppSpacing.smx),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText.body(
                              'Share analytics events',
                              boldText: true,
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            AppText.medium(
                              'Help us understand how users interact with the app and identify weak spots.',
                              colorType: AppColorType.textLight,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      AppSwitch(
                        value: state.settings.analyticsConsent ?? true,
                        onChanged: (value) {
                          context.read<SettingsBloc>().add(
                            SettingsBlocEvent.setAnalyticsConsent(
                              isEnabled: value,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.smx),
                MenuItemCard(
                  icon: Icons.account_circle_rounded,
                  title: 'Privacy Policy',
                  onTap: () => launchUrl(
                    Uri.parse('https://www.scoperpg.com/privacy-policy'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
