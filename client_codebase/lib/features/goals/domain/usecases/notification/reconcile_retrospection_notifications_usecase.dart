import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_context.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope/features/goals/domain/usecases/notification/schedule_retrospection_reminder_usecase.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// cancel every goal notification then reschedule from current state.
// custom and premade slots consolidate independently, never across types.
@injectable
class ReconcileRetrospectionNotificationsUseCase {
  ReconcileRetrospectionNotificationsUseCase(
    this._goalRepository,
    this._notificationRepository,
    this._scheduleRetrospectionReminder,
    this._settingsService,
  );

  final GoalRepository _goalRepository;
  final NotificationRepository _notificationRepository;
  final ScheduleRetrospectionReminderUseCase _scheduleRetrospectionReminder;
  final SettingsService _settingsService;

  Future<void> call() async {
    LoggerService.logDebug(
      'ReconcileRetrospectionNotificationsUseCase: reconciling goal '
      'notifications',
    );
    try {
      await _notificationRepository.cancelNotificationsByPayloadPrefix(
        retrospectionReminderPayloadPrefix,
      );
      await _notificationRepository.cancelNotificationsByPayloadPrefix(
        retrospectionConsolidatedPayload,
      );
      await _notificationRepository.cancelNotificationsByPayloadPrefix(
        premadeJournalReminderPayloadPrefix,
      );
      await _notificationRepository.cancelNotificationsByPayloadPrefix(
        premadeJournalConsolidatedPayload,
      );

      if (!_settingsService.currentSettings.retrospectionRemindersEnabled) {
        return;
      }

      final slots = await _collectAllSlots();
      if (slots.isEmpty) return;

      final groups = <_SlotKey, List<_NotificationSlot>>{};
      for (final slot in slots) {
        final key = _SlotKey(
          year: slot.periodEnd.year,
          month: slot.periodEnd.month,
          day: slot.periodEnd.day,
          minuteOfDay: slot.minuteOfDay,
          slotType: slot.slotType,
        );
        groups.putIfAbsent(key, () => []).add(slot);
      }

      for (final entry in groups.entries) {
        await _reconcileGroup(entry.key, entry.value);
      }

      LoggerService.logDebug(
        'Reconciled goal notifications: ${groups.length} time slot(s)',
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to reconcile goal notifications',
        e,
        stackTrace,
      );
    }
  }

  Future<List<_NotificationSlot>> _collectAllSlots() async {
    final streamResult = _goalRepository.getHydratedStream();
    if (streamResult is! Success) {
      LoggerService.logError(
        'Failed to load goals for notification reconciliation',
      );
      return [];
    }

    final rootGoals = await streamResult.getValue()!.first;
    final slots = <_NotificationSlot>[];

    for (final root in rootGoals) {
      if (root.reflectionReminderMinuteOfDay == null) continue;
      if (!root.weeklyRetrospectionEnabled &&
          !root.monthlyRetrospectionEnabled) {
        continue;
      }

      _walkDescendants(root, root, slots);

      // root summary only for custom goals
      if (root.premadeGoalId == null) {
        _evaluateRootSummary(root, slots);
      }
    }

    return slots;
  }

  void _walkDescendants(
    Goal root,
    Goal current,
    List<_NotificationSlot> slots,
  ) {
    for (final child in current.subGoals) {
      if (!child.isCompleted &&
          !child.isDeleted &&
          child.effectiveDeadline.isAfter(MockableDate.localNow())) {
        final context = RetrospectionContext.fromPeriodType(
          child.timePeriod.timePeriodType,
        );
        if (context != null && _isToggleEnabledForContext(root, context)) {
          if (root.premadeGoalId == null) {
            slots.add(
              _NotificationSlot(
                subGoalId: child.id,
                rootGoalId: root.id,
                goalName: root.name,
                periodEnd: child.effectiveDeadline,
                minuteOfDay: root.reflectionReminderMinuteOfDay!,
                context: context,
              ),
            );
          } else {
            // one slot per incomplete guided journal
            for (final journal in child.connectedGuidedJournals) {
              if (!journal.isCompleted) {
                slots.add(
                  _NotificationSlot(
                    subGoalId: child.id,
                    rootGoalId: root.id,
                    goalName: root.name,
                    periodEnd: child.effectiveDeadline,
                    minuteOfDay: root.reflectionReminderMinuteOfDay!,
                    context: context,
                    slotType: _SlotType.premadeJournal,
                    journalName: journal.questionSetName,
                  ),
                );
              }
            }
          }
        }
      }
      _walkDescendants(root, child, slots);
    }
  }

  void _evaluateRootSummary(Goal root, List<_NotificationSlot> slots) {
    if (root.isCompleted || root.isDeleted) return;
    if (root.isContainer) return;
    if (!root.effectiveDeadline.isAfter(MockableDate.localNow())) return;

    final periodType = root.timePeriod.timePeriodType;
    final toggleEnabled = switch (periodType) {
      TimePeriodType.week => root.weeklyRetrospectionEnabled,
      TimePeriodType.month => root.monthlyRetrospectionEnabled,
      TimePeriodType.year || TimePeriodType.day => false,
    };
    if (!toggleEnabled) return;

    // skip root summary if a descendant already covers that deadline
    if (_anyActiveDescendantCoversDeadline(root, root.effectiveDeadline)) {
      return;
    }

    slots.add(
      _NotificationSlot(
        subGoalId: root.id,
        rootGoalId: root.id,
        goalName: root.name,
        periodEnd: root.effectiveDeadline,
        minuteOfDay: root.reflectionReminderMinuteOfDay!,
        context: RetrospectionContext.rootSummary,
      ),
    );
  }

  bool _anyActiveDescendantCoversDeadline(Goal goal, DateTime rootDeadline) {
    for (final sub in goal.subGoals) {
      if (sub.isDeleted) continue;
      if (sub.effectiveDeadline.isSameDay(rootDeadline)) return true;
      if (_anyActiveDescendantCoversDeadline(sub, rootDeadline)) return true;
    }
    return false;
  }

  Future<void> _reconcileGroup(
    _SlotKey key,
    List<_NotificationSlot> slots,
  ) async {
    final isPremade = key.slotType == _SlotType.premadeJournal;

    if (slots.length == 1) {
      if (isPremade) {
        await _schedulePremadeJournalNotification(slots.first);
      } else {
        final slot = slots.first;
        await _scheduleRetrospectionReminder(
          subGoalId: slot.subGoalId,
          rootGoalId: slot.rootGoalId,
          goalName: slot.goalName,
          reminderMinuteOfDay: slot.minuteOfDay,
          periodEnd: slot.periodEnd,
          context: slot.context,
        );
      }
    } else {
      final scheduledTime = DateTime(
        key.year,
        key.month,
        key.day,
        key.minuteOfDay ~/ 60,
        key.minuteOfDay % 60,
      );
      if (scheduledTime.isBefore(MockableDate.localNow())) return;

      if (isPremade) {
        await _notificationRepository.scheduleNotification(
          id: consolidatedPremadeJournalNotificationId(
            DateTime(key.year, key.month, key.day),
            key.minuteOfDay,
          ),
          title: 'Guided Journal Reminders',
          body:
              'Multiple guided journals are due. '
              'Take a moment to reflect on your progress.',
          scheduledTimeUtc: scheduledTime.toUtc(),
          channelId: retrospectionReminderChannelId,
          channelName: retrospectionReminderChannelName,
          payload: premadeJournalConsolidatedPayload,
        );
      } else {
        final consolidatedId = consolidatedRetrospectionNotificationId(
          DateTime(key.year, key.month, key.day),
          key.minuteOfDay,
        );
        final contexts = slots.map((s) => s.context).toSet();
        await _notificationRepository.scheduleNotification(
          id: consolidatedId,
          title: RetrospectionContext.consolidatedTitle(contexts),
          body: RetrospectionContext.consolidatedBody(contexts),
          scheduledTimeUtc: scheduledTime.toUtc(),
          channelId: retrospectionReminderChannelId,
          channelName: retrospectionReminderChannelName,
          payload: retrospectionConsolidatedPayload,
        );
      }
    }
  }

  Future<void> _schedulePremadeJournalNotification(
    _NotificationSlot slot,
  ) async {
    final hour = slot.minuteOfDay ~/ 60;
    final minute = slot.minuteOfDay % 60;
    final scheduledTime = DateTime(
      slot.periodEnd.year,
      slot.periodEnd.month,
      slot.periodEnd.day,
      hour,
      minute,
    );
    if (scheduledTime.isBefore(MockableDate.localNow())) return;

    await _notificationRepository.scheduleNotification(
      id: premadeJournalNotificationId(slot.subGoalId),
      title: 'Guided Journal Reminder',
      body: 'Time to write your ${slot.journalName}.',
      scheduledTimeUtc: scheduledTime.toUtc(),
      channelId: retrospectionReminderChannelId,
      channelName: retrospectionReminderChannelName,
      payload: '$premadeJournalReminderPayloadPrefix${slot.subGoalId}',
    );
  }

  bool _isToggleEnabledForContext(Goal root, RetrospectionContext context) {
    switch (context) {
      case RetrospectionContext.week:
        return root.weeklyRetrospectionEnabled;
      case RetrospectionContext.month:
        return root.monthlyRetrospectionEnabled;
      case RetrospectionContext.rootSummary:
        return false;
    }
  }
}

enum _SlotType { custom, premadeJournal }

class _SlotKey {
  const _SlotKey({
    required this.year,
    required this.month,
    required this.day,
    required this.minuteOfDay,
    required this.slotType,
  });

  final int year;
  final int month;
  final int day;
  final int minuteOfDay;
  final _SlotType slotType;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _SlotKey &&
          year == other.year &&
          month == other.month &&
          day == other.day &&
          minuteOfDay == other.minuteOfDay &&
          slotType == other.slotType;

  @override
  int get hashCode => Object.hash(year, month, day, minuteOfDay, slotType);
}

class _NotificationSlot {
  const _NotificationSlot({
    required this.subGoalId,
    required this.rootGoalId,
    required this.goalName,
    required this.periodEnd,
    required this.minuteOfDay,
    required this.context,
    this.slotType = _SlotType.custom,
    this.journalName,
  });

  final String subGoalId;
  final String rootGoalId;
  final String goalName;
  final DateTime periodEnd;
  final int minuteOfDay;
  final RetrospectionContext context;
  final _SlotType slotType;

  // set for premade journal slots only
  final String? journalName;
}
