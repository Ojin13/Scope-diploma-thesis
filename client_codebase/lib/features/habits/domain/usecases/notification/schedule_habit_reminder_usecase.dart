import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_completion_checker.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_reminder_constants.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// recurring daily reminder, skipped when all daily habits are done
// or when reminders are disabled
@injectable
class ScheduleHabitReminderUseCase {
  ScheduleHabitReminderUseCase(
    this._notificationRepository,
    this._habitCompletionChecker,
    this._settingsService,
  );

  final NotificationRepository _notificationRepository;
  final HabitCompletionChecker _habitCompletionChecker;
  final SettingsService _settingsService;

  Future<void> call() async {
    try {
      final settings = _settingsService.currentSettings;

      if (!settings.habitReminderEnabled) {
        await _notificationRepository.cancelNotification(
          habitReminderNotificationId,
        );
        return;
      }

      final allCompleted = await _habitCompletionChecker
          .areAllDailyHabitsCompleted();

      if (allCompleted) {
        await _notificationRepository.cancelNotification(
          habitReminderNotificationId,
        );
        return;
      }

      // schedule for today, roll over to tomorrow if already past
      final reminderHour = settings.habitReminderMinuteOfDay ~/ 60;
      final reminderMinute = settings.habitReminderMinuteOfDay % 60;
      final now = MockableDate.localNow();
      var scheduledTime = DateTime(
        now.year,
        now.month,
        now.day,
        reminderHour,
        reminderMinute,
      );
      if (scheduledTime.isBefore(now)) {
        scheduledTime = scheduledTime.nextDay();
      }

      await _notificationRepository.scheduleNotification(
        id: habitReminderNotificationId,
        title: "Don't forget your habits!",
        body: 'You still have habits to complete today.',
        scheduledTimeUtc: scheduledTime.toUtc(),
        channelId: habitReminderChannelId,
        channelName: habitReminderChannelName,
        payload: habitReminderPayload,
        recurring: true,
      );

      LoggerService.logDebug(
        'Scheduled daily habit reminder at '
        '${reminderHour.toString().padLeft(2, '0')}:'
        '${reminderMinute.toString().padLeft(2, '0')}',
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to schedule habit reminder',
        e,
        stackTrace,
      );
    }
  }
}
