import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/session_cleanup_service.dart';

@injectable
class SignOutUseCase implements UseCase<void, NoParams> {
  SignOutUseCase(
    this._authRepository,
    this._analyticsService,
    this._sessionCleanupService,
  );

  final AuthRepository _authRepository;
  final AnalyticsService _analyticsService;
  final SessionCleanupService _sessionCleanupService;

  @override
  Future<Result<void>> call(NoParams params) async {
    LoggerService.logDebug('SignOutUseCase: signing out user');
    try {
      final isSignedInResult = await _authRepository.isSignedIn();
      if (isSignedInResult is Failure || !isSignedInResult.getValue()!) {
        return const Failure('No user is currently signed in');
      }

      final signOutResult = await _authRepository.firebaseSignOut();

      if (signOutResult is Failure) {
        return Failure('Failed to sign out: ${signOutResult.message}');
      }

      // Log before cleanup because cleanup wipes the event buffer.
      unawaited(_analyticsService.logEvent(const AnalyticsEvent.signOut()));

      await _sessionCleanupService.clearUserState();

      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to sign out user';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
