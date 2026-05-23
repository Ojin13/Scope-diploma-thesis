import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/session_cleanup_service.dart';
import 'package:scope_core/utils/result.dart';

// Firebase deletion runs before local cleanup so the auth stream emits
// null first. Otherwise the router sees firebaseUser != null with an
// already-wiped local user and flashes AccountRecoveryPage.
@injectable
class DeleteAccountUseCase implements UseCase<void, NoParams> {
  DeleteAccountUseCase(
    this._remoteDbDataSource,
    this._authRepository,
    this._analyticsService,
    this._sessionCleanupService,
  );

  final RemoteDbDataSource _remoteDbDataSource;
  final AuthRepository _authRepository;
  final AnalyticsService _analyticsService;
  final SessionCleanupService _sessionCleanupService;

  @override
  Future<Result<void>> call(NoParams params) async {
    try {
      // Apple token must be revoked before account deletion per App Store
      // Guideline 5.1.1. No-op for non-Apple users.
      LoggerService.logDebug('Checking Apple token revocation...');
      final revokeResult = await _authRepository.revokeAppleTokenIfNeeded();
      if (revokeResult is Failure) {
        LoggerService.logError(
          'Apple token revocation failed: ${revokeResult.getFailureMessage()}',
        );
        return Failure(
          revokeResult.getFailureMessage() ?? 'Failed to revoke Apple token',
        );
      }

      // Google-only users need reauth before Firebase account deletion.
      LoggerService.logDebug('Checking Google re-authentication...');
      final googleReauthResult = await _authRepository
          .reauthenticateWithGoogleIfNeeded();
      if (googleReauthResult is Failure) {
        LoggerService.logError(
          'Google re-authentication failed: '
          '${googleReauthResult.getFailureMessage()}',
        );
        return Failure(
          googleReauthResult.getFailureMessage() ??
              'Failed to re-authenticate with Google',
        );
      }

      LoggerService.logDebug('Calling backend to delete user account...');
      final deleteResult = await _remoteDbDataSource.deleteCurrentUserAccount();

      switch (deleteResult) {
        case Failure(:final message):
          LoggerService.logErrorToCrashlytics(
            message: 'Backend account deletion failed: $message',
          );
          return Failure(message);
        case Success():
          LoggerService.logDebug('Backend account deletion successful');
      }

      // Log before cleanup because cleanup wipes the event buffer.
      unawaited(
        _analyticsService.logEvent(const AnalyticsEvent.accountDeleted()),
      );

      LoggerService.logDebug('Deleting Firebase Auth account...');
      final deleteAuthResult = await _authRepository.deleteAccount();
      if (deleteAuthResult is Failure) {
        // Non-fatal: backend data is already gone.
        LoggerService.logErrorToCrashlytics(
          message:
              'Failed to delete Firebase Auth account: ${deleteAuthResult.getFailureMessage()}',
        );
      }

      // Full clear including onboarding so a fresh account on this
      // device goes through onboarding again.
      await _sessionCleanupService.clearUserState(
        clearOnboardingCompletion: true,
      );

      LoggerService.logDebug('Account deletion completed successfully');
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete account';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
