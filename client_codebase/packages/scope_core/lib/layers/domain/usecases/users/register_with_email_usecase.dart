import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/services/post_auth_setup_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class RegisterWithEmailUseCase implements UseCase<String, UserRegistrationDto> {
  RegisterWithEmailUseCase(
    this._authRepository,
    this._postAuthSetupService,
  );

  final AuthRepository _authRepository;
  final PostAuthSetupService _postAuthSetupService;

  @override
  Future<Result<String>> call(UserRegistrationDto dto) async {
    LoggerService.logDebug(
      'RegisterWithEmailUseCase: registering new user with email',
    );
    try {
      final authResult = await _authRepository.signUpWithEmailAndPassword(
        email: dto.email,
        password: dto.password,
        userName: dto.userName,
      );

      if (authResult is Failure<void>) {
        return Failure(
          'Failed to sign up with email',
          errorCode: authResult.errorCode,
        );
      }

      final userId = _authRepository.getCurrentUserIdOrThrow();

      final setupResult = await _postAuthSetupService.setupNewUser(
        userId: userId,
        email: dto.email,
        userName: dto.userName,
        authMethod: EventAuthMethod.email,
      );

      switch (setupResult) {
        case Failure(:final message, :final errorCode):
          return Failure(message, errorCode: errorCode);
        case Success(:final value):
          if (value == null) {
            // setupNewUser pivoted to setupExistingUser because the
            // backend already has this user. Can happen if the Firebase
            // account was deleted but the backend row survived, or the
            // other way round. Surface a sign-in hint instead.
            return const Failure(
              'Account already exists, please sign in instead',
              errorCode: ApiErrorCode.userAlreadyExists,
            );
          }
          return Success(value);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to register user with email';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }
}
