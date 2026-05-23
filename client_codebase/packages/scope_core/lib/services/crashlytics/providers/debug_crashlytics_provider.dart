import 'package:scope_core/services/crashlytics/crashlytics_provider.dart';
import 'package:scope_core/services/logger_service.dart';

// Logs to the console instead of sending to Firebase. Used in debug
// builds so we do not pollute production crash data.
class DebugCrashlyticsProvider implements CrashlyticsProvider {
  @override
  Future<void> recordError(
    dynamic error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) async {
    final fatalTag = fatal ? '[FATAL]' : '[NON-FATAL]';
    final reasonText = reason != null ? ' - $reason' : '';
    LoggerService.logDebug(
      'Crashlytics [DEBUG] $fatalTag$reasonText: $error\n${stackTrace ?? ""}',
    );
  }

  @override
  Future<void> setUserIdentifier(String? userId) async {
    LoggerService.logDebug('Crashlytics [DEBUG]: setUserIdentifier($userId)');
  }

  @override
  Future<void> setCustomKey(String key, Object value) async {
    LoggerService.logDebug('Crashlytics [DEBUG]: setCustomKey($key: $value)');
  }

  @override
  Future<bool> setCrashlyticsCollectionEnabled({required bool enabled}) async {
    LoggerService.logDebug(
      'Crashlytics [DEBUG]: setCrashlyticsCollectionEnabled($enabled)',
    );
    return true;
  }
}
