import 'package:scope_core/layers/domain/repository/auth/oauth_sign_in_result.dart';
import 'package:scope_core/utils/result.dart';

abstract class AuthRepository {
  Future<Result<void>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Result<void>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String userName,
  });

  // Returns null if the user cancels the Google flow.
  Future<Result<OAuthSignInResult?>> signInWithGoogle();

  Future<Result<void>> signInAnonymously();

  Future<Result<void>> firebaseSignOut();

  Result<String?> getCurrentUserId();

  String getCurrentUserIdOrThrow();

  Future<Result<bool>> isSignedIn();

  Future<Result<void>> sendPasswordResetEmail({required String email});

  Future<Result<void>> updatePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<Result<void>> updateProfile({
    String? userName,
    String? profilePictureUrl,
  });

  Future<Result<void>> deleteAccount();

  // Required before sensitive ops like changing email or deleting the account.
  Future<Result<void>> reauthenticate({required String password});

  // Converts an anonymous user to a permanent account.
  Future<Result<void>> linkAnonymousAccount({
    required String email,
    required String password,
  });

  // Returns null if the user cancels the Google flow.
  Future<Result<OAuthSignInResult?>> linkAnonymousAccountWithGoogle();

  // iOS only. Returns null if the user cancels the Apple flow.
  Future<Result<OAuthSignInResult?>> signInWithApple();

  // iOS only. Returns null if the user cancels the Apple flow.
  Future<Result<OAuthSignInResult?>> linkAnonymousAccountWithApple();

  // Must run before deleting the account to comply with App Store
  // Guideline 5.1.1. No-op when the user has no Apple provider.
  Future<Result<void>> revokeAppleTokenIfNeeded();

  // Returns Failure if the Apple credential was revoked. Silently succeeds
  // on benign errors like simulator or no iCloud.
  Future<Result<void>> checkAppleCredentialState(String userIdentifier);

  bool hasPasswordProvider();

  bool hasGoogleProvider();

  bool hasAppleProvider();

  // Runs Google reauth only when Google is the user's only provider.
  // Needed before sensitive ops like account deletion.
  Future<Result<void>> reauthenticateWithGoogleIfNeeded();

  // Reauth only, no token revoke, unlike revokeAppleTokenIfNeeded.
  Future<Result<void>> reauthenticateWithAppleIfNeeded();

  Future<Result<void>> refreshAuthToken();

  // True if the user is anonymous or not signed in.
  bool isCurrentUserAnonymous();

  // Emits the current user's guid, or null when signed out.
  Stream<String?> get authStateChanges;
}
