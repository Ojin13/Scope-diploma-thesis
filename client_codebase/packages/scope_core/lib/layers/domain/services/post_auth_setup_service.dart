import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/models/onboarding/onboarding_enums.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/services/avatar_stats_service.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/link_account_result.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/oauth_sign_in_outcome.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';

// Common steps after a user authenticates (email, Google, Apple, etc.)
// for both new registrations and existing user logins.
@injectable
class PostAuthSetupService {
  PostAuthSetupService(
    this._authRepository,
    this._userRepository,
    this._encryptionService,
    this._secureStorageRepository,
    this._analyticsService,
    this._settingsRepository,
  );

  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  final EncryptionService _encryptionService;
  final SecureStorageRepository _secureStorageRepository;
  final AnalyticsService _analyticsService;
  final SettingsRepository _settingsRepository;

  // Creates encryption key, recovery code, and user on the backend.
  // Returns the recovery code on success, or null when we pivoted to
  // setupExistingUser (Firebase said isNewUser but the backend already had
  // them - a known quirk on Google/Apple).
  // On any other create failure the Firebase Auth account is deleted to
  // clean up the orphan from the failed registration.
  Future<Result<String?>> setupNewUser({
    required String userId,
    required String email,
    required String userName,
    required EventAuthMethod authMethod,
    String? appleUserIdentifier,
  }) async {
    final onboardingData = await _readOnboardingProfile();

    final user = AppUser(
      id: userId,
      userName: userName,
      isAnonymous: false,
      email: email,
      isDeleted: false,
      goldAmount: 0,
      expAmount: 0,
      appleUserIdentifier: appleUserIdentifier,
      gender: onboardingData.gender,
      birthYear: onboardingData.birthYear,
    );

    final encryptionKey = await _encryptionService.createAesKey();
    final recoveryCode = _encryptionService.generateRecoveryCode();

    final encryptedEncryptionKey = await _encryptionService
        .encryptEncryptionKeyWithRecoveryCode(recoveryCode, encryptionKey);

    // HMAC key for request signing.
    final hmacKey = await _encryptionService.createAesKey();

    final createResult = await _userRepository.createUserWithRecoveryCode(
      user,
      encryptedEncryptionKey,
      hmacKey,
    );

    switch (createResult) {
      case Failure(:final errorCode, :final message):
        if (errorCode == ApiErrorCode.userAlreadyExists) {
          // Firebase said isNewUser but the backend already has them. Do
          // NOT delete the Firebase account - pivot to existing-user setup.
          // The in-memory key and recovery code above never hit storage
          // because setEncryptionKey only runs on the success path below.
          LoggerService.logDebug(
            'setupNewUser: backend reports user already exists, '
            'pivoting to setupExistingUser',
          );
          final pivotResult = await setupExistingUser(
            userId: userId,
            authMethod: authMethod,
            appleUserIdentifier: appleUserIdentifier,
          );
          if (pivotResult is Failure) {
            // Keep the userAlreadyExists code so the Bloc can show the
            // right message instead of a generic setup-failed snackbar.
            return Failure<String?>(
              pivotResult.getFailureMessage() ?? 'Setup failed',
              errorCode: ApiErrorCode.userAlreadyExists,
            );
          }
          return const Success<String?>(null);
        }

        // Anything else (network, validation, 500): clean up the orphan
        // Firebase account.
        await _authRepository.deleteAccount();
        return Failure<String?>(
          'Failed to create user: $message',
          errorCode: errorCode,
        );

      case Success():
        break;
    }

    await _secureStorageRepository.setEncryptionKey(encryptionKey);
    await _secureStorageRepository.setHmacKey(hmacKey);

    await _analyticsService.setUserId(userId);
    _setOnboardingAnalyticsProperties(onboardingData);
    unawaited(
      _analyticsService.setUserProperty(
        name: AnalyticsConstants.userPropChecklistCompleted,
        value: 'false',
      ),
    );
    _setGameStateUserProperties(user: user);
    unawaited(
      _analyticsService.logEvent(
        AnalyticsEvent.signUp(method: authMethod),
      ),
    );

    unawaited(_settingsRepository.clearOnboardingProfile());

    return Success<String?>(recoveryCode);
  }

  // Fetches the user from the server and saves them locally. Used when a
  // user logs in on a new device or after clearing local data. HMAC key is
  // fetched first (that endpoint skips HMAC validation) so the following
  // user fetch can be signed.
  Future<Result<void>> setupExistingUser({
    required String userId,
    required EventAuthMethod authMethod,
    String? appleUserIdentifier,
  }) async {
    // Storing the key locally lets the signing interceptor sign later
    // requests, including the user fetch below.
    final hmacKeyResult = await _userRepository.fetchHmacKey();
    switch (hmacKeyResult) {
      case Success(:final value):
        await _secureStorageRepository.setHmacKey(value);
      case Failure(:final message):
        LoggerService.logError('Failed to fetch HMAC key: $message');
        return const Failure('Failed to fetch signing key');
    }

    // Current-user endpoint carries private fields (avatarClass,
    // gold/silver/exp, combat stats, real-life stats, checklist flag,
    // gender, birth year). The cross-user /users/{id} endpoint returns
    // only a public summary and would leave those blank until sync.
    final fetchResult = await _userRepository.fetchCurrentUser();

    AppUser fetchedUser;
    switch (fetchResult) {
      case Success(:final value):
        final userToSave = appleUserIdentifier != null
            ? value.copyWith(appleUserIdentifier: appleUserIdentifier)
            : value;
        final createResult = await _userRepository.create(userToSave);
        if (createResult is Failure) {
          LoggerService.logError(
            'Failed to save user locally: ${createResult.getFailureMessage()}',
          );
          return const Failure('Failed to save user data locally');
        }
        fetchedUser = userToSave;
      case Failure(:final message):
        LoggerService.logError('Failed to fetch user after login: $message');
        return const Failure('Failed to fetch user data');
    }

    await _analyticsService.setUserId(userId);
    _setOnboardingAnalyticsProperties((
      gender: fetchedUser.gender,
      birthYear: fetchedUser.birthYear,
    ));
    unawaited(
      _analyticsService.setUserProperty(
        name: AnalyticsConstants.userPropChecklistCompleted,
        value: fetchedUser.hasCompletedChecklist ? 'true' : 'false',
      ),
    );
    _setGameStateUserProperties(user: fetchedUser);
    unawaited(
      _analyticsService.logEvent(
        AnalyticsEvent.login(method: authMethod),
      ),
    );

    // Wipe leftover onboarding prefs so they cannot leak into a future
    // registration on the same device (onboard, log in, log out, then a
    // different user registers).
    unawaited(_settingsRepository.clearOnboardingProfile());

    return const Success(null);
  }

  // Branches on isNewUser and returns OAuthSignInOutcome so callers can
  // pattern-match on the three cases: new user with recovery code,
  // existing user, or the Firebase-new-but-backend-exists pivot.
  Future<Result<OAuthSignInOutcome>> setupUser({
    required bool isNewUser,
    required String userId,
    required String email,
    required String userName,
    required EventAuthMethod authMethod,
    String? appleUserIdentifier,
  }) async {
    if (isNewUser) {
      final newUserResult = await setupNewUser(
        userId: userId,
        email: email,
        userName: userName,
        authMethod: authMethod,
        appleUserIdentifier: appleUserIdentifier,
      );
      return switch (newUserResult) {
        Success(value: final code?) => Success<OAuthSignInOutcome>(
          OAuthSignInNewUser(recoveryCode: code),
        ),
        // Null recovery code means setupNewUser pivoted to
        // setupExistingUser after the backend reported the user already
        // exists.
        Success() => const Success<OAuthSignInOutcome>(
          OAuthSignInExistingUser(),
        ),
        Failure(:final message, :final errorCode) =>
          Failure<OAuthSignInOutcome>(message, errorCode: errorCode),
      };
    }
    final existingResult = await setupExistingUser(
      userId: userId,
      authMethod: authMethod,
      appleUserIdentifier: appleUserIdentifier,
    );
    return switch (existingResult) {
      Success() => const Success<OAuthSignInOutcome>(OAuthSignInExistingUser()),
      Failure(:final message, :final errorCode) => Failure<OAuthSignInOutcome>(
        message,
        errorCode: errorCode,
      ),
    };
  }

  // Steps after linking an anonymous account to a permanent provider
  // (email, Google, Apple, etc.). Updates the local user, generates a
  // recovery code, encrypts the existing key, creates the user remotely,
  // and logs an analytics event.
  Future<Result<LinkAccountResult>> handleAccountLink({
    required AppUser currentUser,
    required String email,
    required String userName,
    required EventAuthMethod linkMethod,
    String? appleUserIdentifier,
  }) async {
    final onboardingData = await _readOnboardingProfile();

    final updatedUser = currentUser.copyWith(
      isAnonymous: false,
      email: email,
      userName: userName,
      appleUserIdentifier: appleUserIdentifier,
      gender: onboardingData.gender,
      birthYear: onboardingData.birthYear,
    );

    final updateResult = await _userRepository.update(updatedUser);
    if (updateResult is Failure) {
      return Failure(
        'Failed to update user: ${updateResult.getFailureMessage()}',
      );
    }

    final encryptionKeyResult = await _secureStorageRepository
        .getEncryptionKey();
    final encryptionKey = encryptionKeyResult.getValue();
    if (encryptionKey == null) {
      return const Failure('Encryption key not found');
    }

    // HMAC key was created during anonymous registration.
    final hmacKeyResult = await _secureStorageRepository.getHmacKey();
    final hmacKey = hmacKeyResult.getValue();
    if (hmacKey == null) {
      return const Failure('HMAC key not found');
    }

    final recoveryCode = _encryptionService.generateRecoveryCode();
    final encryptedEncryptionKey = await _encryptionService
        .encryptEncryptionKeyWithRecoveryCode(recoveryCode, encryptionKey);

    final remoteResult = await _userRepository.createUserRemote(
      updatedUser,
      encryptedEncryptionKey,
      hmacKey,
    );

    if (remoteResult is Failure) {
      LoggerService.logError(
        'Failed to create user remotely: ${remoteResult.getFailureMessage()}. '
        'Rolling back local user to anonymous state.',
      );

      await _userRepository.update(currentUser);
      return const Failure('Failed to create user');
    }

    final userId = _authRepository.getCurrentUserIdOrThrow();
    await _analyticsService.setUserId(userId);
    _setOnboardingAnalyticsProperties(onboardingData);
    _setGameStateUserProperties(user: updatedUser);
    unawaited(
      _analyticsService.logEvent(
        AnalyticsEvent.accountLinked(
          previousMethod: EventAuthMethod.anonymous,
          newMethod: linkMethod,
        ),
      ),
    );

    unawaited(_settingsRepository.clearOnboardingProfile());

    return Success(
      LinkAccountResult(user: updatedUser, recoveryCode: recoveryCode),
    );
  }

  // Returns nulls when no profile is saved or parsing fails.
  Future<({OnboardingGender? gender, int? birthYear})>
  _readOnboardingProfile() async {
    try {
      final result = await _settingsRepository.getOnboardingProfile();
      if (result case Success(:final value)) {
        final json = jsonDecode(value) as Map<String, dynamic>;
        final genderName = json['gender'] as String?;
        final gender = genderName != null
            ? OnboardingGender.values.cast<OnboardingGender?>().firstWhere(
                (g) => g!.name == genderName,
                orElse: () => null,
              )
            : null;
        final birthYear = json['birthYear'] as int?;
        return (gender: gender, birthYear: birthYear);
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to read onboarding profile from prefs',
        e,
        stackTrace,
      );
    }
    return (gender: null, birthYear: null);
  }

  void _setOnboardingAnalyticsProperties(
    ({OnboardingGender? gender, int? birthYear}) onboardingData,
  ) {
    if (onboardingData.gender != null) {
      unawaited(
        _analyticsService.setUserProperty(
          name: AnalyticsConstants.userPropGender,
          value: onboardingData.gender!.name,
        ),
      );
    }
    if (onboardingData.birthYear != null) {
      unawaited(
        _analyticsService.setUserProperty(
          name: AnalyticsConstants.userPropBirthYear,
          value: onboardingData.birthYear.toString(),
        ),
      );
    }
  }

  // Call from every post-auth path so new and returning users get the
  // same cohort dimensions. Auth method is not set here - the login and
  // sign_up events already carry it via their method param, which GA4
  // exposes as a segmentation dimension.
  void _setGameStateUserProperties({required AppUser user}) {
    unawaited(
      _analyticsService.setUserProperty(
        name: AnalyticsConstants.userPropAvatarClass,
        value: user.avatarClass?.name ?? 'none',
      ),
    );
    unawaited(
      _analyticsService.setUserProperty(
        name: AnalyticsConstants.userPropAvatarLevel,
        value: AvatarStatsService.calculateLevel(user).toString(),
      ),
    );
  }
}
