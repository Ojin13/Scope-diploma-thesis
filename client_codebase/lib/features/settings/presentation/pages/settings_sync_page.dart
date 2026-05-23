import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';

class SettingsSyncPage extends StatelessWidget {
  const SettingsSyncPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Data Synchronization',
      body: BlocBuilder<SettingsBloc, SettingsBlocState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(top: AppSpacing.smx),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  'We automatically backup fully encrypted copy of your local data to the cloud, so you can access your account from any device.',
                ),

                const SizedBox(height: AppSpacing.sm),

                AppText.medium(
                  'When your device is offline, all changes are stored locally and will be synced to the cloud as soon as you get back online. Remember that in order to access your data from another device, you need to transfer your encryption key, or use a recovery code.',
                  colorType: AppColorType.textLight,
                ),

                const SizedBox(height: AppSpacing.md),
                _buildLastSyncInfo(state.settings.lastSyncUtc),
                const SizedBox(height: AppSpacing.xl),

                AppText.body(
                  'Troubles with the sync?',
                  boldText: true,
                ),

                const SizedBox(height: AppSpacing.xs),

                AppText.medium(
                  'You can reset the synchronization state to trigger a full resync of all your data.',
                  colorType: AppColorType.textLight,
                ),

                const SizedBox(height: AppSpacing.sm),

                AppButton.largePrimary(
                  text: 'Reset Sync',
                  icon: Icons.restart_alt_rounded,
                  onPressed: () {
                    context.read<SettingsBloc>().add(
                      const SettingsBlocEvent.resetSyncTime(),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLastSyncInfo(DateTime lastSync) {
    final isNeverSynced = lastSync.millisecondsSinceEpoch == 0;

    // backend pads last sync by -10min for race safety, add it back for display
    final lastSyncWithMargin = lastSync.toLocal().add(
      const Duration(minutes: 10),
    );

    final displayText = isNeverSynced
        ? 'Never'
        : '${lastSyncWithMargin.toShortReadableDate()}'
              ' at ${lastSyncWithMargin.toReadableHourMinute()}';

    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  'Last data synchronization:',
                  boldText: true,
                ),
                const SizedBox(height: AppSpacing.xs),
                AppText.body(
                  displayText,
                  colorType: AppColorType.primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
