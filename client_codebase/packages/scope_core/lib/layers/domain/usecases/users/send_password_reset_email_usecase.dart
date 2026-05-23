import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class SendPasswordResetEmailUseCase implements UseCase<void, PasswordResetDto> {
  SendPasswordResetEmailUseCase(
    this._authRepository,
    this._analyticsService,
  );

  final AuthRepository _authRepository;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<void>> call(PasswordResetDto dto) async {
    LoggerService.logDebug(
      'SendPasswordResetEmailUseCase: sending password reset email',
    );
    try {
      final result = await _authRepository.sendPasswordResetEmail(
        email: dto.email,
      );

      switch (result) {
        case Success():
          LoggerService.logDebug(
            'SendPasswordResetEmailUseCase: password reset email sent',
          );

          unawaited(
            _analyticsService.logEvent(
              const AnalyticsEvent.passwordResetRequested(),
            ),
          );

          return const Success(null);
        case Failure(:final message):
          LoggerService.logError(
            'Failed to send password reset email: $message',
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to send password reset email';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
