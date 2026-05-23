import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/session_cleanup_service.dart';
import 'package:scope_core/utils/result.dart';

// Anonymous users have no backend data so we only wipe local state and
// delete the Firebase anonymous user.
@injectable
class DeleteAnonymousAccountUseCase implements UseCase<void, NoParams> {
  DeleteAnonymousAccountUseCase(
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
      'DeleteAnonymousAccountUseCase: deleting anonymous account',
    );
    try {
      // Log before cleanup because cleanup wipes the event buffer.
      unawaited(
        _analyticsService.logEvent(const AnalyticsEvent.accountDeleted()),
      );

      // Full clear including onboarding so a fresh account on this
      // device goes through onboarding again.
      await _sessionCleanupService.clearUserState(
        clearOnboardingCompletion: true,
      );

      LoggerService.logDebug('Deleting Firebase Auth anonymous account...');
      final deleteAuthResult = await _authRepository.deleteAccount();
      if (deleteAuthResult is Failure) {
        // Non-fatal: local data is already cleared.
        LoggerService.logError(
          'Failed to delete Firebase Auth account: ${deleteAuthResult.getFailureMessage()}',
        );
      }

      LoggerService.logDebug(
        'Anonymous account deletion completed successfully',
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete anonymous account';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
