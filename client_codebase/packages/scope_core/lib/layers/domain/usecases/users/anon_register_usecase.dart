import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class AnonRegisterUseCase implements UseCase<AppUser, NoParams> {
  AnonRegisterUseCase(
    this.authRepository,
    this.userRepository,
    this.encryptionService,
    this.secureStorageRepository,
    this._analyticsService,
  );
  final AuthRepository authRepository;
  final UserRepository userRepository;
  final EncryptionService encryptionService;
  final SecureStorageRepository secureStorageRepository;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<AppUser>> call(NoParams params) async {
    LoggerService.logDebug('AnonRegisterUseCase: registering anonymous user');
    try {
      final isSignedInResult = await authRepository.isSignedIn();

      switch (isSignedInResult) {
        case Success(:final value):
          if (value == true) {
            return const Failure('A user is already registered');
          }
        case Failure(:final message):
          {
            return Failure(message);
          }
      }

      final authResult = await authRepository.signInAnonymously();
      if (authResult is Failure) {
        return Failure('Failed to sign in anonymously: ${authResult.message}');
      }

      final userId = authRepository.getCurrentUserIdOrThrow();

      final user = AppUser(
        id: userId,
        userName: 'Anonymous User',
        isAnonymous: true,
        // Anonymous users have no email.
        email: '',
        isDeleted: false,
        goldAmount: 0,
        expAmount: 0,
      );

      final encryptionKey = await encryptionService.createAesKey();
      await secureStorageRepository.setEncryptionKey(encryptionKey);

      // HMAC key for request signing.
      final hmacKey = await encryptionService.createAesKey();
      await secureStorageRepository.setHmacKey(hmacKey);

      final createResult = await userRepository.create(user);

      if (createResult is Failure) {
        // Roll back auth so we don't leave a Firebase user without a row.
        await authRepository.firebaseSignOut();
        return Failure(
          'Failed to create user: ${createResult.getFailureMessage()}',
        );
      }

      // Set the user id first so the event attributes correctly.
      await _analyticsService.setUserId(userId);
      unawaited(
        _analyticsService.logEvent(
          const AnalyticsEvent.login(method: EventAuthMethod.anonymous),
        ),
      );

      return Success(user);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to register anonymous user';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
