import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/session_cleanup_service.dart';
import 'package:scope_core/utils/result.dart';

// Unlike account deletion, this keeps the Firebase Auth account, the
// encryption key, and the user's username and email.
@injectable
class ResetAccountUseCase implements UseCase<void, NoParams> {
  ResetAccountUseCase(
    this._remoteDbDataSource,
    this._authRepository,
    this._sessionCleanupService,
    this._analyticsService,
    this._userRepository,
  );

  final RemoteDbDataSource _remoteDbDataSource;
  final AuthRepository _authRepository;
  final SessionCleanupService _sessionCleanupService;
  final AnalyticsService _analyticsService;
  final UserRepository _userRepository;

  @override
  Future<Result<void>> call(NoParams params) async {
    try {
      LoggerService.logDebug('Checking Apple re-authentication...');
      final appleReauthResult = await _authRepository
          .reauthenticateWithAppleIfNeeded();
      if (appleReauthResult is Failure) {
        LoggerService.logError(
          'Apple re-authentication failed: '
          '${appleReauthResult.getFailureMessage()}',
        );
        return Failure(
          appleReauthResult.getFailureMessage() ??
              'Failed to re-authenticate with Apple',
        );
      }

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

      // Backend returns the new User.ResetAt so we can mirror it locally
      // and keep the next sync's clientResetAtUtc aligned.
      LoggerService.logDebug('Calling backend to reset user account...');
      final resetResult = await _remoteDbDataSource.resetCurrentUserAccount();

      DateTime? serverResetAtUtc;
      switch (resetResult) {
        case Failure(:final message):
          LoggerService.logErrorToCrashlytics(
            message: 'Backend account reset failed: $message',
          );
          return Failure(message);
        case Success(:final value):
          LoggerService.logDebug('Backend account reset successful');
          serverResetAtUtc = value;

          // Log before cleanup because cleanup wipes the event buffer.
          unawaited(
            _analyticsService.logEvent(
              const AnalyticsEvent.accountReset(),
            ),
          );
      }

      // Identity-preserving local wipe. Shared with the remote-reset path
      // via SessionCleanupService.
      LoggerService.logDebug('Resetting local state (identity-preserving)...');
      final settingsResult = await _sessionCleanupService
          .clearUserStateForAccountReset();
      if (settingsResult is Failure) {
        LoggerService.logErrorToCrashlytics(
          message:
              'Failed to reset settings: ${settingsResult.getFailureMessage()}',
        );
      }

      // Mirror the server's new ResetAt into the user row so the first
      // post-reset sync doesn't trip the reset barrier and fall through
      // the remote-reset path. Non-fatal: a single 409 cycle recovers it.
      if (serverResetAtUtc != null) {
        final writeResult = await _userRepository.setCurrentUserLastResetAtUtc(
          serverResetAtUtc,
        );
        if (writeResult is Failure) {
          LoggerService.logErrorToCrashlytics(
            message:
                'Failed to persist serverResetAtUtc after self-reset: '
                '${writeResult.getFailureMessage()}',
          );
        }
      }

      LoggerService.logDebug('Account reset completed successfully');
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to reset account';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
