import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope_core/constants/settings_keys.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class SettingsAppearancePage extends StatelessWidget {
  const SettingsAppearancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Appearance',
      body: BlocBuilder<SettingsBloc, SettingsBlocState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(top: AppSpacing.smx),
            child: Column(
              children: [
                AppContainerDivided(
                  items: [
                    _buildThemeOption(
                      context,
                      title: 'System theme',
                      icon: Icons.settings_brightness,
                      value: ThemeMode.system,
                      groupValue: state.settings.themeMode,
                    ),
                    _buildThemeOption(
                      context,
                      title: 'Light theme',
                      icon: Icons.light_mode,
                      value: ThemeMode.light,
                      groupValue: state.settings.themeMode,
                    ),
                    _buildThemeOption(
                      context,
                      title: 'Dark theme',
                      icon: Icons.dark_mode,
                      value: ThemeMode.dark,
                      groupValue: state.settings.themeMode,
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.lg),
                _buildWarningBanner(),

                const SizedBox(height: AppSpacing.lg),
                _buildTaskIndicatorsSection(context, state.settings),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context, {
    required String title,
    required IconData icon,
    required ThemeMode value,
    required ThemeMode groupValue,
  }) {
    final isSelected = value == groupValue;

    return AppContainer(
      backgroundColor: AppColorType.transparent,
      onTap: () {
        context.read<SettingsBloc>().add(SettingsBlocEvent.setTheme(value));
      },
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Row(
        children: [
          AppIcon(
            icon: icon,
            color: isSelected ? AppColorType.primary : AppColorType.textLight,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: AppText.body(
              title,
              boldText: isSelected,
              colorType: isSelected
                  ? AppColorType.primary
                  : AppColorType.textPrimary,
            ),
          ),
          if (isSelected)
            const AppIcon(
              icon: Icons.check_rounded,
              color: AppColorType.primary,
            ),
        ],
      ),
    );
  }

  Widget _buildTaskIndicatorsSection(
    BuildContext context,
    Settings settings,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Task display settings',
          boldText: true,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppText.medium(
          'What task metadata would you like to display directly on the task cards without opening the task details?',
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.smx),

        AppContainerDivided(
          items: [
            _buildIndicatorOption(
              context,
              title: 'Show priority',
              icon: Icons.flag_rounded,
              isEnabled: settings.showPriorityIndicator ?? false,
              settingKey: SettingKeys.showPriorityIndicator,
            ),
            _buildIndicatorOption(
              context,
              title: 'Show difficulty',
              icon: Icons.leaderboard_rounded,
              isEnabled: settings.showDifficultyIndicator ?? false,
              settingKey: SettingKeys.showDifficultyIndicator,
            ),
            _buildIndicatorOption(
              context,
              title: 'Show deadline',
              icon: Icons.calendar_today_rounded,
              isEnabled: settings.showDeadlineIndicator ?? false,
              settingKey: SettingKeys.showDeadlineIndicator,
            ),
            _buildIndicatorOption(
              context,
              title: 'Show time period',
              icon: Icons.access_time_rounded,
              isEnabled: settings.showTimePeriodIndicator ?? false,
              settingKey: SettingKeys.showTimePeriodIndicator,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIndicatorOption(
    BuildContext context, {
    required String title,
    required IconData icon,
    required bool isEnabled,
    required String settingKey,
  }) {
    return AppContainer(
      backgroundColor: AppColorType.transparent,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Row(
        children: [
          AppIcon(
            icon: icon,
            color: AppColorType.textLight,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: AppText.body(title),
          ),
          AppSwitch(
            value: isEnabled,
            onChanged: (value) {
              context.read<SettingsBloc>().add(
                SettingsBlocEvent.setTaskIndicatorSetting(
                  key: settingKey,
                  value: value,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWarningBanner() {
    return AppContainer(
      backgroundColor: AppColorType.ternaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.warning_rounded,
                color: AppColorType.ternary,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body(
                'Use light mode with caution',
                boldText: true,
                colorType: AppColorType.ternary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            'Usage of light mode may result in burning your eyes and applying temporary flash-bang effect to your surroundings. Use at your own risk.',
            colorType: AppColorType.textPrimary,
          ),
        ],
      ),
    );
  }
}
