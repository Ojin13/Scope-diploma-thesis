import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/time_picker_service.dart';
import 'package:scope/app/ui/modals/notification_permission_denied_modal.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/bloc/goal_creation_wizard_bloc.dart';
import 'package:scope/features/onboarding/presentation/pages/notification_permission_page/notification_permission_cubit.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// re-checks notification permission on resume so the banner stays fresh
// when the user flips the system toggle mid-wizard
class GoalReflectionStep extends StatefulWidget {
  const GoalReflectionStep({super.key});

  @override
  State<GoalReflectionStep> createState() => _GoalReflectionStepState();
}

class _GoalReflectionStepState extends State<GoalReflectionStep>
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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _permissionCubit.checkPermissionStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _permissionCubit,
      child: BlocListener<GoalCreationWizardBloc, GoalCreationWizardState>(
        listenWhen: (prev, curr) =>
            !prev.showNotificationDeniedModal &&
            curr.showNotificationDeniedModal,
        listener: (context, state) {
          NotificationPermissionDeniedModal.show();
          context.read<GoalCreationWizardBloc>().add(
            const GoalCreationWizardEvent.clearNotificationDeniedModal(),
          );
        },
        child: BlocBuilder<GoalCreationWizardBloc, GoalCreationWizardState>(
          buildWhen: (prev, curr) =>
              prev.weeklyRetrospectionEnabled !=
                  curr.weeklyRetrospectionEnabled ||
              prev.monthlyRetrospectionEnabled !=
                  curr.monthlyRetrospectionEnabled ||
              prev.reflectionReminderMinuteOfDay !=
                  curr.reflectionReminderMinuteOfDay ||
              prev.periodType != curr.periodType,
          builder: (context, state) {
            final isWeeklyHorizon = state.periodType == TimePeriodType.week;
            final anyEnabled =
                state.weeklyRetrospectionEnabled ||
                state.monthlyRetrospectionEnabled;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.heading('Reflection Reminders')
                      .animate()
                      .fade(duration: 300.ms)
                      .slideY(begin: 0.1, duration: 300.ms),
                  const SizedBox(height: AppSpacing.xs),
                  AppText.body(
                    'Choose when to receive notifications prompting you to reflect on your goal progression.',
                    colorType: AppColorType.textLight,
                  ).animate().fade(delay: 100.ms, duration: 300.ms),
                  const SizedBox(height: AppSpacing.md),
                  // banner stays visible while permission is missing
                  BlocBuilder<
                    NotificationPermissionCubit,
                    NotificationPermissionState
                  >(
                    builder: (context, permissionState) {
                      if (permissionState.isLoading ||
                          permissionState.isGranted) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: _buildPermissionBanner(context),
                      );
                    },
                  ),
                  AppContainerDivided(
                        items: [
                          _buildToggleRow(
                            context: context,
                            title: 'Weekly reminders',
                            subtitle:
                                'Get notified at the end of each week to reflect on your weekly progress.',
                            value: state.weeklyRetrospectionEnabled,
                            onChanged: (value) {
                              context.read<GoalCreationWizardBloc>().add(
                                GoalCreationWizardEvent.toggleWeeklyRetrospection(
                                  enabled: value,
                                ),
                              );
                            },
                          ),
                          if (!isWeeklyHorizon)
                            _buildToggleRow(
                              context: context,
                              title: 'Monthly reminders',
                              subtitle:
                                  'Get notified at the end of each month to reflect on your monthly progress.',
                              value: state.monthlyRetrospectionEnabled,
                              onChanged: (value) {
                                context.read<GoalCreationWizardBloc>().add(
                                  GoalCreationWizardEvent.toggleMonthlyRetrospection(
                                    enabled: value,
                                  ),
                                );
                              },
                            ),
                          if (anyEnabled) _buildTimePicker(context, state),
                        ],
                      )
                      .animate()
                      .fade(delay: 200.ms, duration: 400.ms)
                      .slideY(begin: 0.1, duration: 400.ms),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildToggleRow({
    required BuildContext context,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(title, boldText: true),
                const SizedBox(height: AppSpacing.xxs),
                AppText.small(subtitle, colorType: AppColorType.textLight),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.mdx),
          AppSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _buildPermissionBanner(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppIcon(
            icon: Icons.notifications_off_rounded,
            color: AppColorType.textLight,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  'Notifications are disabled',
                  boldText: true,
                ),
                const SizedBox(height: AppSpacing.xxs),
                AppText.small(
                  'Enable them in your device settings to receive reflection reminders for this goal.',
                  colorType: AppColorType.textLight,
                ),
                const SizedBox(height: AppSpacing.sm),
                AppButton.text(
                  text: 'Open Settings',
                  icon: Icons.arrow_forward_rounded,
                  textColor: AppColorType.primary,
                  iconColor: AppColorType.primary,
                  smallText: true,
                  boldText: true,
                  showBorder: true,
                  iconOnRight: true,
                  onPressed: () {
                    _permissionCubit.openSettings();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimePicker(
    BuildContext context,
    GoalCreationWizardState state,
  ) {
    final minuteOfDay = state.reflectionReminderMinuteOfDay;
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    final timeOfDay = TimeOfDay(hour: hour, minute: minute);
    final formattedTime = timeOfDay.format(context);

    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.xs),
      onTap: () async {
        final result = await TimePickerService.pickTime(
          context,
          initialMinuteOfDay: minuteOfDay,
        );
        if (result != null && context.mounted) {
          context.read<GoalCreationWizardBloc>().add(
            GoalCreationWizardEvent.updateReminderTime(minuteOfDay: result),
          );
        }
      },
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body('Reminder Time', boldText: true),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(
                  'At what time would you like to receive the reflection reminder notifications?',
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.mdx),
          AppText.body(formattedTime, colorType: AppColorType.primary),
        ],
      ),
    );
  }
}
