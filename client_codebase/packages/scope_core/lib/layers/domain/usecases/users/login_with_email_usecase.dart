import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/services/post_auth_setup_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class LoginWithEmailUseCase implements UseCase<void, LoginDto> {
  LoginWithEmailUseCase(
    this._authRepository,
    this._postAuthSetupService,
  );

  final AuthRepository _authRepository;
  final PostAuthSetupService _postAuthSetupService;

  @override
  Future<Result<void>> call(LoginDto dto) async {
    LoggerService.logDebug('LoginWithEmailUseCase: logging in with email');
    try {
      final authResult = await _authRepository.signInWithEmailAndPassword(
        email: dto.email,
        password: dto.password,
      );

      if (authResult is Failure<void>) {
        return Failure(
          'Failed to login with email',
          errorCode: authResult.errorCode,
        );
      }

      final userId = _authRepository.getCurrentUserIdOrThrow();

      return _postAuthSetupService.setupExistingUser(
        userId: userId,
        authMethod: EventAuthMethod.email,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to login user with email';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
