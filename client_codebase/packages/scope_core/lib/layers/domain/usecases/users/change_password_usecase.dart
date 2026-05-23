import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// Needs the current password for reauth. Firebase Auth requires this
// for sensitive operations.
@injectable
class ChangePasswordUseCase implements UseCase<void, ChangePasswordDto> {
  ChangePasswordUseCase(
    this._authRepository,
    this._analyticsService,
  );

  final AuthRepository _authRepository;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<void>> call(ChangePasswordDto dto) async {
    LoggerService.logDebug('ChangePasswordUseCase: changing password');
    try {
      final result = await _authRepository.updatePassword(
        currentPassword: dto.currentPassword,
        newPassword: dto.newPassword,
      );

      switch (result) {
        case Success():
          LoggerService.logDebug('Password changed successfully');

          unawaited(
            _analyticsService.logEvent(
              const AnalyticsEvent.passwordChanged(),
            ),
          );

          return const Success(null);
        case Failure(:final message):
          LoggerService.logError('Failed to change password: $message');
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to change password';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
