import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/services/post_auth_setup_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// iOS only. Returns OAuthSignInOutcome so the caller can tell apart
// cancellation, new-user signup, and existing-user sign-in.
@injectable
class SignInWithAppleUseCase implements UseCase<OAuthSignInOutcome, NoParams> {
  SignInWithAppleUseCase(
    this._authRepository,
    this._postAuthSetupService,
  );

  final AuthRepository _authRepository;
  final PostAuthSetupService _postAuthSetupService;

  @override
  Future<Result<OAuthSignInOutcome>> call(NoParams params) async {
    LoggerService.logDebug('SignInWithAppleUseCase: signing in with Apple');
    try {
      final signInResult = await _authRepository.signInWithApple();

      switch (signInResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          if (value == null) {
            return const Success(OAuthSignInCancelled());
          }

          final userId = _authRepository.getCurrentUserIdOrThrow();
          final userName = value.displayName ?? value.email.split('@').first;

          return _postAuthSetupService.setupUser(
            isNewUser: value.isNewUser,
            userId: userId,
            email: value.email,
            userName: userName,
            authMethod: EventAuthMethod.apple,
            appleUserIdentifier: value.providerUserId,
          );
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to sign in with Apple';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
