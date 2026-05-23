import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/time_picker_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/onboarding/presentation/pages/notification_permission_page/notification_permission_cubit.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope_core/layers/domain/models/settings/settings.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class SettingsNotificationsPage extends StatefulWidget {
  const SettingsNotificationsPage({super.key});

  @override
  State<SettingsNotificationsPage> createState() =>
      _SettingsNotificationsPageState();
}

class _SettingsNotificationsPageState extends State<SettingsNotificationsPage>
    with WidgetsBindingObserver {
  late final NotificationPermissionCubit _permissionCubit;

  @override
  void initState() {
    super.initState();
    _permissionCubit = getIt<NotificationPermissionCubit>()
      ..checkPermissionStatus();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _permissionCubit.close();
    super.dispose();
  }

  // re-check when user returns from system settings
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _permissionCubit.checkPermissionStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Notifications',
      body: BlocBuilder<SettingsBloc, SettingsBlocState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(top: AppSpacing.smx),
            child: BlocProvider.value(
              value: _permissionCubit,
              child:
                  BlocBuilder<
                    NotificationPermissionCubit,
                    NotificationPermissionState
                  >(
                    builder: (context, permissionState) {
                      if (permissionState.isLoading) {
                        return const SizedBox.shrink();
                      }

                      if (!permissionState.isGranted) {
                        return _buildPermissionDeniedBanner(context);
                      }

                      return _buildNotificationToggles(context, state.settings);
                    },
                  ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPermissionDeniedBanner(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          Icon(
            Icons.notifications_off_rounded,
            size: 40,
            color: Theme.of(
              context,
            ).extension<AppColors>()!.getColor(AppColorType.textLight),
          ),
          const SizedBox(height: AppSpacing.md),
          AppText.body(
            'Notifications are disabled',
            boldText: true,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xs),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: AppText.small(
              'Enable notifications in your device settings to receive '
              'habit reminders, quest alerts and more.',
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton.largePrimary(
            text: 'Device Settings',
            onPressed: () {
              _permissionCubit.openSettings();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationToggles(BuildContext context, Settings settings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<NotificationPermissionCubit, NotificationPermissionState>(
          builder: (context, permissionState) {
            if (permissionState.canScheduleExactAlarms) {
              return const SizedBox.shrink();
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: _buildExactAlarmBanner(),
            );
          },
        ),
        _buildSectionTitle(
          'Habit Notifications',
          Icons.checklist_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainerDivided(
          items: [
            _buildHabitReminderToggle(context, settings),
            if (settings.habitReminderEnabled) ...[
              _buildReminderTimePicker(context, settings),
            ],
          ],
        ),

        const SizedBox(
          height: AppSpacing.xl,
        ),

        _buildSectionTitle(
          'Goal Notifications',
          Icons.flag_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainerDivided(
          items: [
            _buildRetrospectionRemindersToggle(context, settings),
          ],
        ),

        const SizedBox(
          height: AppSpacing.xl,
        ),

        _buildSectionTitle(
          'RPG Notifications',
          Icons.shield_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainerDivided(
          items: [
            _buildQuestNotificationsToggle(context, settings),
          ],
        ),

        const SizedBox(
          height: AppSpacing.xl,
        ),

        _buildGranularNote(),
      ],
    );
  }

  Widget _buildHabitReminderToggle(BuildContext context, Settings settings) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  'Daily Habit Reminder',
                ),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(
                  'Receive a daily reminder if you have any uncompleted habits for current day.',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          AppSwitch(
            value: settings.habitReminderEnabled,
            onChanged: (value) {
              context.read<SettingsBloc>().add(
                SettingsBlocEvent.setHabitReminderEnabled(isEnabled: value),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuestNotificationsToggle(
    BuildContext context,
    Settings settings,
  ) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body('Quest Completion'),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(
                  'Get notified when your quest timer finishes.',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          AppSwitch(
            value: settings.questNotificationsEnabled,
            onChanged: (value) {
              context.read<SettingsBloc>().add(
                SettingsBlocEvent.setQuestNotificationsEnabled(
                  isEnabled: value,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRetrospectionRemindersToggle(
    BuildContext context,
    Settings settings,
  ) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body('Retrospection Reminders'),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(
                  'Get reminded to write your retrospection on the last day '
                  'of each weekly, monthly or yearly goal period.',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          AppSwitch(
            value: settings.retrospectionRemindersEnabled,
            onChanged: (value) {
              context.read<SettingsBloc>().add(
                SettingsBlocEvent.setRetrospectionRemindersEnabled(
                  isEnabled: value,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReminderTimePicker(BuildContext context, Settings settings) {
    final minuteOfDay = settings.habitReminderMinuteOfDay;
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    final timeOfDay = TimeOfDay(hour: hour, minute: minute);
    final formattedTime = timeOfDay.format(context);

    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.sm),
      onTap: () async {
        final result = await TimePickerService.pickTime(
          context,
          initialMinuteOfDay: minuteOfDay,
        );
        if (result != null && context.mounted) {
          context.read<SettingsBloc>().add(
            SettingsBlocEvent.setHabitReminderTime(minuteOfDay: result),
          );
        }
      },
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body('Reminder Time'),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          AppText.body(formattedTime, colorType: AppColorType.primary),
        ],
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

  Widget _buildExactAlarmBanner() {
    return AppContainer(
      backgroundColor: AppColorType.secondaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.alarm_rounded,
                color: AppColorType.secondary,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body(
                'Exact timing needed',
                boldText: true,
                colorType: AppColorType.secondary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            'Android needs extra permission to deliver quest completion '
            'notifications at the exact second your timer runs out. Without '
            'it, the notification may arrive several minutes late.',
            colorType: AppColorType.textPrimary,
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton.largePrimary(
            text: 'Allow exact alarms',
            backgroundColor: AppColorType.secondaryTransparent,
            textColor: AppColorType.secondary,
            onPressed: () {
              _permissionCubit.requestExactAlarmsPermission();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGranularNote() {
    return AppContainer(
      backgroundColor: AppColorType.primaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.info_outline_rounded,
                color: AppColorType.primary,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body(
                'Granular notifications',
                boldText: true,
                colorType: AppColorType.primary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            'You can setup more granular notifications for individual habits and goals directly in their respective settings.',
            colorType: AppColorType.textPrimary,
          ),
        ],
      ),
    );
  }
}
