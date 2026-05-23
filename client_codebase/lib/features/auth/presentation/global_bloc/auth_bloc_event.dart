part of 'auth_bloc.dart';

@freezed
sealed class AuthBlocEvent with _$AuthBlocEvent {
  const factory AuthBlocEvent.watchAuthState() = _WatchAuthStateEvent;
  const factory AuthBlocEvent.signInAnonymously() = _SignInAnonymouslyEvent;
  const factory AuthBlocEvent.logiWithEmail(LoginDto dto) =
      _LoginWithEmailEvent;
  const factory AuthBlocEvent.signInWithGoogle() = _SignInWithGoogleEvent;
  const factory AuthBlocEvent.signInWithApple() = _SignInWithAppleEvent;
  const factory AuthBlocEvent.registerWithEmail(UserRegistrationDto dto) =
      _RegisterWithEmailEvent;
  const factory AuthBlocEvent.linkAnonymousAccount(LinkMethod method) =
      _LinkAnonymousAccountEvent;
  const factory AuthBlocEvent.signOut() = _SignOutEvent;
  const factory AuthBlocEvent.checkEncryptionKeyStatus() =
      _CheckEncryptionKeyStatusEvent;
  const factory AuthBlocEvent.encryptionKeyRecovered() =
      _EncryptionKeyRecoveredEvent;
  const factory AuthBlocEvent.sendPasswordResetEmail(PasswordResetDto dto) =
      _SendPasswordResetEmailEvent;
  const factory AuthBlocEvent.changePassword(ChangePasswordDto dto) =
      _ChangePasswordEvent;
  const factory AuthBlocEvent.regenerateRecoveryCode() =
      _RegenerateRecoveryCodeEvent;
  const factory AuthBlocEvent.clearNewRecoveryCode() =
      _ClearNewRecoveryCodeEvent;
  const factory AuthBlocEvent.clearPasswordResetStatus() =
      _ClearPasswordResetStatusEvent;
  const factory AuthBlocEvent.deleteAccount() = _DeleteAccountEvent;
  const factory AuthBlocEvent.deleteAnonymousAccount() =
      _DeleteAnonymousAccountEvent;
  const factory AuthBlocEvent.reauthenticateAndDeleteAccount(
    String password,
  ) = _ReauthenticateAndDeleteAccountEvent;
  const factory AuthBlocEvent.clearReauthenticationStatus() =
      _ClearReauthenticationStatusEvent;
  const factory AuthBlocEvent.resetAccount() = _ResetAccountEvent;
  const factory AuthBlocEvent.reauthenticateAndResetAccount(
    String password,
  ) = _ReauthenticateAndResetAccountEvent;

  // fired on sync 409 RESET_REQUIRED. serverResetAtUtc comes from the sync
  // body and is adopted locally so the next sync barrier passes. null when
  // it came from the events endpoint, which doesn't carry the field.
  const factory AuthBlocEvent.remoteResetDetected({
    DateTime? serverResetAtUtc,
  }) = _RemoteResetDetectedEvent;

  // fired on sync 409 ACCOUNT_DELETED. full sign-out, identity is dropped.
  const factory AuthBlocEvent.accountDeletedRemotely() =
      _AccountDeletedRemotelyEvent;
}
