import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/pending_post_reset_sync_holder.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/utils/result.dart';

// Wipes user-scoped state. Called from sign-out, account deletion, remote
// account deletion, and from AuthBloc when Firebase emits no user outside
// a login to catch stale state. Does not touch databasePassphrase,
// app-global SharedPreferences, Firebase Auth, or Bloc/DI lifecycle.
//
// Each step runs best-effort via _runStep / _runResultStep. A failure
// logs to Crashlytics and we continue, so we never leave a half-wiped
// device that would leak state into the next user.
@LazySingleton()
class SessionCleanupService {
  SessionCleanupService(
    this._database,
    this._notificationRepository,
    this._secureStorageRepository,
    this._settingsRepository,
    this._settingsService,
    this._analyticsService,
    this._pendingPostResetSyncHolder,
    this._imageCacheRepository,
  );

  final AppDatabase _database;
  final NotificationRepository _notificationRepository;
  final SecureStorageRepository _secureStorageRepository;
  final SettingsRepository _settingsRepository;
  final SettingsService _settingsService;
  final AnalyticsService _analyticsService;
  final PendingPostResetSyncHolder _pendingPostResetSyncHolder;
  final ImageCacheRepository _imageCacheRepository;

  // Idempotent. Pass clearOnboardingCompletion=true only on account
  // deletion, sign-out keeps it so a returning user skips onboarding.
  Future<void> clearUserState({
    bool clearOnboardingCompletion = false,
  }) async {
    LoggerService.logDebug('SessionCleanup: wiping user-scoped state');

    await _runStep(
      'cancelAllNotifications',
      _notificationRepository.cancelAllNotifications,
    );

    await _runStep('database.resetToDefaults', _database.resetToDefaults);

    await _runStep(
      'imageCacheRepository.clearAll',
      _imageCacheRepository.clearAll,
    );

    await _runResultStep(
      'deleteEncryptionKey',
      _secureStorageRepository.deleteEncryptionKey,
    );
    await _runResultStep(
      'deleteHmacKey',
      _secureStorageRepository.deleteHmacKey,
    );

    await _runResultStep(
      'resetSyncAndNotificationSettings',
      _settingsRepository.resetSyncAndNotificationSettings,
    );
    if (clearOnboardingCompletion) {
      await _runResultStep(
        'resetOnboardingCompletion',
        _settingsRepository.resetOnboardingCompletion,
      );
    }
    // Synchronous in-memory update, no failure path.
    _settingsService.resetLastSyncTime();

    await _runStep(
      'clearOnboardingUserProperties',
      _analyticsService.clearOnboardingUserProperties,
    );
    // Wipes Firebase Analytics device state (userId, app instance ID,
    // event buffer) so stale-state cleanup that skips reInitializeApp
    // still gets a clean slate.
    await _runStep('analyticsService.resetData', _analyticsService.resetData);

    // Runs regardless of earlier failures, outside the try/catch helpers.
    // Clears the remote-reset routing flag whose static field survives
    // getIt.reset().
    _pendingPostResetSyncHolder.clearPendingFlag();
  }

  // Identity-preserving wipe for self-reset and remote-reset. Keeps the
  // user row, zeroes progression, re-seeds premade data, cancels
  // notifications, clears cached images, resets sync/notification
  // settings. Unlike clearUserState this keeps the encryption keys, the
  // Firebase Auth session, hasCompletedOnboarding, analytics user
  // properties, and Firebase Analytics device state - it's "same user,
  // fresh data," not a new install.
  // Returned Result reflects the settings step only; DB reset throws.
  Future<Result<void>> clearUserStateForAccountReset() async {
    LoggerService.logDebug(
      'SessionCleanup: identity-preserving wipe (account reset)',
    );

    await _runStep(
      'cancelAllNotifications',
      _notificationRepository.cancelAllNotifications,
    );

    await _runStep(
      'imageCacheRepository.clearAll',
      _imageCacheRepository.clearAll,
    );

    // Load-bearing. A reset that does not wipe local data is worse than
    // one that throws. Callers catch in ResetAccountUseCase and
    // ApplyRemoteResetUseCase.
    await _database.resetUserDataForAccountReset();

    final settingsResult = await _settingsRepository
        .resetSyncAndNotificationSettings();
    if (settingsResult is Failure) {
      LoggerService.logErrorToCrashlytics(
        message:
            'SessionCleanup (reset): resetSyncAndNotificationSettings '
            'failed: ${settingsResult.getFailureMessage()}',
      );
    }
    return settingsResult;
  }

  // Best-effort helpers

  // Catches and logs so subsequent wipe steps still run. Never throws.
  Future<void> _runStep(
    String label,
    Future<void> Function() step,
  ) async {
    try {
      await step();
    } on Exception catch (e, stack) {
      LoggerService.logErrorToCrashlytics(
        message: 'SessionCleanup: step "$label" threw - continuing cleanup',
        error: e,
        stackTrace: stack,
      );
    }
  }

  // Logs thrown exceptions and returned Failures so silent failures of
  // secure-storage or settings APIs do not go unnoticed.
  Future<void> _runResultStep(
    String label,
    Future<Result<dynamic>> Function() step,
  ) async {
    try {
      final result = await step();
      if (result is Failure) {
        LoggerService.logErrorToCrashlytics(
          message:
              'SessionCleanup: step "$label" returned Failure: '
              '${result.getFailureMessage()}',
        );
      }
    } on Exception catch (e, stack) {
      LoggerService.logErrorToCrashlytics(
        message: 'SessionCleanup: step "$label" threw - continuing cleanup',
        error: e,
        stackTrace: stack,
      );
    }
  }
}
