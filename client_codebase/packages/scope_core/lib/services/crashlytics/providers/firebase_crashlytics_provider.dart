import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:scope_core/services/crashlytics/crashlytics_provider.dart';

class FirebaseCrashlyticsProvider implements CrashlyticsProvider {
  FirebaseCrashlyticsProvider() : _crashlytics = FirebaseCrashlytics.instance;

  final FirebaseCrashlytics _crashlytics;

  @override
  Future<void> recordError(
    dynamic error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) async {
    await _crashlytics.recordError(
      error,
      stackTrace,
      reason: reason,
      fatal: fatal,
    );
  }

  @override
  Future<void> setUserIdentifier(String? userId) async {
    await _crashlytics.setUserIdentifier(userId ?? '');
  }

  @override
  Future<void> setCustomKey(String key, Object value) async {
    await _crashlytics.setCustomKey(key, value);
  }

  @override
  Future<bool> setCrashlyticsCollectionEnabled({required bool enabled}) async {
    await _crashlytics.setCrashlyticsCollectionEnabled(enabled);
    return true;
  }
}
