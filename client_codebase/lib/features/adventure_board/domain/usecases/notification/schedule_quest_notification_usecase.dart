import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

const String questTimerChannelId = 'quest_timer';
const String questTimerChannelName = 'Quest Timers';
// tap handler routes to the adventure board on this payload
const String questReadyNotificationPayload = 'quest_ready';

@injectable
class ScheduleQuestNotificationUseCase {
  ScheduleQuestNotificationUseCase(
    this._notificationRepository,
    this._settingsService,
  );

  final NotificationRepository _notificationRepository;
  final SettingsService _settingsService;

  Future<void> call(AdventureQuest quest) async {
    LoggerService.logDebug(
      'ScheduleQuestNotificationUseCase: scheduling notification '
      'questId=${quest.id} timerEndTime=${quest.timerEndTime}',
    );
    if (!_settingsService.currentSettings.questNotificationsEnabled) {
      LoggerService.logDebug(
        'Quest notifications disabled - skipping notification '
        'for "${quest.name}"',
      );
      return;
    }

    if (quest.timerEndTime == null) {
      LoggerService.logWarning(
        'Cannot schedule notification: quest has no timerEndTime',
      );
      return;
    }

    if (quest.timerEndTime!.isBefore(MockableDate.utcNow())) {
      LoggerService.logWarning(
        'Cannot schedule notification: timerEndTime is in the past',
      );
      return;
    }

    try {
      await _notificationRepository.scheduleNotification(
        id: quest.id.hashCode,
        title: 'Quest Ready!',
        body: '${quest.name} - ready to fight!',
        scheduledTimeUtc: quest.timerEndTime!,
        channelId: questTimerChannelId,
        channelName: questTimerChannelName,
        payload: questReadyNotificationPayload,
        isTimeSensitive: true,
      );

      LoggerService.logDebug(
        'Scheduled quest notification for "${quest.name}" '
        'at ${quest.timerEndTime}',
      );
    } on Exception catch (e, stackTrace) {
      // non critical, quest activation already succeeded
      LoggerService.logError(
        'Failed to schedule quest notification',
        e,
        stackTrace,
      );
    }
  }
}
