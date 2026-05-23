import 'package:scope_core/utils/result.dart';

// Implemented in the app layer where Flutter plugins are available.
abstract class NotificationRepository {
  Future<void> initialize({
    required void Function(String? payload) onNotificationTap,
  });

  Future<bool> requestPermissions();

  Future<bool> isPermissionGranted();

  // True if the user permanently denied permission so we can no longer
  // prompt and must point them at system settings.
  Future<bool> isPermissionPermanentlyDenied();

  Future<void> openSettings();

  // Without this, Android falls back to inexact scheduling (up to ~15 min
  // delivery jitter). iOS has no analogue and always returns true.
  Future<bool> canScheduleExactAlarms();

  // Android only, iOS is a no-op.
  Future<void> requestExactAlarmsPermission();

  // Set isTimeSensitive only for user-initiated, time-bound events where
  // exact delivery matters (e.g. quest timer completion). On iOS this
  // raises the interruption level so the OS will not batch or defer the
  // notification. Do not use it for reminders, engagement, or marketing -
  // App Review rejects misuse.
  Future<Result<void>> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTimeUtc,
    required String channelId,
    required String channelName,
    String? payload,
    bool recurring = false,
    bool isTimeSensitive = false,
  });

  Future<void> cancelNotification(int id);

  // Used to bulk-cancel a category (e.g. all retrospection reminders) when
  // the user disables that category in settings.
  Future<void> cancelNotificationsByPayloadPrefix(String prefix);

  Future<void> cancelAllNotifications();

  Future<String?> getAppLaunchNotificationPayload();
}
