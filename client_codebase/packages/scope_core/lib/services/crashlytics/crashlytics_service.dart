import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/services/crashlytics/crashlytics_provider.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton()
class CrashlyticsService {
  CrashlyticsService(
    this._provider,
    this._authRepository,
  );

  final CrashlyticsProvider _provider;
  final AuthRepository _authRepository;
  StreamSubscription<String?>? _authSubscription;

  Future<void> initialize() async {
    try {
      _watchUserIdForCrashes();
    } on Exception catch (e, stackTrace) {
      LoggerService.logErrorToCrashlytics(
        message: 'CrashlyticsService: Failed to initialize',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  void _watchUserIdForCrashes() {
    _authSubscription = _authRepository.authStateChanges.listen(
      (userId) async {
        try {
          await _provider.setUserIdentifier(userId);
          // Tag the user type so triage in the Crashlytics console is quick.
          await _provider.setCustomKey(
            _keyUserType,
            _authRepository.isCurrentUserAnonymous()
                ? 'anonymous'
                : 'authenticated',
          );
        } on Exception catch (e, stackTrace) {
          LoggerService.logError(
            'CrashlyticsService: Failed to set user ID',
            e,
            stackTrace,
          );
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        LoggerService.logError(
          'CrashlyticsService: Auth state stream error',
          error,
          stackTrace,
        );
      },
    );
  }

  // Per-session triage keys. App version, platform, OS, device, locale etc.
  // are auto-collected by the SDK, do not duplicate those here.
  static const String _keyUserType = 'user_type';
  static const String _keyLastSyncTime = 'last_sync_time';
  static const String _keyLastSyncStatus = 'last_sync_status';

  // Called from SyncService.performSync after each sync attempt.
  Future<void> setLastSync({
    required DateTime time,
    required bool success,
  }) async {
    await setCustomKey(_keyLastSyncTime, time.toUtc().toIso8601String());
    await setCustomKey(_keyLastSyncStatus, success ? 'success' : 'error');
  }

  Future<void> recordError(
    dynamic error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) async {
    try {
      await _provider.recordError(
        error,
        stackTrace,
        reason: reason,
        fatal: fatal,
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'CrashlyticsService: Failed to record error',
        e,
        stackTrace,
      );
    }
  }

  Future<void> setCustomKey(String key, Object value) async {
    try {
      await _provider.setCustomKey(key, value);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'CrashlyticsService: Failed to set custom key',
        e,
        stackTrace,
      );
    }
  }

  Future<void> setCrashlyticsCollectionEnabled({required bool enabled}) async {
    try {
      await _provider.setCrashlyticsCollectionEnabled(enabled: enabled);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'CrashlyticsService: Failed to update collection enabled status',
        e,
        stackTrace,
      );
    }
  }

  void dispose() {
    _authSubscription?.cancel();
  }
}
