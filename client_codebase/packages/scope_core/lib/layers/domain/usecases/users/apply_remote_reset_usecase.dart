import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/session_cleanup_service.dart';
import 'package:scope_core/utils/result.dart';

// serverResetAtUtc is the server's current User.ResetAt parsed from the
// sync 409 body. Gets adopted into the local user row so the next sync's
// clientResetAtUtc matches. Null when the signal came from the events
// endpoint (no field on that 409 body); the next post-reset sync learns it.
class ApplyRemoteResetParams {
  const ApplyRemoteResetParams({this.serverResetAtUtc});
  final DateTime? serverResetAtUtc;
}

// Triggered when another device reset the account. Mirrors the local
// half of ResetAccountUseCase so every device ends in identical local
// state. Preserves Firebase session, encryption key, HMAC key,
// onboarding flag, and identity fields.
@injectable
class ApplyRemoteResetUseCase implements UseCase<void, ApplyRemoteResetParams> {
  ApplyRemoteResetUseCase(
    this._sessionCleanupService,
    this._analyticsService,
    this._userRepository,
  );

  final SessionCleanupService _sessionCleanupService;
  final AnalyticsService _analyticsService;
  final UserRepository _userRepository;

  @override
  Future<Result<void>> call(ApplyRemoteResetParams params) async {
    try {
      unawaited(
        _analyticsService.logEvent(const AnalyticsEvent.remoteResetApplied()),
      );

      final settingsResult = await _sessionCleanupService
          .clearUserStateForAccountReset();
      if (settingsResult is Failure) {
        // Non-fatal. DB wipe already succeeded; a stale settings row is
        // cosmetic. Same tolerance as ResetAccountUseCase.
        LoggerService.logErrorToCrashlytics(
          message:
              'Failed to reset settings during remote reset: '
              '${settingsResult.getFailureMessage()}',
        );
      }

      // Adopt the server's ResetAt so the next sync's clientResetAtUtc
      // matches and the barrier passes. Runs after the identity-preserving
      // wipe, which leaves the user row but does not touch lastResetAtUtc.
      if (params.serverResetAtUtc != null) {
        final writeResult = await _userRepository.setCurrentUserLastResetAtUtc(
          params.serverResetAtUtc,
        );
        if (writeResult is Failure) {
          // Non-fatal. Next sync will 409 again with the real timestamp
          // and we converge.
          LoggerService.logErrorToCrashlytics(
            message:
                'Failed to persist serverResetAtUtc after remote reset: '
                '${writeResult.getFailureMessage()}',
          );
        }
      }

      LoggerService.logDebug('Remote reset applied successfully');
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to apply remote reset';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
