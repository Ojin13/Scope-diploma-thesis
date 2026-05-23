import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_completion_checker.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_reminder_constants.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

// groups habits by minuteOfDay, schedules one individual notification per slot
// or a consolidated one when multiple habits share the slot
// the global daily reminder wins when it lands on the same minute
@injectable
class ReconcileHabitNotificationsUseCase {
  ReconcileHabitNotificationsUseCase(
    this._habitCompletionChecker,
    this._notificationRepository,
    this._settingsService,
  );

  final HabitCompletionChecker _habitCompletionChecker;
  final NotificationRepository _notificationRepository;
  final SettingsService _settingsService;

  Future<void> call() async {
    try {
      final slots = await _collectSlots();

      // clear all existing ones first so stale entries disappear
      await _notificationRepository.cancelNotificationsByPayloadPrefix(
        perHabitReminderPayloadPrefix,
      );
      await _notificationRepository.cancelNotificationsByPayloadPrefix(
        perHabitConsolidatedPayload,
      );

      final groups = <int, List<_HabitSlot>>{};
      for (final slot in slots) {
        groups.putIfAbsent(slot.minuteOfDay, () => []).add(slot);
      }

      final settings = _settingsService.currentSettings;
      final dailyReminderMinuteOfDay = settings.habitReminderEnabled
          ? settings.habitReminderMinuteOfDay
          : null;

      for (final entry in groups.entries) {
        await _reconcileGroup(
          entry.key,
          entry.value,
          dailyReminderMinuteOfDay: dailyReminderMinuteOfDay,
        );
      }

      LoggerService.logDebug(
        'Reconciled per-habit notifications: '
        '${groups.length} time slot(s), ${slots.length} habit(s)',
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to reconcile per-habit notifications',
        e,
        stackTrace,
      );
    }
  }

  Future<List<_HabitSlot>> _collectSlots() async {
    final habits = await _habitCompletionChecker.getHydratedHabitsSnapshot();
    if (habits == null) return [];

    final today = MockableDate.localNow();
    final habitService = HabitService();
    final slots = <_HabitSlot>[];

    for (final habit in habits) {
      if (habit.reminderMinuteOfDay == null) continue;

      // only daily habits get per-habit reminders
      final interval = habit.getIntervalForDate(today);
      if (interval == null ||
          interval.goalIntervalType != GoalIntervalType.perDay) {
        continue;
      }

      final completedResult = habitService.isHabitCompletedForDay(
        habit: habit,
        date: today,
      );
      if (completedResult is Success<bool> && completedResult.value) {
        continue;
      }

      // skip if the reminder slot is already in the past today
      final hour = habit.reminderMinuteOfDay! ~/ 60;
      final minute = habit.reminderMinuteOfDay! % 60;
      final scheduledTime = DateTime(
        today.year,
        today.month,
        today.day,
        hour,
        minute,
      );
      if (scheduledTime.isBefore(today)) continue;

      slots.add(
        _HabitSlot(
          habitId: habit.id,
          habitName: habit.name,
          minuteOfDay: habit.reminderMinuteOfDay!,
        ),
      );
    }

    return slots;
  }

  Future<void> _reconcileGroup(
    int minuteOfDay,
    List<_HabitSlot> slots, {
    required int? dailyReminderMinuteOfDay,
  }) async {
    final consolidatedId = consolidatedHabitNotificationId(minuteOfDay);

    // daily reminder wins, drop the whole group
    if (dailyReminderMinuteOfDay != null &&
        minuteOfDay == dailyReminderMinuteOfDay) {
      for (final slot in slots) {
        await _notificationRepository.cancelNotification(
          perHabitNotificationId(slot.habitId),
        );
      }
      await _notificationRepository.cancelNotification(consolidatedId);

      LoggerService.logDebug(
        'Suppressed ${slots.length} per-habit notification(s) at '
        '$minuteOfDay - daily reminder takes precedence',
      );
      return;
    }

    final today = MockableDate.localNow();
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    final scheduledTime = DateTime(
      today.year,
      today.month,
      today.day,
      hour,
      minute,
    );

    if (slots.length == 1) {
      await _notificationRepository.cancelNotification(consolidatedId);

      final slot = slots.first;
      await _notificationRepository.scheduleNotification(
        id: perHabitNotificationId(slot.habitId),
        title: 'Habit Reminder',
        body: "Don't forget: ${slot.habitName}",
        scheduledTimeUtc: scheduledTime.toUtc(),
        channelId: perHabitReminderChannelId,
        channelName: perHabitReminderChannelName,
        payload: '$perHabitReminderPayloadPrefix${slot.habitId}',
      );
    } else {
      for (final slot in slots) {
        await _notificationRepository.cancelNotification(
          perHabitNotificationId(slot.habitId),
        );
      }

      await _notificationRepository.scheduleNotification(
        id: consolidatedId,
        title: 'Habit Reminders',
        body: 'You have ${slots.length} habits to complete.',
        scheduledTimeUtc: scheduledTime.toUtc(),
        channelId: perHabitReminderChannelId,
        channelName: perHabitReminderChannelName,
        payload: perHabitConsolidatedPayload,
      );
    }
  }
}

class _HabitSlot {
  const _HabitSlot({
    required this.habitId,
    required this.habitName,
    required this.minuteOfDay,
  });

  final String habitId;
  final String habitName;
  final int minuteOfDay;
}
