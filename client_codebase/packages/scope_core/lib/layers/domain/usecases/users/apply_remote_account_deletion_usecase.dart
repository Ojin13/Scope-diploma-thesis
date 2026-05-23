import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/session_cleanup_service.dart';
import 'package:scope_core/utils/result.dart';

// Triggered by a 409 ACCOUNT_DELETED from sync or events. Mirrors the
// local half of DeleteAnonymousAccountUseCase but does not call
// authRepository.deleteAccount - the Firebase account may already be gone
// or may be intentionally kept (backend-only deletion). Firebase sign-out
// is best-effort so local state ends up clean.
// End state matches DeleteAccountUseCase: DB empty, encryption key
// cleared, HMAC key cleared, onboarding flag cleared.
@injectable
class ApplyRemoteAccountDeletionUseCase implements UseCase<void, NoParams> {
  ApplyRemoteAccountDeletionUseCase(
    this._authRepository,
    this._analyticsService,
    this._sessionCleanupService,
  );

  final AuthRepository _authRepository;
  final AnalyticsService _analyticsService;
  final SessionCleanupService _sessionCleanupService;

  @override
  Future<Result<void>> call(NoParams params) async {
    LoggerService.logDebug(
      'ApplyRemoteAccountDeletionUseCase: applying remote account deletion',
    );
    try {
      // Log analytics before cleanup. clearUserState resets the event
      // buffer so late events would be dropped.
      unawaited(
        _analyticsService.logEvent(
          const AnalyticsEvent.remoteAccountDeletionDetected(),
        ),
      );

      // Best-effort sign-out. May throw or no-op if the Firebase account
      // is already gone.
      final signOutResult = await _authRepository.firebaseSignOut();
      if (signOutResult is Failure) {
        LoggerService.logError(
          'Firebase sign-out failed during remote account deletion: '
          '${signOutResult.getFailureMessage()}. Proceeding with local wipe.',
        );
      }

      // Full clear including onboarding so a new sign-up on this device
      // starts from scratch.
      await _sessionCleanupService.clearUserState(
        clearOnboardingCompletion: true,
      );

      LoggerService.logDebug('Remote account deletion applied successfully');
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to apply remote account deletion';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
