import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_design/scope_design.dart';

class PrivacySection extends StatelessWidget {
  const PrivacySection({required this.settings, super.key});

  final Settings settings;

  @override
  Widget build(BuildContext context) {
    final isEnabled = settings.analyticsConsent ?? true;

    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body('Analytics'),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(
                  'Help improve Scope by sharing anonymous usage data.',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          AppSwitch(
            value: isEnabled,
            onChanged: (value) {
              context.read<SettingsBloc>().add(
                SettingsBlocEvent.setAnalyticsConsent(isEnabled: value),
              );
            },
          ),
        ],
      ),
    );
  }
}
