import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_context.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class ScheduleRetrospectionReminderUseCase {
  ScheduleRetrospectionReminderUseCase(
    this._notificationRepository,
    this._settingsService,
  );

  final NotificationRepository _notificationRepository;
  final SettingsService _settingsService;

  Future<void> call({
    required String subGoalId,
    required String rootGoalId,
    required String goalName,
    required int reminderMinuteOfDay,
    required DateTime periodEnd,
    required RetrospectionContext context,
  }) async {
    LoggerService.logDebug(
      'ScheduleRetrospectionReminderUseCase: scheduling reminder '
      'subGoal=$subGoalId rootGoal=$rootGoalId '
      'reminderMinuteOfDay=$reminderMinuteOfDay context=${context.name}',
    );
    try {
      if (!_settingsService.currentSettings.retrospectionRemindersEnabled) {
        LoggerService.logDebug(
          'Skipping retrospection reminder for $subGoalId: '
          'globally disabled in notification settings',
        );
        return;
      }

      final reminderHour = reminderMinuteOfDay ~/ 60;
      final reminderMinute = reminderMinuteOfDay % 60;

      final scheduledTime = DateTime(
        periodEnd.year,
        periodEnd.month,
        periodEnd.day,
        reminderHour,
        reminderMinute,
      );

      if (scheduledTime.isBefore(MockableDate.localNow())) {
        return;
      }

      await _notificationRepository.scheduleNotification(
        id: retrospectionNotificationId(subGoalId),
        title: context.notificationTitle,
        body: context.notificationBody(goalName),
        scheduledTimeUtc: scheduledTime.toUtc(),
        channelId: retrospectionReminderChannelId,
        channelName: retrospectionReminderChannelName,
        payload: '$retrospectionReminderPayloadPrefix$subGoalId',
      );

      LoggerService.logDebug(
        'Scheduled retrospection reminder for sub-goal $subGoalId '
        'at ${reminderHour.toString().padLeft(2, '0')}:'
        '${reminderMinute.toString().padLeft(2, '0')} on $periodEnd',
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to schedule retrospection reminder for $subGoalId',
        e,
        stackTrace,
      );
    }
  }
}
