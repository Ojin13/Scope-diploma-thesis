import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/adventure_board/domain/usecases/notification/schedule_quest_notification_usecase.dart';
import 'package:scope/features/habits/domain/models/habit_timer.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

// Holds the active timers per habit id. In-memory only, lost on restart.
// Multiple parallel timers across different habits are allowed; one per habit.
@LazySingleton()
class HabitTimerService {
  HabitTimerService(this._notificationRepository, this._settingsService);

  final NotificationRepository _notificationRepository;
  final SettingsService _settingsService;

  final _timers = <String, HabitTimer>{};
  final _subject = BehaviorSubject<Map<String, HabitTimer>>.seeded(const {});

  Stream<Map<String, HabitTimer>> get stream => _subject.stream;

  Map<String, HabitTimer> get current => Map.unmodifiable(_timers);

  HabitTimer? timerFor(String habitId) => _timers[habitId];

  Future<void> startStopwatch(String habitId) async {
    await _stopExistingTimer(habitId);
    _timers[habitId] = HabitTimer.stopwatch(
      habitId: habitId,
      runningSinceUtc: MockableDate.utcNow(),
    );
    _emit();
  }

  void pauseStopwatch(String habitId) {
    final existing = _timers[habitId];
    if (existing is! StopwatchHabitTimer) return;
    if (existing.runningSinceUtc == null) return;

    _timers[habitId] = StopwatchHabitTimer(
      habitId: habitId,
      runningSinceUtc: null,
      accumulated: existing.elapsed,
    );
    _emit();
  }

  void resumeStopwatch(String habitId) {
    final existing = _timers[habitId];
    if (existing is! StopwatchHabitTimer) return;
    if (existing.runningSinceUtc != null) return;

    _timers[habitId] = StopwatchHabitTimer(
      habitId: habitId,
      runningSinceUtc: MockableDate.utcNow(),
      accumulated: existing.accumulated,
    );
    _emit();
  }

  Future<void> startCountdown(String habitId, Duration duration) async {
    await _stopExistingTimer(habitId);

    final startedAtUtc = MockableDate.utcNow();
    final notificationId = _notificationIdFor(habitId);

    if (_settingsService.currentSettings.questNotificationsEnabled) {
      final result = await _notificationRepository.scheduleNotification(
        id: notificationId,
        title: 'Habit timer finished',
        body: 'Tap to start the fight',
        scheduledTimeUtc: startedAtUtc.add(duration),
        channelId: questTimerChannelId,
        channelName: questTimerChannelName,
        payload: questReadyNotificationPayload,
        isTimeSensitive: true,
      );
      if (result is! Success) {
        LoggerService.logDebug(
          'Habit timer notification schedule failed for habit $habitId',
        );
      }
    }

    _timers[habitId] = HabitTimer.countdown(
      habitId: habitId,
      startedAtUtc: startedAtUtc,
      duration: duration,
      notificationId: notificationId,
    );
    _emit();
  }

  // Removes the timer without firing a habit log. Caller is responsible for
  // reading elapsed/duration first if it wants to log a value.
  Future<void> clear(String habitId) async {
    await _stopExistingTimer(habitId);
    _emit();
  }

  Future<void> resetAll() async {
    final ids = _timers.keys.toList();
    for (final id in ids) {
      await _stopExistingTimer(id);
    }
    _emit();
  }

  Future<void> _stopExistingTimer(String habitId) async {
    final existing = _timers.remove(habitId);
    if (existing is CountdownHabitTimer) {
      await _notificationRepository.cancelNotification(existing.notificationId);
    }
  }

  void _emit() {
    _subject.add(Map.unmodifiable(_timers));
  }

  // Stable per-habit id, kept positive to play nicely with native schedulers.
  int _notificationIdFor(String habitId) {
    final base = habitId.hashCode;
    return base < 0 ? -base : base;
  }
}
