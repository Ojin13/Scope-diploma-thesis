import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/start.dart';
import 'package:scope/app/sync/sync_service.dart';
import 'package:scope/features/auth/presentation/utils/email_auth_error_message.dart';
import 'package:scope_core/layers/domain/services/auth_facade.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/pending_post_reset_sync_holder.dart';
import 'package:scope_core/services/session_cleanup_service.dart';

part 'auth_bloc.freezed.dart';
part 'auth_bloc_event.dart';
part 'auth_bloc_state.dart';

@singleton
class AuthBloc extends Bloc<AuthBlocEvent, AuthBlocState> {
  AuthBloc({
    required AuthFacade authFacade,
    required SnackBarService snackBarService,
    required SessionCleanupService sessionCleanupService,
  }) : _authFacade = authFacade,
       _snackBarService = snackBarService,
       _sessionCleanupService = sessionCleanupService,
       super(const AuthBlocState()) {
    on<AuthBlocEvent>(_onEvent);

    // Start watching auth state changes
    add(const AuthBlocEvent.watchAuthState());
  }

  final AuthFacade _authFacade;
  final SnackBarService _snackBarService;
  final SessionCleanupService _sessionCleanupService;

  // true while a debounced stale-state cleanup is waiting to fire
  bool _pendingStaleStateCleanup = false;

  Future<void> _onEvent(
    AuthBlocEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    await event.map(
      watchAuthState: (e) => _onWatchAuthState(e, emit),
      signInAnonymously: (e) => _onSignInAnonymously(e, emit),
      registerWithEmail: (e) => _onRegisterWithEmail(e, emit),
      linkAnonymousAccount: (e) => _onLinkAnonymousAccount(e, emit),
      signOut: (e) => _onSignOut(e, emit),
      logiWithEmail: (e) => _onLoginWithEmail(e, emit),
      signInWithGoogle: (e) => _onSignInWithGoogle(e, emit),
      signInWithApple: (e) => _onSignInWithApple(e, emit),
      checkEncryptionKeyStatus: (e) => _onCheckEncryptionKeyStatus(e, emit),
      encryptionKeyRecovered: (e) => _onEncryptionKeyRecovered(e, emit),
      sendPasswordResetEmail: (e) => _onSendPasswordResetEmail(e, emit),
      changePassword: (e) => _onChangePassword(e, emit),
      regenerateRecoveryCode: (e) => _onRegenerateRecoveryCode(e, emit),
      clearNewRecoveryCode: (e) => _onClearNewRecoveryCode(e, emit),
      clearPasswordResetStatus: (e) => _onClearPasswordResetStatus(e, emit),
      deleteAccount: (e) => _onDeleteAccount(e, emit),
      deleteAnonymousAccount: (e) => _onDeleteAnonymousAccount(e, emit),
      reauthenticateAndDeleteAccount: (e) =>
          _onReauthenticateAndDeleteAccount(e, emit),
      clearReauthenticationStatus: (e) =>
          _onClearReauthenticationStatus(e, emit),
      resetAccount: (e) => _onResetAccount(e, emit),
      reauthenticateAndResetAccount: (e) =>
          _onReauthenticateAndResetAccount(e, emit),
      remoteResetDetected: (e) => _onRemoteResetDetected(e, emit),
      accountDeletedRemotely: (e) => _onAccountDeletedRemotely(e, emit),
    );
  }

  Future<void> _onLoginWithEmail(
    _LoginWithEmailEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    // hold router redirects until local user and key are ready
    emit(
      state.copyWith(
        isAuthenticating: true,
        isAuthSetupInProgress: true,
      ),
    );

    final result = await _authFacade.loginWithEmailUsecase(event.dto);

    switch (result) {
      case Failure(:final errorCode):
        emit(
          state.copyWith(
            isAuthenticating: false,
            isAuthSetupInProgress: false,
          ),
        );
        _snackBarService.showSnackBar(
          message: emailAuthErrorMessage(errorCode, isRegistration: false),
          type: SnackBarType.error,
        );
      case Success():
        // reset sync time so the next sync pulls everything, and resolve key
        // status before releasing the nav gate so the router sees it
        await getIt<SyncService>().resetLastSyncTime();
        final keyStatus = await _resolveEncryptionKeyStatus();
        emit(
          state.copyWith(
            isAuthenticating: false,
            isAuthSetupInProgress: false,
            encryptionKeyStatus: keyStatus,
          ),
        );
    }
  }

  Future<void> _onSignInWithGoogle(
    _SignInWithGoogleEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(
      state.copyWith(
        isAuthenticating: true,
        isAuthSetupInProgress: true,
      ),
    );

    final result = await _authFacade.signInWithGoogleUseCase(NoParams());

    switch (result) {
      case Failure():
        emit(
          state.copyWith(
            isAuthenticating: false,
            isAuthSetupInProgress: false,
          ),
        );
        _snackBarService.showSnackBar(
          message: 'Failed to sign in with Google. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const AuthBlocEvent.signInWithGoogle());
          },
        );
      case Success(:final value):
        switch (value) {
          case OAuthSignInCancelled():
            emit(
              state.copyWith(
                isAuthenticating: false,
                isAuthSetupInProgress: false,
              ),
            );
          case OAuthSignInNewUser(:final recoveryCode):
            await getIt<SyncService>().resetLastSyncTime();
            emit(
              state.copyWith(
                isAuthenticating: false,
                isAuthSetupInProgress: false,
                newRecoveryCode: recoveryCode,
                encryptionKeyStatus: EncryptionKeyStatus.ready,
              ),
            );
            _snackBarService.showSnackBar(
              message: 'Signed in successfully',
              type: SnackBarType.success,
            );
          case OAuthSignInExistingUser():
            await getIt<SyncService>().resetLastSyncTime();
            // resolve key status before the router evaluates redirects,
            // otherwise new-device logins go to AvatarClassSelection instead
            // of KeyRecoveryRoute
            final keyStatus = await _resolveEncryptionKeyStatus();
            emit(
              state.copyWith(
                isAuthenticating: false,
                isAuthSetupInProgress: false,
                encryptionKeyStatus: keyStatus,
              ),
            );
            _snackBarService.showSnackBar(
              message: 'Signed in successfully',
              type: SnackBarType.success,
            );
        }
    }
  }

  Future<void> _onSignInWithApple(
    _SignInWithAppleEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(
      state.copyWith(
        isAuthenticating: true,
        isAuthSetupInProgress: true,
      ),
    );

    final result = await _authFacade.signInWithAppleUseCase(NoParams());

    switch (result) {
      case Failure():
        emit(
          state.copyWith(
            isAuthenticating: false,
            isAuthSetupInProgress: false,
          ),
        );
        _snackBarService.showSnackBar(
          message: 'Failed to sign in with Apple. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const AuthBlocEvent.signInWithApple());
          },
        );
      case Success(:final value):
        switch (value) {
          case OAuthSignInCancelled():
            emit(
              state.copyWith(
                isAuthenticating: false,
                isAuthSetupInProgress: false,
              ),
            );
          case OAuthSignInNewUser(:final recoveryCode):
            await getIt<SyncService>().resetLastSyncTime();
            emit(
              state.copyWith(
                isAuthenticating: false,
                isAuthSetupInProgress: false,
                newRecoveryCode: recoveryCode,
                encryptionKeyStatus: EncryptionKeyStatus.ready,
              ),
            );
            _snackBarService.showSnackBar(
              message: 'Signed in successfully',
              type: SnackBarType.success,
            );
          case OAuthSignInExistingUser():
            await getIt<SyncService>().resetLastSyncTime();
            // resolve key status before the router evaluates redirects,
            // otherwise new-device logins go to AvatarClassSelection instead
            // of KeyRecoveryRoute
            final keyStatus = await _resolveEncryptionKeyStatus();
            emit(
              state.copyWith(
                isAuthenticating: false,
                isAuthSetupInProgress: false,
                encryptionKeyStatus: keyStatus,
              ),
            );
            _snackBarService.showSnackBar(
              message: 'Signed in successfully',
              type: SnackBarType.success,
            );
        }
    }
  }

  Future<EncryptionKeyStatus> _resolveEncryptionKeyStatus() async {
    final result = await _authFacade.checkEncryptionKeyExistsUseCase(
      NoParams(),
    );
    final exists = result.getValue() ?? false;
    if (exists) {
      LoggerService.logDebug('Encryption key exists locally');
      return EncryptionKeyStatus.ready;
    }
    LoggerService.logDebug('No local encryption key, needs recovery');
    return EncryptionKeyStatus.needsRecovery;
  }

  Future<void> _onCheckEncryptionKeyStatus(
    _CheckEncryptionKeyStatusEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(state.copyWith(encryptionKeyStatus: EncryptionKeyStatus.checking));

    final localKeyResult = await _authFacade.checkEncryptionKeyExistsUseCase(
      NoParams(),
    );

    final localKeyExists = localKeyResult.getValue() ?? false;

    if (localKeyExists) {
      LoggerService.logDebug('Encryption key exists locally');
      emit(state.copyWith(encryptionKeyStatus: EncryptionKeyStatus.ready));
      return;
    }

    LoggerService.logDebug('No local encryption key, needs recovery');
    emit(
      state.copyWith(encryptionKeyStatus: EncryptionKeyStatus.needsRecovery),
    );
  }

  Future<void> _onEncryptionKeyRecovered(
    _EncryptionKeyRecoveredEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    LoggerService.logDebug('Encryption key recovered successfully');
    emit(state.copyWith(encryptionKeyStatus: EncryptionKeyStatus.ready));
  }

  Future<void> _onWatchAuthState(
    _WatchAuthStateEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    final result = await _authFacade.getCurrentUserDataUseCase(NoParams());

    switch (result) {
      case Failure(:final message):
        {
          _snackBarService.showSnackBar(
            message: message,
            type: SnackBarType.error,
          );
        }
      case Success(:final value):
        {
          await emit.forEach(
            value,
            onData: (user) {
              if (user == null) {
                // skip cleanup during setup, the transient null happens
                // before the local user row is written and would wipe it.
                // otherwise debounce, Firebase sometimes emits null briefly
                // before restoring a persisted session on iOS/web/Android.
                if (!state.isAuthSetupInProgress &&
                    !_pendingStaleStateCleanup) {
                  _pendingStaleStateCleanup = true;
                  unawaited(_runStaleStateCleanupAfterDelay());
                }
                return state.copyWith(
                  currentUser: null,
                  encryptionKeyStatus: state.isAuthSetupInProgress
                      ? state.encryptionKeyStatus
                      : EncryptionKeyStatus.unknown,
                  hasPasswordProvider: false,
                  hasGoogleProvider: false,
                  hasAppleProvider: false,
                );
              } else {
                // cancel any pending cleanup from a prior null emission
                _pendingStaleStateCleanup = false;
                final isRegistered = !user.isAnonymous;
                final hasPassword =
                    isRegistered && _authFacade.hasPasswordProvider();
                final hasGoogle =
                    isRegistered && _authFacade.hasGoogleProvider();
                final hasApple = isRegistered && _authFacade.hasAppleProvider();

                if (isRegistered &&
                    state.encryptionKeyStatus == EncryptionKeyStatus.unknown) {
                  add(const AuthBlocEvent.checkEncryptionKeyStatus());
                } else if (user.isAnonymous) {
                  // anon users always have a key from registration
                  return state.copyWith(
                    currentUser: user,
                    encryptionKeyStatus: EncryptionKeyStatus.ready,
                    hasPasswordProvider: false,
                    hasGoogleProvider: false,
                    hasAppleProvider: false,
                  );
                }
                return state.copyWith(
                  currentUser: user,
                  hasPasswordProvider: hasPassword,
                  hasGoogleProvider: hasGoogle,
                  hasAppleProvider: hasApple,
                );
              }
            },
          );
        }
    }
  }

  // debounces stale-state cleanup so the SDK init null emit doesn't wipe
  // data before the persisted session is restored
  Future<void> _runStaleStateCleanupAfterDelay() async {
    // TODO(dev): Implement proper state machine for the auth state
    // Hardcoded delay is not optimal - old devices / slow networks may take
    // longer for the initial sync to land the local user row. System should
    // be refactored to watch SyncService status (idle/syncing/error) so the
    // cleanup fires only once sync has had a real chance to recover.
    await Future<void>.delayed(const Duration(seconds: 6));

    // bloc was replaced by reInitializeApp, let the new one schedule its own
    if (isClosed) return;

    // Firebase emitted a user during the wait, cancel cleanup
    if (!_pendingStaleStateCleanup) return;

    // login/register started mid-wait, let that flow handle transitions
    if (state.isAuthSetupInProgress) {
      _pendingStaleStateCleanup = false;
      return;
    }

    _pendingStaleStateCleanup = false;

    // state is inconsistent: either Firebase is null, or it has a user with
    // no local row (reinstall / user switch / crash mid-setup), or UID
    // mismatch. Wipe local state. If Firebase still has a user, go through
    // SignOutUseCase so Firebase signs out too, otherwise the router gets
    // stuck waiting on currentUser forever.
    if (CurrentUserService.getCurrentUserStatic() != null) {
      await _authFacade.signOutUseCase(NoParams());
    } else {
      await _sessionCleanupService.clearUserState();
    }
  }

  Future<void> _onSignInAnonymously(
    _SignInAnonymouslyEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(state.copyWith(isAuthenticating: true));

    final result = await _authFacade.anonRegisterUsecase(NoParams());

    emit(state.copyWith(isAuthenticating: false));

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: result.getFailureMessage() ?? 'An error occurred',
          type: SnackBarType.error,
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Signed in anonymously',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onRegisterWithEmail(
    _RegisterWithEmailEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(
      state.copyWith(
        isAuthenticating: true,
        isAuthSetupInProgress: true,
      ),
    );

    final result = await _authFacade.registerWithEmailUsecase(event.dto);

    switch (result) {
      case Failure(:final errorCode):
        emit(
          state.copyWith(
            isAuthenticating: false,
            isAuthSetupInProgress: false,
          ),
        );
        _snackBarService.showSnackBar(
          message: emailAuthErrorMessage(errorCode, isRegistration: true),
          type: SnackBarType.error,
          tryAgainCallback: isUserInputAuthError(errorCode)
              ? null
              : () {
                  add(AuthBlocEvent.registerWithEmail(event.dto));
                },
        );
      case Success(:final value):
        await getIt<SyncService>().resetLastSyncTime();
        emit(
          state.copyWith(
            isAuthenticating: false,
            isAuthSetupInProgress: false,
            newRecoveryCode: value,
            encryptionKeyStatus: EncryptionKeyStatus.ready,
          ),
        );
    }
  }

  Future<void> _onLinkAnonymousAccount(
    _LinkAnonymousAccountEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    final result = await _authFacade.linkAnonAccountUsecase(event.method);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to link account. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(AuthBlocEvent.linkAnonymousAccount(event.method));
          },
        );
      case Success(value: null):
        break; // user cancelled
      case Success(:final value):
        emit(state.copyWith(newRecoveryCode: value!.recoveryCode));
        _snackBarService.showSnackBar(
          message: 'Account linked successfully',
          type: SnackBarType.success,
        );
        // push local data to backend now that we have a real account
        unawaited(getIt<SyncService>().performSync());
    }
  }

  Future<void> _onSignOut(
    _SignOutEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    if (state.isAppTeardownInProgress) {
      return;
    }
    emit(state.copyWith(isAppTeardownInProgress: true));

    final result = await _authFacade.signOutUseCase(NoParams());

    switch (result) {
      case Failure():
        {
          emit(state.copyWith(isAppTeardownInProgress: false));
          _snackBarService.showSnackBar(
            message: result.getFailureMessage() ?? 'An error occurred',
            type: SnackBarType.error,
          );
        }
      case Success():
        unawaited(
          AppStart.reInitializeApp(
            successMessage: 'Signed out successfully',
          ),
        );
    }
  }

  Future<void> _onSendPasswordResetEmail(
    _SendPasswordResetEmailEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(
      state.copyWith(
        passwordResetStatus: PasswordResetStatus.sending,
        passwordResetSentToEmail: null,
      ),
    );

    final result = await _authFacade.sendPasswordResetEmailUseCase(event.dto);

    switch (result) {
      case Failure():
        emit(
          state.copyWith(
            passwordResetStatus: PasswordResetStatus.failed,
          ),
        );
        _snackBarService.showSnackBar(
          message: 'Failed to send password reset email. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(AuthBlocEvent.sendPasswordResetEmail(event.dto));
          },
        );
      case Success():
        emit(
          state.copyWith(
            passwordResetStatus: PasswordResetStatus.sent,
            passwordResetSentToEmail: event.dto.email,
          ),
        );
    }
  }

  Future<void> _onChangePassword(
    _ChangePasswordEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    final result = await _authFacade.changePasswordUseCase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message:
              'Failed to change password. Please check your current '
              'password and try again.',
          type: SnackBarType.error,
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Password changed successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onRegenerateRecoveryCode(
    _RegenerateRecoveryCodeEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(state.copyWith(isRegeneratingRecoveryCode: true));

    final result = await _authFacade.regenerateRecoveryCodeUseCase(NoParams());

    switch (result) {
      case Failure():
        emit(state.copyWith(isRegeneratingRecoveryCode: false));
        _snackBarService.showSnackBar(
          message: 'Failed to generate new recovery code. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const AuthBlocEvent.regenerateRecoveryCode());
          },
        );
      case Success(:final value):
        emit(
          state.copyWith(
            isRegeneratingRecoveryCode: false,
            newRecoveryCode: value,
          ),
        );
    }
  }

  Future<void> _onClearNewRecoveryCode(
    _ClearNewRecoveryCodeEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(state.copyWith(newRecoveryCode: null));
  }

  Future<void> _onClearPasswordResetStatus(
    _ClearPasswordResetStatusEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(
      state.copyWith(
        passwordResetStatus: PasswordResetStatus.idle,
        passwordResetSentToEmail: null,
      ),
    );
  }

  Future<void> _onDeleteAccount(
    _DeleteAccountEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    if (state.isAppTeardownInProgress) {
      return;
    }
    // flip before the call so router guards hold on LoadingRoute during
    // the sign-out, otherwise the interim null currentUser hits AuthRoute
    emit(state.copyWith(isAppTeardownInProgress: true));

    final result = await _authFacade.deleteAccountUseCase(NoParams());

    switch (result) {
      case Failure():
        emit(state.copyWith(isAppTeardownInProgress: false));
        _snackBarService.showSnackBar(
          message: 'Failed to delete account. Please try again.',
          type: SnackBarType.error,
        );
      case Success():
        unawaited(
          AppStart.reInitializeApp(
            successMessage: 'Account deleted successfully.',
          ),
        );
    }
  }

  Future<void> _onDeleteAnonymousAccount(
    _DeleteAnonymousAccountEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    if (state.isAppTeardownInProgress) {
      return;
    }
    emit(state.copyWith(isAppTeardownInProgress: true));

    final result = await _authFacade.deleteAnonymousAccountUseCase(NoParams());

    switch (result) {
      case Failure():
        emit(state.copyWith(isAppTeardownInProgress: false));
        _snackBarService.showSnackBar(
          message: 'Failed to delete account. Please try again.',
          type: SnackBarType.error,
        );
      case Success():
        unawaited(
          AppStart.reInitializeApp(
            successMessage: 'Account deleted successfully.',
          ),
        );
    }
  }

  Future<void> _onReauthenticateAndDeleteAccount(
    _ReauthenticateAndDeleteAccountEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(
      state.copyWith(reauthenticationStatus: ReauthenticationStatus.loading),
    );

    final reauthResult = await _authFacade.reauthenticate(
      password: event.password,
    );

    switch (reauthResult) {
      case Failure():
        emit(
          state.copyWith(reauthenticationStatus: ReauthenticationStatus.failed),
        );
      case Success():
        emit(
          state.copyWith(reauthenticationStatus: ReauthenticationStatus.idle),
        );
        add(const AuthBlocEvent.deleteAccount());
    }
  }

  Future<void> _onClearReauthenticationStatus(
    _ClearReauthenticationStatusEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(state.copyWith(reauthenticationStatus: ReauthenticationStatus.idle));
  }

  Future<void> _onResetAccount(
    _ResetAccountEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    if (state.isAppTeardownInProgress) {
      return;
    }
    emit(state.copyWith(isAppTeardownInProgress: true));

    final result = await _authFacade.resetAccountUseCase(NoParams());

    switch (result) {
      case Failure():
        emit(state.copyWith(isAppTeardownInProgress: false));
        _snackBarService.showSnackBar(
          message: 'Failed to reset account. Please try again.',
          type: SnackBarType.error,
        );
      case Success():
        unawaited(
          AppStart.reInitializeApp(
            successMessage: 'Account reset successfully.',
            skipDatabaseReset: true,
            triggerImmediateSync: true,
          ),
        );
    }
  }

  // server-side reset picked up via sync 409. wipes local data but keeps
  // Firebase session, encryption key, HMAC key, onboarding flag, and DB
  // passphrase, then re-inits the app onto PostRecoverySync
  Future<void> _onRemoteResetDetected(
    _RemoteResetDetectedEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    if (state.isAppTeardownInProgress) {
      return;
    }
    // flip before the wipe so router guards hold on LoadingRoute while
    // currentUser mutates, otherwise the emit bounces through
    // AvatarClassSelection before reInitializeApp rebuilds the router
    emit(state.copyWith(isAppTeardownInProgress: true));

    final result = await _authFacade.applyRemoteResetUseCase(
      ApplyRemoteResetParams(serverResetAtUtc: event.serverResetAtUtc),
    );

    switch (result) {
      case Failure():
        // local state is half-wiped, release the guard so the next 409 retries
        LoggerService.logErrorToCrashlytics(
          message:
              'Failed to apply remote reset: '
              '${result.getFailureMessage()}',
        );
        emit(state.copyWith(isAppTeardownInProgress: false));
      case Success():
        // defer the snackbar, otherwise it shows under the loading page.
        // the holder flag also routes the user to PostRecoverySyncPage.
        getIt<PendingPostResetSyncHolder>().markPending(
          snackbarMessage: 'Your account was reset on another device.',
        );
        unawaited(AppStart.reInitializeApp(skipDatabaseReset: true));
    }
  }

  // remote account deletion picked up via sync or events 409. runs a full
  // sign-out and re-inits onto the login screen
  Future<void> _onAccountDeletedRemotely(
    _AccountDeletedRemotelyEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    if (state.isAppTeardownInProgress) {
      return;
    }
    emit(state.copyWith(isAppTeardownInProgress: true));

    final result = await _authFacade.applyRemoteAccountDeletionUseCase(
      NoParams(),
    );

    switch (result) {
      case Failure():
        LoggerService.logErrorToCrashlytics(
          message:
              'Failed to apply remote account deletion: '
              '${result.getFailureMessage()}',
        );
        emit(state.copyWith(isAppTeardownInProgress: false));
      case Success():
        unawaited(
          AppStart.reInitializeApp(
            successMessage: 'This account was deleted on another device.',
          ),
        );
    }
  }

  Future<void> _onReauthenticateAndResetAccount(
    _ReauthenticateAndResetAccountEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(
      state.copyWith(reauthenticationStatus: ReauthenticationStatus.loading),
    );

    final reauthResult = await _authFacade.reauthenticate(
      password: event.password,
    );

    switch (reauthResult) {
      case Failure():
        emit(
          state.copyWith(reauthenticationStatus: ReauthenticationStatus.failed),
        );
      case Success():
        emit(
          state.copyWith(reauthenticationStatus: ReauthenticationStatus.idle),
        );
        add(const AuthBlocEvent.resetAccount());
    }
  }
}
