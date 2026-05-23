import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/services/post_auth_setup_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// Returns null if the user cancels the OAuth flow.
@injectable
class LinkAnonAccountUseCase
    implements UseCase<LinkAccountResult?, LinkMethod> {
  LinkAnonAccountUseCase(
    this._authRepository,
    this._userRepository,
    this._postAuthSetupService,
  );

  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  final PostAuthSetupService _postAuthSetupService;

  @override
  Future<Result<LinkAccountResult?>> call(LinkMethod method) async {
    LoggerService.logDebug(
      'LinkAnonAccountUseCase: linking anonymous account method=${method.runtimeType}',
    );
    try {
      final isSignedInResult = await _authRepository.isSignedIn();
      if (isSignedInResult is Failure || !isSignedInResult.getValue()!) {
        return const Failure('No user is currently signed in');
      }

      final currentUserResult = await _userRepository.getCurrentUser();
      if (currentUserResult is Failure ||
          currentUserResult.getValue() == null) {
        return const Failure('Failed to get current user');
      }

      final currentUser = currentUserResult.getValue()!;
      if (!currentUser.isAnonymous) {
        return const Failure('Current user is not anonymous');
      }

      final ({
        String email,
        String userName,
        EventAuthMethod authMethod,
        String? appleUserIdentifier,
      })
      linkData;

      switch (method) {
        case LinkWithEmail():
          final linkResult = await _authRepository.linkAnonymousAccount(
            email: method.email,
            password: method.password,
          );
          if (linkResult is Failure) {
            return Failure(
              'Failed to link anonymous account: ${linkResult.message}',
            );
          }
          linkData = (
            email: method.email,
            userName: method.userName,
            authMethod: EventAuthMethod.email,
            appleUserIdentifier: null,
          );

        case LinkWithGoogle():
          final linkResult = await _authRepository
              .linkAnonymousAccountWithGoogle();
          switch (linkResult) {
            case Failure(:final message):
              return Failure(
                'Failed to link anonymous account with Google: $message',
              );
            case Success(:final value):
              if (value == null) {
                // User cancelled.
                return const Success(null);
              }
              linkData = (
                email: value.email,
                userName: value.displayName ?? value.email.split('@').first,
                authMethod: EventAuthMethod.google,
                appleUserIdentifier: null,
              );
          }

        case LinkWithApple():
          final linkResult = await _authRepository
              .linkAnonymousAccountWithApple();
          switch (linkResult) {
            case Failure(:final message):
              return Failure(
                'Failed to link anonymous account with Apple: $message',
              );
            case Success(:final value):
              if (value == null) {
                // User cancelled.
                return const Success(null);
              }
              linkData = (
                email: value.email,
                userName: value.displayName ?? value.email.split('@').first,
                authMethod: EventAuthMethod.apple,
                appleUserIdentifier: value.providerUserId,
              );
          }
      }

      return _postAuthSetupService.handleAccountLink(
        currentUser: currentUser,
        email: linkData.email,
        userName: linkData.userName,
        linkMethod: linkData.authMethod,
        appleUserIdentifier: linkData.appleUserIdentifier,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to link anonymous account';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
