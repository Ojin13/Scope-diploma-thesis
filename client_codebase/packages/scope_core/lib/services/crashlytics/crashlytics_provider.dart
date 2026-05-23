abstract class CrashlyticsProvider {
  // Records a non-fatal error that should still be tracked.
  Future<void> recordError(
    dynamic error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  });

  Future<void> setUserIdentifier(String? userId);

  Future<void> setCustomKey(String key, Object value);

  // Returns true if the setting was changed successfully.
  Future<bool> setCrashlyticsCollectionEnabled({required bool enabled});
}
