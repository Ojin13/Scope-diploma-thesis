import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/time_picker_service.dart';
import 'package:scope/app/ui/modals/notification_permission_denied_modal.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope/features/notification/domain/usecases/notification_permission_result.dart';
import 'package:scope/features/notification/domain/usecases/request_notification_permission_usecase.dart';
import 'package:scope_design/scope_design.dart';

// parent supplies form controls for the three static keys below
class RetrospectionRemindersSection extends StatelessWidget {
  const RetrospectionRemindersSection({
    required this.form,
    this.showMonthly = true,
    super.key,
  });

  static const String weeklyEnabledKey = 'weekly_retrospection_enabled';
  static const String monthlyEnabledKey = 'monthly_retrospection_enabled';
  static const String reminderMinuteOfDayKey = 'reminder_minute_of_day';

  final FormGroup form;

  // false for goals shorter than a month
  final bool showMonthly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(
          title: 'Retrospection Reminders',
          icon: Icons.notifications_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        ReactiveFormConsumer(
          builder: (context, formGroup, _) {
            final weeklyEnabled =
                formGroup.control(weeklyEnabledKey).value as bool? ?? false;
            final monthlyEnabled =
                formGroup.control(monthlyEnabledKey).value as bool? ?? false;
            final anyEnabled = weeklyEnabled || monthlyEnabled;

            return AppContainerDivided(
              items: [
                _ReminderToggleRow(
                  title: 'Weekly reminders',
                  subtitle:
                      'Get notified at the end of each week to reflect '
                      'on your weekly progress.',
                  enabled: weeklyEnabled,
                  onChanged: (value) => _onToggleChanged(
                    context: context,
                    controlKey: weeklyEnabledKey,
                    value: value,
                    otherEnabled: monthlyEnabled,
                  ),
                ),
                if (showMonthly)
                  _ReminderToggleRow(
                    title: 'Monthly reminders',
                    subtitle:
                        'Get notified at the end of each month to reflect '
                        'on your monthly progress.',
                    enabled: monthlyEnabled,
                    onChanged: (value) => _onToggleChanged(
                      context: context,
                      controlKey: monthlyEnabledKey,
                      value: value,
                      otherEnabled: weeklyEnabled,
                    ),
                  ),
                if (anyEnabled) _ReminderTimePickerRow(form: form),
              ],
            );
          },
        ),
      ],
    );
  }

  Future<void> _onToggleChanged({
    required BuildContext context,
    required String controlKey,
    required bool value,
    required bool otherEnabled,
  }) async {
    if (!value) {
      form.control(controlKey).value = false;
      return;
    }

    // ask for permission only on the first toggle being turned on
    if (!otherEnabled) {
      final permissionResult =
          await getIt<RequestNotificationPermissionUseCase>()();
      switch (permissionResult) {
        case NotificationPermissionResult.granted:
          form.control(controlKey).value = true;
        case NotificationPermissionResult.permanentlyDenied:
          if (context.mounted) {
            await NotificationPermissionDeniedModal.show();
          }
        case NotificationPermissionResult.denied:
          break;
      }
    } else {
      form.control(controlKey).value = true;
    }
  }
}

class _ReminderToggleRow extends StatelessWidget {
  const _ReminderToggleRow({
    required this.title,
    required this.subtitle,
    required this.enabled,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: AppSpacing.xs),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(title, boldText: true),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(subtitle, colorType: AppColorType.textLight),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        AppSwitch(value: enabled, onChanged: onChanged),
      ],
    );
  }
}

class _ReminderTimePickerRow extends StatelessWidget {
  const _ReminderTimePickerRow({required this.form});

  final FormGroup form;

  @override
  Widget build(BuildContext context) {
    return ReactiveValueListenableBuilder<int>(
      formControlName: RetrospectionRemindersSection.reminderMinuteOfDayKey,
      builder: (context, control, _) {
        final minuteOfDay =
            control.value ?? defaultRetrospectionReminderMinuteOfDay;
        final timeOfDay = TimeOfDay(
          hour: minuteOfDay ~/ 60,
          minute: minuteOfDay % 60,
        );

        return InkWell(
          onTap: () async {
            final result = await TimePickerService.pickTime(
              context,
              initialMinuteOfDay: minuteOfDay,
            );
            if (result != null) {
              form
                      .control(
                        RetrospectionRemindersSection.reminderMinuteOfDayKey,
                      )
                      .value =
                  result;
            }
          },
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.body('Reminder Time', boldText: true),
                      const SizedBox(height: AppSpacing.xs),
                      AppText.small(
                        'Sent on the last day of each period.',
                        colorType: AppColorType.textLight,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.md),
                child: AppText.body(
                  timeOfDay.format(context),
                  colorType: AppColorType.primary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
