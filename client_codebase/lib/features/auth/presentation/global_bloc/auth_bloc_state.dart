part of 'auth_bloc.dart';

enum EncryptionKeyStatus {
  unknown,
  checking,
  ready,
  needsRecovery,
  error,
}

enum PasswordResetStatus { idle, sending, sent, failed }

@freezed
sealed class AuthBlocState with _$AuthBlocState {
  const factory AuthBlocState({
    AppUser? currentUser,
    @Default(EncryptionKeyStatus.unknown)
    EncryptionKeyStatus encryptionKeyStatus,
    @Default(false) bool isAuthenticating,

    // true between Firebase auth success and PostAuthSetupService finishing.
    // router guards use this to hold redirects until setup is done.
    @Default(false) bool isAuthSetupInProgress,

    // true while any reInitializeApp flow is wiping local state.
    // router guards redirect to LoadingRoute so the interim null currentUser
    // doesn't bounce through AuthRoute before the new router takes over.
    @Default(false) bool isAppTeardownInProgress,

    @Default(false) bool hasPasswordProvider,
    @Default(false) bool hasGoogleProvider,
    @Default(false) bool hasAppleProvider,
    @Default(false) bool isRegeneratingRecoveryCode,

    // set after regeneration, cleared after the display page reads it
    String? newRecoveryCode,

    @Default(PasswordResetStatus.idle) PasswordResetStatus passwordResetStatus,
    String? passwordResetSentToEmail,
    @Default(ReauthenticationStatus.idle)
    ReauthenticationStatus reauthenticationStatus,
  }) = _AuthBlocState;
}

enum ReauthenticationStatus { idle, loading, failed }
