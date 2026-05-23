import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/auth/oauth_sign_in_result.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._firebaseAuth);
  final FirebaseAuth _firebaseAuth;

  static const _appleProviderId = 'apple.com';
  static const _googleProviderId = 'google.com';
  static const _passwordProviderId = 'password';
  @override
  Future<Result<void>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        return const Failure('Sign in failed: No user returned');
      }

      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(
        _getAuthErrorMessage(e),
        errorCode: _mapFirebaseAuthCode(e.code),
      );
    } on Exception catch (e) {
      return Failure('Unexpected error during sign in: $e');
    }
  }

  @override
  Future<Result<void>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String userName,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        return const Failure('Sign up failed: No user returned');
      }

      await credential.user!.updateDisplayName(userName);

      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(
        _getAuthErrorMessage(e),
        errorCode: _mapFirebaseAuthCode(e.code),
      );
    } on Exception catch (e) {
      return Failure('Unexpected error during sign up: $e');
    }
  }

  @override
  Future<Result<OAuthSignInResult?>> signInWithGoogle() async {
    try {
      final googleUser = await GoogleSignIn.instance.authenticate();
      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );

      if (userCredential.user == null) {
        return const Failure('Google sign-in failed: No user returned');
      }

      final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;
      final displayName =
          userCredential.user!.displayName ?? googleUser.displayName;

      // Match email signup behaviour.
      if (displayName != null) {
        await userCredential.user!.updateDisplayName(displayName);
      }

      return Success(
        OAuthSignInResult(
          isNewUser: isNewUser,
          email: userCredential.user!.email ?? googleUser.email,
          displayName: displayName,
        ),
      );
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return const Success(null);
      }
      return Failure('Google sign-in failed: $e');
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error during Google sign-in: $e');
    }
  }

  @override
  Future<Result<void>> signInAnonymously() async {
    try {
      final credential = await _firebaseAuth.signInAnonymously();

      if (credential.user == null) {
        return const Failure('Anonymous sign in failed: No user returned');
      }

      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error during anonymous sign in: $e');
    }
  }

  @override
  Future<Result<void>> firebaseSignOut() async {
    try {
      await _firebaseAuth.signOut();
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error during sign out: $e');
    }
  }

  @override
  Result<String?> getCurrentUserId() {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        return const Success(null);
      }
      return Success(firebaseUser.uid);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to get current user id', e, stackTrace);
      return Failure('Error getting current user: $e');
    }
  }

  @override
  String getCurrentUserIdOrThrow() {
    final result = getCurrentUserId();
    switch (result) {
      case Success(:final value):
        if (value == null) {
          throw Exception('No user is currently signed in');
        }
        return value;
      case Failure():
        throw Exception('Error getting current user ID');
    }
  }

  @override
  Future<Result<bool>> isSignedIn() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      return Success(currentUser != null);
    } on Exception catch (e) {
      return Failure('Error checking sign in status: $e');
    }
  }

  @override
  Future<Result<void>> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error sending password reset email: $e');
    }
  }

  @override
  Future<Result<void>> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Failure('No user is currently signed in');
      }

      // Reauth required before password change.
      final credential = EmailAuthProvider.credential(
        email: currentUser.email!,
        password: currentPassword,
      );
      await currentUser.reauthenticateWithCredential(credential);

      await currentUser.updatePassword(newPassword);
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error updating password: $e');
    }
  }

  @override
  Future<Result<void>> updateProfile({
    String? userName,
    String? profilePictureUrl,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Failure('No user is currently signed in');
      }

      if (userName != null) {
        await currentUser.updateDisplayName(userName);
      }

      if (profilePictureUrl != null) {
        await currentUser.updatePhotoURL(profilePictureUrl);
      }

      // Pull the fresh user data back.
      await currentUser.reload();

      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error updating profile: $e');
    }
  }

  @override
  Future<Result<void>> deleteAccount() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Failure('No user is currently signed in');
      }

      await currentUser.delete();
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error deleting account: $e');
    }
  }

  @override
  Future<Result<void>> reauthenticate({required String password}) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Failure('No user is currently signed in');
      }

      if (currentUser.email == null) {
        return const Failure('User does not have an email address');
      }

      final credential = EmailAuthProvider.credential(
        email: currentUser.email!,
        password: password,
      );

      await currentUser.reauthenticateWithCredential(credential);
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error during re-authentication: $e');
    }
  }

  @override
  Future<Result<void>> linkAnonymousAccount({
    required String email,
    required String password,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Failure('No user is currently signed in');
      }

      if (!currentUser.isAnonymous) {
        return const Failure('Current user is not anonymous');
      }

      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );

      await currentUser.linkWithCredential(credential);
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error linking anonymous account: $e');
    }
  }

  @override
  Future<Result<OAuthSignInResult?>> linkAnonymousAccountWithGoogle() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Failure('No user is currently signed in');
      }

      if (!currentUser.isAnonymous) {
        return const Failure('Current user is not anonymous');
      }

      final googleUser = await GoogleSignIn.instance.authenticate();
      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await currentUser.linkWithCredential(credential);

      return Success(
        OAuthSignInResult(
          isNewUser: false,
          email: currentUser.email ?? googleUser.email,
          displayName: currentUser.displayName ?? googleUser.displayName,
        ),
      );
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return const Success(null);
      }
      return Failure('Google sign-in failed: $e');
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure(
        'Unexpected error linking anonymous account with Google: $e',
      );
    }
  }

  @override
  Future<Result<OAuthSignInResult?>> signInWithApple() async {
    try {
      final apple = await _getAppleOAuthCredential();

      final userCredential = await _firebaseAuth.signInWithCredential(
        apple.oauthCredential,
      );

      if (userCredential.user == null) {
        return const Failure('Apple sign-in failed: No user returned');
      }

      final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;

      // Apple only sends name and email on the first sign-in. Fall back
      // to whatever Firebase already has.
      final appleDisplayName = _buildAppleDisplayName(apple.appleCredential);
      final displayName = appleDisplayName ?? userCredential.user!.displayName;

      // Persist the Apple-provided name now, since we only get it once.
      if (appleDisplayName != null) {
        await userCredential.user!.updateDisplayName(appleDisplayName);
      }

      return Success(
        OAuthSignInResult(
          isNewUser: isNewUser,
          email:
              apple.appleCredential.email ?? userCredential.user!.email ?? '',
          displayName: displayName,
          providerUserId: apple.appleCredential.userIdentifier,
        ),
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) {
        return const Success(null);
      }
      return Failure('Apple sign-in failed: $e');
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error during Apple sign-in: $e');
    }
  }

  @override
  Future<Result<OAuthSignInResult?>> linkAnonymousAccountWithApple() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Failure('No user is currently signed in');
      }

      if (!currentUser.isAnonymous) {
        return const Failure('Current user is not anonymous');
      }

      final apple = await _getAppleOAuthCredential();

      await currentUser.linkWithCredential(apple.oauthCredential);

      final appleDisplayName = _buildAppleDisplayName(apple.appleCredential);

      return Success(
        OAuthSignInResult(
          isNewUser: false,
          email: apple.appleCredential.email ?? currentUser.email ?? '',
          displayName: appleDisplayName ?? currentUser.displayName,
          providerUserId: apple.appleCredential.userIdentifier,
        ),
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) {
        return const Success(null);
      }
      return Failure('Apple sign-in failed: $e');
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure(
        'Unexpected error linking anonymous account with Apple: $e',
      );
    }
  }

  @override
  Future<Result<void>> revokeAppleTokenIfNeeded() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Success(null);
      }

      final hasAppleProvider = currentUser.providerData.any(
        (p) => p.providerId == _appleProviderId,
      );
      if (!hasAppleProvider) {
        return const Success(null);
      }

      // Reauth with Apple to get a fresh authorization code.
      final appleProvider = AppleAuthProvider();
      final credential = await currentUser.reauthenticateWithProvider(
        appleProvider,
      );
      final authCode = credential.additionalUserInfo?.authorizationCode;

      if (authCode != null) {
        await _firebaseAuth.revokeTokenWithAuthorizationCode(authCode);
        LoggerService.logDebug('Apple token revoked successfully');
      }

      return const Success(null);
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) {
        return const Failure('Apple token revocation cancelled by user');
      }
      return Failure('Failed to revoke Apple token: $e');
    } on FirebaseAuthException catch (e) {
      return Failure(
        'Failed to revoke Apple token: ${_getAuthErrorMessage(e)}',
      );
    } on Exception catch (e) {
      return Failure('Failed to revoke Apple token: $e');
    }
  }

  @override
  Future<Result<void>> reauthenticateWithAppleIfNeeded() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Success(null);
      }

      final hasAppleProvider = currentUser.providerData.any(
        (p) => p.providerId == _appleProviderId,
      );
      if (!hasAppleProvider) {
        return const Success(null);
      }

      // Reauth only, no token revoke.
      final appleProvider = AppleAuthProvider();
      await currentUser.reauthenticateWithProvider(appleProvider);
      LoggerService.logDebug('Apple re-authentication successful');

      return const Success(null);
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) {
        return const Failure('Apple re-authentication cancelled by user');
      }
      return Failure('Failed to re-authenticate with Apple: $e');
    } on FirebaseAuthException catch (e) {
      return Failure(
        'Failed to re-authenticate with Apple: ${_getAuthErrorMessage(e)}',
      );
    } on Exception catch (e) {
      return Failure('Failed to re-authenticate with Apple: $e');
    }
  }

  @override
  Future<Result<void>> checkAppleCredentialState(
    String userIdentifier,
  ) async {
    try {
      final credentialState = await SignInWithApple.getCredentialState(
        userIdentifier,
      );
      if (credentialState == CredentialState.revoked) {
        return const Failure('Apple credential revoked');
      }
      return const Success(null);
    } on Exception catch (e) {
      // Skip on simulator and when device is not signed into iCloud.
      LoggerService.logDebug('Apple credential state check failed: $e');
      return const Success(null);
    }
  }

  @override
  bool hasPasswordProvider() {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      return false;
    }
    return currentUser.providerData.any(
      (p) => p.providerId == _passwordProviderId,
    );
  }

  @override
  bool hasGoogleProvider() {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      return false;
    }
    return currentUser.providerData.any(
      (p) => p.providerId == _googleProviderId,
    );
  }

  @override
  bool hasAppleProvider() {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      return false;
    }
    return currentUser.providerData.any(
      (p) => p.providerId == _appleProviderId,
    );
  }

  @override
  Future<Result<void>> reauthenticateWithGoogleIfNeeded() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Success(null);
      }

      final hasGoogleProvider = currentUser.providerData.any(
        (p) => p.providerId == _googleProviderId,
      );
      if (!hasGoogleProvider) {
        return const Success(null);
      }

      // Password and Apple providers handle reauth on their own
      // (password dialog or Apple token revoke), so skip Google reauth.
      final hasPassword = currentUser.providerData.any(
        (p) => p.providerId == _passwordProviderId,
      );
      final hasApple = currentUser.providerData.any(
        (p) => p.providerId == _appleProviderId,
      );
      if (hasPassword || hasApple) {
        return const Success(null);
      }

      // Same pattern as signInWithGoogle.
      final googleUser = await GoogleSignIn.instance.authenticate();
      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await currentUser.reauthenticateWithCredential(credential);
      LoggerService.logDebug('Google re-authentication successful');
      return const Success(null);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return const Failure(
          'Google re-authentication cancelled by user',
        );
      }
      return Failure('Failed to re-authenticate with Google: $e');
    } on FirebaseAuthException catch (e) {
      return Failure(
        'Failed to re-authenticate with Google: ${_getAuthErrorMessage(e)}',
      );
    } on Exception catch (e) {
      return Failure('Failed to re-authenticate with Google: $e');
    }
  }

  @override
  Future<Result<void>> refreshAuthToken() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        return const Failure('No user is currently signed in');
      }

      await currentUser.getIdToken(true); // force refresh
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Failure(_getAuthErrorMessage(e));
    } on Exception catch (e) {
      return Failure('Unexpected error refreshing auth token: $e');
    }
  }

  @override
  bool isCurrentUserAnonymous() {
    return _firebaseAuth.currentUser?.isAnonymous ?? true;
  }

  @override
  Stream<String?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((firebaseUser) {
      if (firebaseUser == null) {
        return null;
      }
      return firebaseUser.uid;
    });
  }

  // Runs the Apple Sign-In nonce flow. Firebase requires it for Apple:
  // we send a SHA-256 of a random nonce to Apple, then pass the raw
  // nonce to Firebase which hashes and compares. Prevents replay attacks.
  Future<
    ({
      OAuthCredential oauthCredential,
      AuthorizationCredentialAppleID appleCredential,
    })
  >
  _getAppleOAuthCredential() async {
    final rawNonce = EncryptionService.generateOAuthNonce();
    final nonce = EncryptionService.sha256ofString(rawNonce);

    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: nonce,
    );

    final oauthCredential = OAuthProvider(_appleProviderId).credential(
      idToken: appleCredential.identityToken,
      rawNonce: rawNonce,
      accessToken: appleCredential.authorizationCode,
    );

    return (
      oauthCredential: oauthCredential,
      appleCredential: appleCredential,
    );
  }

  // Null when Apple didn't give us either name (only sent on first sign-in).
  String? _buildAppleDisplayName(
    AuthorizationCredentialAppleID credential,
  ) {
    final givenName = credential.givenName;
    final familyName = credential.familyName;

    if (givenName == null && familyName == null) {
      return null;
    }

    return [
      if (givenName != null) givenName,
      if (familyName != null) familyName,
    ].join(' ');
  }

  // Null means there's no user-actionable distinction and the Bloc
  // handles it generically.
  ApiErrorCode? _mapFirebaseAuthCode(String code) {
    switch (code) {
      case 'email-already-in-use':
        return ApiErrorCode.emailAlreadyInUse;
      case 'weak-password':
        return ApiErrorCode.weakPassword;
      case 'invalid-email':
        return ApiErrorCode.invalidEmail;
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return ApiErrorCode.invalidCredentials;
      case 'user-disabled':
        return ApiErrorCode.userDisabled;
      case 'too-many-requests':
        return ApiErrorCode.tooManyRequests;
      default:
        return null;
    }
  }

  String _getAuthErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email address';
      case 'wrong-password':
        return 'Incorrect password';
      case 'email-already-in-use':
        return 'An account already exists with this email address';
      case 'weak-password':
        return 'Password is too weak. Please choose a stronger password';
      case 'invalid-email':
        return 'Invalid email address';
      case 'user-disabled':
        return 'This account has been disabled';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later';
      case 'operation-not-allowed':
        return 'This operation is not allowed';
      case 'requires-recent-login':
        return 'This operation requires recent authentication. Please sign in again';
      case 'invalid-credential':
        return 'Invalid credentials provided';
      case 'credential-already-in-use':
        return 'This credential is already associated with a different account';
      case 'invalid-verification-code':
        return 'Invalid verification code';
      case 'invalid-verification-id':
        return 'Invalid verification ID';
      case 'missing-verification-code':
        return 'Verification code is required';
      case 'missing-verification-id':
        return 'Verification ID is required';
      case 'quota-exceeded':
        return 'Quota exceeded. Please try again later';
      case 'app-deleted':
        return 'This app has been deleted';
      case 'keychain-error':
        return 'Keychain error occurred';
      case 'internal-error':
        return 'Internal error occurred. Please try again';
      default:
        return e.message ?? 'An authentication error occurred';
    }
  }
}
