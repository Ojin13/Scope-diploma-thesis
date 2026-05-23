import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

@LazySingleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  final _plugin = FlutterLocalNotificationsPlugin();

  @override
  Future<void> initialize({
    required void Function(String? payload) onNotificationTap,
  }) async {
    // Initialize timezone data
    tz.initializeTimeZones();
    final timezoneInfo = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timezoneInfo.identifier));

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    // All request params false - permission is requested explicitly via
    // RequestNotificationPermissionUseCase at user-controlled touchpoints
    // (post-onboarding page, notification settings toggle).
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (response) {
        onNotificationTap(response.payload);
      },
    );
  }

  @override
  Future<bool> requestPermissions() async {
    var granted = false;

    // Android 13+ notification permission
    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin != null) {
      granted = await androidPlugin.requestNotificationsPermission() ?? false;
      // Android 14+ exact alarm permission. requestExactAlarmsPermission only
      // opens system Settings - it does not wait for the user to toggle.
      // We re-check the actual state for logging/diagnostics; scheduling
      // gracefully falls back to inexact alarms if this is denied.
      await androidPlugin.requestExactAlarmsPermission();
      final exactGranted =
          await androidPlugin.canScheduleExactNotifications() ?? false;
      LoggerService.logDebug(
        'Notification permissions: notifications=$granted, exactAlarms=$exactGranted',
      );
    }

    // iOS permission
    final iosPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (iosPlugin != null) {
      granted =
          await iosPlugin.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
    }

    return granted;
  }

  @override
  Future<bool> isPermissionGranted() async {
    final status = await Permission.notification.status;
    return status.isGranted;
  }

  @override
  Future<bool> isPermissionPermanentlyDenied() async {
    final status = await Permission.notification.status;
    return status.isPermanentlyDenied;
  }

  @override
  Future<bool> canScheduleExactAlarms() async {
    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidPlugin == null) {
      return true;
    }
    return await androidPlugin.canScheduleExactNotifications() ?? false;
  }

  @override
  Future<void> requestExactAlarmsPermission() async {
    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidPlugin?.requestExactAlarmsPermission();
  }

  @override
  Future<void> openSettings() async {
    // iOS shows the per-app "Notifications" row in Settings only after the app
    // has called UNUserNotificationCenter.requestAuthorization at least once.
    // Without that, openAppSettings lands on a page with no notifications
    // toggle. Calling requestPermissions here registers the app: a no-op when
    // status is already .denied/.authorized, shows the prompt when
    // .notDetermined. If the user grants via that prompt we skip Settings.
    final iosPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (iosPlugin != null) {
      final granted =
          await iosPlugin.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
      if (granted) {
        return;
      }
    }
    await openAppSettings();
  }

  @override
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
  }) async {
    try {
      final scheduledDate = tz.TZDateTime.from(scheduledTimeUtc, tz.local);

      // On Android 13+, SCHEDULE_EXACT_ALARM is denied by default. If the user
      // hasn't granted it, fall back to inexact (~10 min window) so reminders
      // still fire instead of silently failing.
      final androidPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final canScheduleExact =
          await androidPlugin?.canScheduleExactNotifications() ?? true;
      final scheduleMode = canScheduleExact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle;

      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            channelName,
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentSound: true,
            badgeNumber: 1,
            interruptionLevel: isTimeSensitive
                ? InterruptionLevel.timeSensitive
                : InterruptionLevel.active,
          ),
        ),
        androidScheduleMode: scheduleMode,
        payload: payload,
        matchDateTimeComponents: recurring ? DateTimeComponents.time : null,
      );

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to schedule notification';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<void> cancelNotification(int id) async {
    await _plugin.cancel(id: id);
  }

  @override
  Future<void> cancelNotificationsByPayloadPrefix(String prefix) async {
    final pending = await _plugin.pendingNotificationRequests();
    final matching = pending.where(
      (n) => n.payload != null && n.payload!.startsWith(prefix),
    );
    for (final notification in matching) {
      await _plugin.cancel(id: notification.id);
    }
    LoggerService.logDebug(
      'Cancelled ${matching.length} notifications with prefix "$prefix"',
    );
  }

  @override
  Future<void> cancelAllNotifications() async {
    await _plugin.cancelAll();
  }

  @override
  Future<String?> getAppLaunchNotificationPayload() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details != null && details.didNotificationLaunchApp) {
      return details.notificationResponse?.payload;
    }
    return null;
  }
}
