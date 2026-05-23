// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent()';
}


}

/// @nodoc
class $AuthBlocEventCopyWith<$Res>  {
$AuthBlocEventCopyWith(AuthBlocEvent _, $Res Function(AuthBlocEvent) __);
}


/// Adds pattern-matching-related methods to [AuthBlocEvent].
extension AuthBlocEventPatterns on AuthBlocEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchAuthStateEvent value)?  watchAuthState,TResult Function( _SignInAnonymouslyEvent value)?  signInAnonymously,TResult Function( _LoginWithEmailEvent value)?  logiWithEmail,TResult Function( _SignInWithGoogleEvent value)?  signInWithGoogle,TResult Function( _SignInWithAppleEvent value)?  signInWithApple,TResult Function( _RegisterWithEmailEvent value)?  registerWithEmail,TResult Function( _LinkAnonymousAccountEvent value)?  linkAnonymousAccount,TResult Function( _SignOutEvent value)?  signOut,TResult Function( _CheckEncryptionKeyStatusEvent value)?  checkEncryptionKeyStatus,TResult Function( _EncryptionKeyRecoveredEvent value)?  encryptionKeyRecovered,TResult Function( _SendPasswordResetEmailEvent value)?  sendPasswordResetEmail,TResult Function( _ChangePasswordEvent value)?  changePassword,TResult Function( _RegenerateRecoveryCodeEvent value)?  regenerateRecoveryCode,TResult Function( _ClearNewRecoveryCodeEvent value)?  clearNewRecoveryCode,TResult Function( _ClearPasswordResetStatusEvent value)?  clearPasswordResetStatus,TResult Function( _DeleteAccountEvent value)?  deleteAccount,TResult Function( _DeleteAnonymousAccountEvent value)?  deleteAnonymousAccount,TResult Function( _ReauthenticateAndDeleteAccountEvent value)?  reauthenticateAndDeleteAccount,TResult Function( _ClearReauthenticationStatusEvent value)?  clearReauthenticationStatus,TResult Function( _ResetAccountEvent value)?  resetAccount,TResult Function( _ReauthenticateAndResetAccountEvent value)?  reauthenticateAndResetAccount,TResult Function( _RemoteResetDetectedEvent value)?  remoteResetDetected,TResult Function( _AccountDeletedRemotelyEvent value)?  accountDeletedRemotely,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchAuthStateEvent() when watchAuthState != null:
return watchAuthState(_that);case _SignInAnonymouslyEvent() when signInAnonymously != null:
return signInAnonymously(_that);case _LoginWithEmailEvent() when logiWithEmail != null:
return logiWithEmail(_that);case _SignInWithGoogleEvent() when signInWithGoogle != null:
return signInWithGoogle(_that);case _SignInWithAppleEvent() when signInWithApple != null:
return signInWithApple(_that);case _RegisterWithEmailEvent() when registerWithEmail != null:
return registerWithEmail(_that);case _LinkAnonymousAccountEvent() when linkAnonymousAccount != null:
return linkAnonymousAccount(_that);case _SignOutEvent() when signOut != null:
return signOut(_that);case _CheckEncryptionKeyStatusEvent() when checkEncryptionKeyStatus != null:
return checkEncryptionKeyStatus(_that);case _EncryptionKeyRecoveredEvent() when encryptionKeyRecovered != null:
return encryptionKeyRecovered(_that);case _SendPasswordResetEmailEvent() when sendPasswordResetEmail != null:
return sendPasswordResetEmail(_that);case _ChangePasswordEvent() when changePassword != null:
return changePassword(_that);case _RegenerateRecoveryCodeEvent() when regenerateRecoveryCode != null:
return regenerateRecoveryCode(_that);case _ClearNewRecoveryCodeEvent() when clearNewRecoveryCode != null:
return clearNewRecoveryCode(_that);case _ClearPasswordResetStatusEvent() when clearPasswordResetStatus != null:
return clearPasswordResetStatus(_that);case _DeleteAccountEvent() when deleteAccount != null:
return deleteAccount(_that);case _DeleteAnonymousAccountEvent() when deleteAnonymousAccount != null:
return deleteAnonymousAccount(_that);case _ReauthenticateAndDeleteAccountEvent() when reauthenticateAndDeleteAccount != null:
return reauthenticateAndDeleteAccount(_that);case _ClearReauthenticationStatusEvent() when clearReauthenticationStatus != null:
return clearReauthenticationStatus(_that);case _ResetAccountEvent() when resetAccount != null:
return resetAccount(_that);case _ReauthenticateAndResetAccountEvent() when reauthenticateAndResetAccount != null:
return reauthenticateAndResetAccount(_that);case _RemoteResetDetectedEvent() when remoteResetDetected != null:
return remoteResetDetected(_that);case _AccountDeletedRemotelyEvent() when accountDeletedRemotely != null:
return accountDeletedRemotely(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchAuthStateEvent value)  watchAuthState,required TResult Function( _SignInAnonymouslyEvent value)  signInAnonymously,required TResult Function( _LoginWithEmailEvent value)  logiWithEmail,required TResult Function( _SignInWithGoogleEvent value)  signInWithGoogle,required TResult Function( _SignInWithAppleEvent value)  signInWithApple,required TResult Function( _RegisterWithEmailEvent value)  registerWithEmail,required TResult Function( _LinkAnonymousAccountEvent value)  linkAnonymousAccount,required TResult Function( _SignOutEvent value)  signOut,required TResult Function( _CheckEncryptionKeyStatusEvent value)  checkEncryptionKeyStatus,required TResult Function( _EncryptionKeyRecoveredEvent value)  encryptionKeyRecovered,required TResult Function( _SendPasswordResetEmailEvent value)  sendPasswordResetEmail,required TResult Function( _ChangePasswordEvent value)  changePassword,required TResult Function( _RegenerateRecoveryCodeEvent value)  regenerateRecoveryCode,required TResult Function( _ClearNewRecoveryCodeEvent value)  clearNewRecoveryCode,required TResult Function( _ClearPasswordResetStatusEvent value)  clearPasswordResetStatus,required TResult Function( _DeleteAccountEvent value)  deleteAccount,required TResult Function( _DeleteAnonymousAccountEvent value)  deleteAnonymousAccount,required TResult Function( _ReauthenticateAndDeleteAccountEvent value)  reauthenticateAndDeleteAccount,required TResult Function( _ClearReauthenticationStatusEvent value)  clearReauthenticationStatus,required TResult Function( _ResetAccountEvent value)  resetAccount,required TResult Function( _ReauthenticateAndResetAccountEvent value)  reauthenticateAndResetAccount,required TResult Function( _RemoteResetDetectedEvent value)  remoteResetDetected,required TResult Function( _AccountDeletedRemotelyEvent value)  accountDeletedRemotely,}){
final _that = this;
switch (_that) {
case _WatchAuthStateEvent():
return watchAuthState(_that);case _SignInAnonymouslyEvent():
return signInAnonymously(_that);case _LoginWithEmailEvent():
return logiWithEmail(_that);case _SignInWithGoogleEvent():
return signInWithGoogle(_that);case _SignInWithAppleEvent():
return signInWithApple(_that);case _RegisterWithEmailEvent():
return registerWithEmail(_that);case _LinkAnonymousAccountEvent():
return linkAnonymousAccount(_that);case _SignOutEvent():
return signOut(_that);case _CheckEncryptionKeyStatusEvent():
return checkEncryptionKeyStatus(_that);case _EncryptionKeyRecoveredEvent():
return encryptionKeyRecovered(_that);case _SendPasswordResetEmailEvent():
return sendPasswordResetEmail(_that);case _ChangePasswordEvent():
return changePassword(_that);case _RegenerateRecoveryCodeEvent():
return regenerateRecoveryCode(_that);case _ClearNewRecoveryCodeEvent():
return clearNewRecoveryCode(_that);case _ClearPasswordResetStatusEvent():
return clearPasswordResetStatus(_that);case _DeleteAccountEvent():
return deleteAccount(_that);case _DeleteAnonymousAccountEvent():
return deleteAnonymousAccount(_that);case _ReauthenticateAndDeleteAccountEvent():
return reauthenticateAndDeleteAccount(_that);case _ClearReauthenticationStatusEvent():
return clearReauthenticationStatus(_that);case _ResetAccountEvent():
return resetAccount(_that);case _ReauthenticateAndResetAccountEvent():
return reauthenticateAndResetAccount(_that);case _RemoteResetDetectedEvent():
return remoteResetDetected(_that);case _AccountDeletedRemotelyEvent():
return accountDeletedRemotely(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchAuthStateEvent value)?  watchAuthState,TResult? Function( _SignInAnonymouslyEvent value)?  signInAnonymously,TResult? Function( _LoginWithEmailEvent value)?  logiWithEmail,TResult? Function( _SignInWithGoogleEvent value)?  signInWithGoogle,TResult? Function( _SignInWithAppleEvent value)?  signInWithApple,TResult? Function( _RegisterWithEmailEvent value)?  registerWithEmail,TResult? Function( _LinkAnonymousAccountEvent value)?  linkAnonymousAccount,TResult? Function( _SignOutEvent value)?  signOut,TResult? Function( _CheckEncryptionKeyStatusEvent value)?  checkEncryptionKeyStatus,TResult? Function( _EncryptionKeyRecoveredEvent value)?  encryptionKeyRecovered,TResult? Function( _SendPasswordResetEmailEvent value)?  sendPasswordResetEmail,TResult? Function( _ChangePasswordEvent value)?  changePassword,TResult? Function( _RegenerateRecoveryCodeEvent value)?  regenerateRecoveryCode,TResult? Function( _ClearNewRecoveryCodeEvent value)?  clearNewRecoveryCode,TResult? Function( _ClearPasswordResetStatusEvent value)?  clearPasswordResetStatus,TResult? Function( _DeleteAccountEvent value)?  deleteAccount,TResult? Function( _DeleteAnonymousAccountEvent value)?  deleteAnonymousAccount,TResult? Function( _ReauthenticateAndDeleteAccountEvent value)?  reauthenticateAndDeleteAccount,TResult? Function( _ClearReauthenticationStatusEvent value)?  clearReauthenticationStatus,TResult? Function( _ResetAccountEvent value)?  resetAccount,TResult? Function( _ReauthenticateAndResetAccountEvent value)?  reauthenticateAndResetAccount,TResult? Function( _RemoteResetDetectedEvent value)?  remoteResetDetected,TResult? Function( _AccountDeletedRemotelyEvent value)?  accountDeletedRemotely,}){
final _that = this;
switch (_that) {
case _WatchAuthStateEvent() when watchAuthState != null:
return watchAuthState(_that);case _SignInAnonymouslyEvent() when signInAnonymously != null:
return signInAnonymously(_that);case _LoginWithEmailEvent() when logiWithEmail != null:
return logiWithEmail(_that);case _SignInWithGoogleEvent() when signInWithGoogle != null:
return signInWithGoogle(_that);case _SignInWithAppleEvent() when signInWithApple != null:
return signInWithApple(_that);case _RegisterWithEmailEvent() when registerWithEmail != null:
return registerWithEmail(_that);case _LinkAnonymousAccountEvent() when linkAnonymousAccount != null:
return linkAnonymousAccount(_that);case _SignOutEvent() when signOut != null:
return signOut(_that);case _CheckEncryptionKeyStatusEvent() when checkEncryptionKeyStatus != null:
return checkEncryptionKeyStatus(_that);case _EncryptionKeyRecoveredEvent() when encryptionKeyRecovered != null:
return encryptionKeyRecovered(_that);case _SendPasswordResetEmailEvent() when sendPasswordResetEmail != null:
return sendPasswordResetEmail(_that);case _ChangePasswordEvent() when changePassword != null:
return changePassword(_that);case _RegenerateRecoveryCodeEvent() when regenerateRecoveryCode != null:
return regenerateRecoveryCode(_that);case _ClearNewRecoveryCodeEvent() when clearNewRecoveryCode != null:
return clearNewRecoveryCode(_that);case _ClearPasswordResetStatusEvent() when clearPasswordResetStatus != null:
return clearPasswordResetStatus(_that);case _DeleteAccountEvent() when deleteAccount != null:
return deleteAccount(_that);case _DeleteAnonymousAccountEvent() when deleteAnonymousAccount != null:
return deleteAnonymousAccount(_that);case _ReauthenticateAndDeleteAccountEvent() when reauthenticateAndDeleteAccount != null:
return reauthenticateAndDeleteAccount(_that);case _ClearReauthenticationStatusEvent() when clearReauthenticationStatus != null:
return clearReauthenticationStatus(_that);case _ResetAccountEvent() when resetAccount != null:
return resetAccount(_that);case _ReauthenticateAndResetAccountEvent() when reauthenticateAndResetAccount != null:
return reauthenticateAndResetAccount(_that);case _RemoteResetDetectedEvent() when remoteResetDetected != null:
return remoteResetDetected(_that);case _AccountDeletedRemotelyEvent() when accountDeletedRemotely != null:
return accountDeletedRemotely(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchAuthState,TResult Function()?  signInAnonymously,TResult Function( LoginDto dto)?  logiWithEmail,TResult Function()?  signInWithGoogle,TResult Function()?  signInWithApple,TResult Function( UserRegistrationDto dto)?  registerWithEmail,TResult Function( LinkMethod method)?  linkAnonymousAccount,TResult Function()?  signOut,TResult Function()?  checkEncryptionKeyStatus,TResult Function()?  encryptionKeyRecovered,TResult Function( PasswordResetDto dto)?  sendPasswordResetEmail,TResult Function( ChangePasswordDto dto)?  changePassword,TResult Function()?  regenerateRecoveryCode,TResult Function()?  clearNewRecoveryCode,TResult Function()?  clearPasswordResetStatus,TResult Function()?  deleteAccount,TResult Function()?  deleteAnonymousAccount,TResult Function( String password)?  reauthenticateAndDeleteAccount,TResult Function()?  clearReauthenticationStatus,TResult Function()?  resetAccount,TResult Function( String password)?  reauthenticateAndResetAccount,TResult Function( DateTime? serverResetAtUtc)?  remoteResetDetected,TResult Function()?  accountDeletedRemotely,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchAuthStateEvent() when watchAuthState != null:
return watchAuthState();case _SignInAnonymouslyEvent() when signInAnonymously != null:
return signInAnonymously();case _LoginWithEmailEvent() when logiWithEmail != null:
return logiWithEmail(_that.dto);case _SignInWithGoogleEvent() when signInWithGoogle != null:
return signInWithGoogle();case _SignInWithAppleEvent() when signInWithApple != null:
return signInWithApple();case _RegisterWithEmailEvent() when registerWithEmail != null:
return registerWithEmail(_that.dto);case _LinkAnonymousAccountEvent() when linkAnonymousAccount != null:
return linkAnonymousAccount(_that.method);case _SignOutEvent() when signOut != null:
return signOut();case _CheckEncryptionKeyStatusEvent() when checkEncryptionKeyStatus != null:
return checkEncryptionKeyStatus();case _EncryptionKeyRecoveredEvent() when encryptionKeyRecovered != null:
return encryptionKeyRecovered();case _SendPasswordResetEmailEvent() when sendPasswordResetEmail != null:
return sendPasswordResetEmail(_that.dto);case _ChangePasswordEvent() when changePassword != null:
return changePassword(_that.dto);case _RegenerateRecoveryCodeEvent() when regenerateRecoveryCode != null:
return regenerateRecoveryCode();case _ClearNewRecoveryCodeEvent() when clearNewRecoveryCode != null:
return clearNewRecoveryCode();case _ClearPasswordResetStatusEvent() when clearPasswordResetStatus != null:
return clearPasswordResetStatus();case _DeleteAccountEvent() when deleteAccount != null:
return deleteAccount();case _DeleteAnonymousAccountEvent() when deleteAnonymousAccount != null:
return deleteAnonymousAccount();case _ReauthenticateAndDeleteAccountEvent() when reauthenticateAndDeleteAccount != null:
return reauthenticateAndDeleteAccount(_that.password);case _ClearReauthenticationStatusEvent() when clearReauthenticationStatus != null:
return clearReauthenticationStatus();case _ResetAccountEvent() when resetAccount != null:
return resetAccount();case _ReauthenticateAndResetAccountEvent() when reauthenticateAndResetAccount != null:
return reauthenticateAndResetAccount(_that.password);case _RemoteResetDetectedEvent() when remoteResetDetected != null:
return remoteResetDetected(_that.serverResetAtUtc);case _AccountDeletedRemotelyEvent() when accountDeletedRemotely != null:
return accountDeletedRemotely();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchAuthState,required TResult Function()  signInAnonymously,required TResult Function( LoginDto dto)  logiWithEmail,required TResult Function()  signInWithGoogle,required TResult Function()  signInWithApple,required TResult Function( UserRegistrationDto dto)  registerWithEmail,required TResult Function( LinkMethod method)  linkAnonymousAccount,required TResult Function()  signOut,required TResult Function()  checkEncryptionKeyStatus,required TResult Function()  encryptionKeyRecovered,required TResult Function( PasswordResetDto dto)  sendPasswordResetEmail,required TResult Function( ChangePasswordDto dto)  changePassword,required TResult Function()  regenerateRecoveryCode,required TResult Function()  clearNewRecoveryCode,required TResult Function()  clearPasswordResetStatus,required TResult Function()  deleteAccount,required TResult Function()  deleteAnonymousAccount,required TResult Function( String password)  reauthenticateAndDeleteAccount,required TResult Function()  clearReauthenticationStatus,required TResult Function()  resetAccount,required TResult Function( String password)  reauthenticateAndResetAccount,required TResult Function( DateTime? serverResetAtUtc)  remoteResetDetected,required TResult Function()  accountDeletedRemotely,}) {final _that = this;
switch (_that) {
case _WatchAuthStateEvent():
return watchAuthState();case _SignInAnonymouslyEvent():
return signInAnonymously();case _LoginWithEmailEvent():
return logiWithEmail(_that.dto);case _SignInWithGoogleEvent():
return signInWithGoogle();case _SignInWithAppleEvent():
return signInWithApple();case _RegisterWithEmailEvent():
return registerWithEmail(_that.dto);case _LinkAnonymousAccountEvent():
return linkAnonymousAccount(_that.method);case _SignOutEvent():
return signOut();case _CheckEncryptionKeyStatusEvent():
return checkEncryptionKeyStatus();case _EncryptionKeyRecoveredEvent():
return encryptionKeyRecovered();case _SendPasswordResetEmailEvent():
return sendPasswordResetEmail(_that.dto);case _ChangePasswordEvent():
return changePassword(_that.dto);case _RegenerateRecoveryCodeEvent():
return regenerateRecoveryCode();case _ClearNewRecoveryCodeEvent():
return clearNewRecoveryCode();case _ClearPasswordResetStatusEvent():
return clearPasswordResetStatus();case _DeleteAccountEvent():
return deleteAccount();case _DeleteAnonymousAccountEvent():
return deleteAnonymousAccount();case _ReauthenticateAndDeleteAccountEvent():
return reauthenticateAndDeleteAccount(_that.password);case _ClearReauthenticationStatusEvent():
return clearReauthenticationStatus();case _ResetAccountEvent():
return resetAccount();case _ReauthenticateAndResetAccountEvent():
return reauthenticateAndResetAccount(_that.password);case _RemoteResetDetectedEvent():
return remoteResetDetected(_that.serverResetAtUtc);case _AccountDeletedRemotelyEvent():
return accountDeletedRemotely();}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchAuthState,TResult? Function()?  signInAnonymously,TResult? Function( LoginDto dto)?  logiWithEmail,TResult? Function()?  signInWithGoogle,TResult? Function()?  signInWithApple,TResult? Function( UserRegistrationDto dto)?  registerWithEmail,TResult? Function( LinkMethod method)?  linkAnonymousAccount,TResult? Function()?  signOut,TResult? Function()?  checkEncryptionKeyStatus,TResult? Function()?  encryptionKeyRecovered,TResult? Function( PasswordResetDto dto)?  sendPasswordResetEmail,TResult? Function( ChangePasswordDto dto)?  changePassword,TResult? Function()?  regenerateRecoveryCode,TResult? Function()?  clearNewRecoveryCode,TResult? Function()?  clearPasswordResetStatus,TResult? Function()?  deleteAccount,TResult? Function()?  deleteAnonymousAccount,TResult? Function( String password)?  reauthenticateAndDeleteAccount,TResult? Function()?  clearReauthenticationStatus,TResult? Function()?  resetAccount,TResult? Function( String password)?  reauthenticateAndResetAccount,TResult? Function( DateTime? serverResetAtUtc)?  remoteResetDetected,TResult? Function()?  accountDeletedRemotely,}) {final _that = this;
switch (_that) {
case _WatchAuthStateEvent() when watchAuthState != null:
return watchAuthState();case _SignInAnonymouslyEvent() when signInAnonymously != null:
return signInAnonymously();case _LoginWithEmailEvent() when logiWithEmail != null:
return logiWithEmail(_that.dto);case _SignInWithGoogleEvent() when signInWithGoogle != null:
return signInWithGoogle();case _SignInWithAppleEvent() when signInWithApple != null:
return signInWithApple();case _RegisterWithEmailEvent() when registerWithEmail != null:
return registerWithEmail(_that.dto);case _LinkAnonymousAccountEvent() when linkAnonymousAccount != null:
return linkAnonymousAccount(_that.method);case _SignOutEvent() when signOut != null:
return signOut();case _CheckEncryptionKeyStatusEvent() when checkEncryptionKeyStatus != null:
return checkEncryptionKeyStatus();case _EncryptionKeyRecoveredEvent() when encryptionKeyRecovered != null:
return encryptionKeyRecovered();case _SendPasswordResetEmailEvent() when sendPasswordResetEmail != null:
return sendPasswordResetEmail(_that.dto);case _ChangePasswordEvent() when changePassword != null:
return changePassword(_that.dto);case _RegenerateRecoveryCodeEvent() when regenerateRecoveryCode != null:
return regenerateRecoveryCode();case _ClearNewRecoveryCodeEvent() when clearNewRecoveryCode != null:
return clearNewRecoveryCode();case _ClearPasswordResetStatusEvent() when clearPasswordResetStatus != null:
return clearPasswordResetStatus();case _DeleteAccountEvent() when deleteAccount != null:
return deleteAccount();case _DeleteAnonymousAccountEvent() when deleteAnonymousAccount != null:
return deleteAnonymousAccount();case _ReauthenticateAndDeleteAccountEvent() when reauthenticateAndDeleteAccount != null:
return reauthenticateAndDeleteAccount(_that.password);case _ClearReauthenticationStatusEvent() when clearReauthenticationStatus != null:
return clearReauthenticationStatus();case _ResetAccountEvent() when resetAccount != null:
return resetAccount();case _ReauthenticateAndResetAccountEvent() when reauthenticateAndResetAccount != null:
return reauthenticateAndResetAccount(_that.password);case _RemoteResetDetectedEvent() when remoteResetDetected != null:
return remoteResetDetected(_that.serverResetAtUtc);case _AccountDeletedRemotelyEvent() when accountDeletedRemotely != null:
return accountDeletedRemotely();case _:
  return null;

}
}

}

/// @nodoc


class _WatchAuthStateEvent implements AuthBlocEvent {
  const _WatchAuthStateEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchAuthStateEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.watchAuthState()';
}


}




/// @nodoc


class _SignInAnonymouslyEvent implements AuthBlocEvent {
  const _SignInAnonymouslyEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInAnonymouslyEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.signInAnonymously()';
}


}




/// @nodoc


class _LoginWithEmailEvent implements AuthBlocEvent {
  const _LoginWithEmailEvent(this.dto);
  

 final  LoginDto dto;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginWithEmailEventCopyWith<_LoginWithEmailEvent> get copyWith => __$LoginWithEmailEventCopyWithImpl<_LoginWithEmailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginWithEmailEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'AuthBlocEvent.logiWithEmail(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$LoginWithEmailEventCopyWith<$Res> implements $AuthBlocEventCopyWith<$Res> {
  factory _$LoginWithEmailEventCopyWith(_LoginWithEmailEvent value, $Res Function(_LoginWithEmailEvent) _then) = __$LoginWithEmailEventCopyWithImpl;
@useResult
$Res call({
 LoginDto dto
});




}
/// @nodoc
class __$LoginWithEmailEventCopyWithImpl<$Res>
    implements _$LoginWithEmailEventCopyWith<$Res> {
  __$LoginWithEmailEventCopyWithImpl(this._self, this._then);

  final _LoginWithEmailEvent _self;
  final $Res Function(_LoginWithEmailEvent) _then;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_LoginWithEmailEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as LoginDto,
  ));
}


}

/// @nodoc


class _SignInWithGoogleEvent implements AuthBlocEvent {
  const _SignInWithGoogleEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInWithGoogleEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.signInWithGoogle()';
}


}




/// @nodoc


class _SignInWithAppleEvent implements AuthBlocEvent {
  const _SignInWithAppleEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInWithAppleEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.signInWithApple()';
}


}




/// @nodoc


class _RegisterWithEmailEvent implements AuthBlocEvent {
  const _RegisterWithEmailEvent(this.dto);
  

 final  UserRegistrationDto dto;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterWithEmailEventCopyWith<_RegisterWithEmailEvent> get copyWith => __$RegisterWithEmailEventCopyWithImpl<_RegisterWithEmailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterWithEmailEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'AuthBlocEvent.registerWithEmail(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$RegisterWithEmailEventCopyWith<$Res> implements $AuthBlocEventCopyWith<$Res> {
  factory _$RegisterWithEmailEventCopyWith(_RegisterWithEmailEvent value, $Res Function(_RegisterWithEmailEvent) _then) = __$RegisterWithEmailEventCopyWithImpl;
@useResult
$Res call({
 UserRegistrationDto dto
});




}
/// @nodoc
class __$RegisterWithEmailEventCopyWithImpl<$Res>
    implements _$RegisterWithEmailEventCopyWith<$Res> {
  __$RegisterWithEmailEventCopyWithImpl(this._self, this._then);

  final _RegisterWithEmailEvent _self;
  final $Res Function(_RegisterWithEmailEvent) _then;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_RegisterWithEmailEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as UserRegistrationDto,
  ));
}


}

/// @nodoc


class _LinkAnonymousAccountEvent implements AuthBlocEvent {
  const _LinkAnonymousAccountEvent(this.method);
  

 final  LinkMethod method;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkAnonymousAccountEventCopyWith<_LinkAnonymousAccountEvent> get copyWith => __$LinkAnonymousAccountEventCopyWithImpl<_LinkAnonymousAccountEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkAnonymousAccountEvent&&(identical(other.method, method) || other.method == method));
}


@override
int get hashCode => Object.hash(runtimeType,method);

@override
String toString() {
  return 'AuthBlocEvent.linkAnonymousAccount(method: $method)';
}


}

/// @nodoc
abstract mixin class _$LinkAnonymousAccountEventCopyWith<$Res> implements $AuthBlocEventCopyWith<$Res> {
  factory _$LinkAnonymousAccountEventCopyWith(_LinkAnonymousAccountEvent value, $Res Function(_LinkAnonymousAccountEvent) _then) = __$LinkAnonymousAccountEventCopyWithImpl;
@useResult
$Res call({
 LinkMethod method
});




}
/// @nodoc
class __$LinkAnonymousAccountEventCopyWithImpl<$Res>
    implements _$LinkAnonymousAccountEventCopyWith<$Res> {
  __$LinkAnonymousAccountEventCopyWithImpl(this._self, this._then);

  final _LinkAnonymousAccountEvent _self;
  final $Res Function(_LinkAnonymousAccountEvent) _then;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? method = null,}) {
  return _then(_LinkAnonymousAccountEvent(
null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as LinkMethod,
  ));
}


}

/// @nodoc


class _SignOutEvent implements AuthBlocEvent {
  const _SignOutEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignOutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.signOut()';
}


}




/// @nodoc


class _CheckEncryptionKeyStatusEvent implements AuthBlocEvent {
  const _CheckEncryptionKeyStatusEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckEncryptionKeyStatusEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.checkEncryptionKeyStatus()';
}


}




/// @nodoc


class _EncryptionKeyRecoveredEvent implements AuthBlocEvent {
  const _EncryptionKeyRecoveredEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EncryptionKeyRecoveredEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.encryptionKeyRecovered()';
}


}




/// @nodoc


class _SendPasswordResetEmailEvent implements AuthBlocEvent {
  const _SendPasswordResetEmailEvent(this.dto);
  

 final  PasswordResetDto dto;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendPasswordResetEmailEventCopyWith<_SendPasswordResetEmailEvent> get copyWith => __$SendPasswordResetEmailEventCopyWithImpl<_SendPasswordResetEmailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendPasswordResetEmailEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'AuthBlocEvent.sendPasswordResetEmail(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$SendPasswordResetEmailEventCopyWith<$Res> implements $AuthBlocEventCopyWith<$Res> {
  factory _$SendPasswordResetEmailEventCopyWith(_SendPasswordResetEmailEvent value, $Res Function(_SendPasswordResetEmailEvent) _then) = __$SendPasswordResetEmailEventCopyWithImpl;
@useResult
$Res call({
 PasswordResetDto dto
});




}
/// @nodoc
class __$SendPasswordResetEmailEventCopyWithImpl<$Res>
    implements _$SendPasswordResetEmailEventCopyWith<$Res> {
  __$SendPasswordResetEmailEventCopyWithImpl(this._self, this._then);

  final _SendPasswordResetEmailEvent _self;
  final $Res Function(_SendPasswordResetEmailEvent) _then;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_SendPasswordResetEmailEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as PasswordResetDto,
  ));
}


}

/// @nodoc


class _ChangePasswordEvent implements AuthBlocEvent {
  const _ChangePasswordEvent(this.dto);
  

 final  ChangePasswordDto dto;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangePasswordEventCopyWith<_ChangePasswordEvent> get copyWith => __$ChangePasswordEventCopyWithImpl<_ChangePasswordEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangePasswordEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'AuthBlocEvent.changePassword(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$ChangePasswordEventCopyWith<$Res> implements $AuthBlocEventCopyWith<$Res> {
  factory _$ChangePasswordEventCopyWith(_ChangePasswordEvent value, $Res Function(_ChangePasswordEvent) _then) = __$ChangePasswordEventCopyWithImpl;
@useResult
$Res call({
 ChangePasswordDto dto
});




}
/// @nodoc
class __$ChangePasswordEventCopyWithImpl<$Res>
    implements _$ChangePasswordEventCopyWith<$Res> {
  __$ChangePasswordEventCopyWithImpl(this._self, this._then);

  final _ChangePasswordEvent _self;
  final $Res Function(_ChangePasswordEvent) _then;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_ChangePasswordEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as ChangePasswordDto,
  ));
}


}

/// @nodoc


class _RegenerateRecoveryCodeEvent implements AuthBlocEvent {
  const _RegenerateRecoveryCodeEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegenerateRecoveryCodeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.regenerateRecoveryCode()';
}


}




/// @nodoc


class _ClearNewRecoveryCodeEvent implements AuthBlocEvent {
  const _ClearNewRecoveryCodeEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearNewRecoveryCodeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.clearNewRecoveryCode()';
}


}




/// @nodoc


class _ClearPasswordResetStatusEvent implements AuthBlocEvent {
  const _ClearPasswordResetStatusEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearPasswordResetStatusEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.clearPasswordResetStatus()';
}


}




/// @nodoc


class _DeleteAccountEvent implements AuthBlocEvent {
  const _DeleteAccountEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteAccountEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.deleteAccount()';
}


}




/// @nodoc


class _DeleteAnonymousAccountEvent implements AuthBlocEvent {
  const _DeleteAnonymousAccountEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteAnonymousAccountEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.deleteAnonymousAccount()';
}


}




/// @nodoc


class _ReauthenticateAndDeleteAccountEvent implements AuthBlocEvent {
  const _ReauthenticateAndDeleteAccountEvent(this.password);
  

 final  String password;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReauthenticateAndDeleteAccountEventCopyWith<_ReauthenticateAndDeleteAccountEvent> get copyWith => __$ReauthenticateAndDeleteAccountEventCopyWithImpl<_ReauthenticateAndDeleteAccountEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReauthenticateAndDeleteAccountEvent&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,password);

@override
String toString() {
  return 'AuthBlocEvent.reauthenticateAndDeleteAccount(password: $password)';
}


}

/// @nodoc
abstract mixin class _$ReauthenticateAndDeleteAccountEventCopyWith<$Res> implements $AuthBlocEventCopyWith<$Res> {
  factory _$ReauthenticateAndDeleteAccountEventCopyWith(_ReauthenticateAndDeleteAccountEvent value, $Res Function(_ReauthenticateAndDeleteAccountEvent) _then) = __$ReauthenticateAndDeleteAccountEventCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class __$ReauthenticateAndDeleteAccountEventCopyWithImpl<$Res>
    implements _$ReauthenticateAndDeleteAccountEventCopyWith<$Res> {
  __$ReauthenticateAndDeleteAccountEventCopyWithImpl(this._self, this._then);

  final _ReauthenticateAndDeleteAccountEvent _self;
  final $Res Function(_ReauthenticateAndDeleteAccountEvent) _then;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(_ReauthenticateAndDeleteAccountEvent(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearReauthenticationStatusEvent implements AuthBlocEvent {
  const _ClearReauthenticationStatusEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearReauthenticationStatusEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.clearReauthenticationStatus()';
}


}




/// @nodoc


class _ResetAccountEvent implements AuthBlocEvent {
  const _ResetAccountEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetAccountEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.resetAccount()';
}


}




/// @nodoc


class _ReauthenticateAndResetAccountEvent implements AuthBlocEvent {
  const _ReauthenticateAndResetAccountEvent(this.password);
  

 final  String password;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReauthenticateAndResetAccountEventCopyWith<_ReauthenticateAndResetAccountEvent> get copyWith => __$ReauthenticateAndResetAccountEventCopyWithImpl<_ReauthenticateAndResetAccountEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReauthenticateAndResetAccountEvent&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,password);

@override
String toString() {
  return 'AuthBlocEvent.reauthenticateAndResetAccount(password: $password)';
}


}

/// @nodoc
abstract mixin class _$ReauthenticateAndResetAccountEventCopyWith<$Res> implements $AuthBlocEventCopyWith<$Res> {
  factory _$ReauthenticateAndResetAccountEventCopyWith(_ReauthenticateAndResetAccountEvent value, $Res Function(_ReauthenticateAndResetAccountEvent) _then) = __$ReauthenticateAndResetAccountEventCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class __$ReauthenticateAndResetAccountEventCopyWithImpl<$Res>
    implements _$ReauthenticateAndResetAccountEventCopyWith<$Res> {
  __$ReauthenticateAndResetAccountEventCopyWithImpl(this._self, this._then);

  final _ReauthenticateAndResetAccountEvent _self;
  final $Res Function(_ReauthenticateAndResetAccountEvent) _then;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(_ReauthenticateAndResetAccountEvent(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RemoteResetDetectedEvent implements AuthBlocEvent {
  const _RemoteResetDetectedEvent({this.serverResetAtUtc});
  

 final  DateTime? serverResetAtUtc;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoteResetDetectedEventCopyWith<_RemoteResetDetectedEvent> get copyWith => __$RemoteResetDetectedEventCopyWithImpl<_RemoteResetDetectedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteResetDetectedEvent&&(identical(other.serverResetAtUtc, serverResetAtUtc) || other.serverResetAtUtc == serverResetAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,serverResetAtUtc);

@override
String toString() {
  return 'AuthBlocEvent.remoteResetDetected(serverResetAtUtc: $serverResetAtUtc)';
}


}

/// @nodoc
abstract mixin class _$RemoteResetDetectedEventCopyWith<$Res> implements $AuthBlocEventCopyWith<$Res> {
  factory _$RemoteResetDetectedEventCopyWith(_RemoteResetDetectedEvent value, $Res Function(_RemoteResetDetectedEvent) _then) = __$RemoteResetDetectedEventCopyWithImpl;
@useResult
$Res call({
 DateTime? serverResetAtUtc
});




}
/// @nodoc
class __$RemoteResetDetectedEventCopyWithImpl<$Res>
    implements _$RemoteResetDetectedEventCopyWith<$Res> {
  __$RemoteResetDetectedEventCopyWithImpl(this._self, this._then);

  final _RemoteResetDetectedEvent _self;
  final $Res Function(_RemoteResetDetectedEvent) _then;

/// Create a copy of AuthBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serverResetAtUtc = freezed,}) {
  return _then(_RemoteResetDetectedEvent(
serverResetAtUtc: freezed == serverResetAtUtc ? _self.serverResetAtUtc : serverResetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class _AccountDeletedRemotelyEvent implements AuthBlocEvent {
  const _AccountDeletedRemotelyEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountDeletedRemotelyEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthBlocEvent.accountDeletedRemotely()';
}


}




/// @nodoc
mixin _$AuthBlocState {

 AppUser? get currentUser; EncryptionKeyStatus get encryptionKeyStatus; bool get isAuthenticating;// true between Firebase auth success and PostAuthSetupService finishing.
// router guards use this to hold redirects until setup is done.
 bool get isAuthSetupInProgress;// true while any reInitializeApp flow is wiping local state.
// router guards redirect to LoadingRoute so the interim null currentUser
// doesn't bounce through AuthRoute before the new router takes over.
 bool get isAppTeardownInProgress; bool get hasPasswordProvider; bool get hasGoogleProvider; bool get hasAppleProvider; bool get isRegeneratingRecoveryCode;// set after regeneration, cleared after the display page reads it
 String? get newRecoveryCode; PasswordResetStatus get passwordResetStatus; String? get passwordResetSentToEmail; ReauthenticationStatus get reauthenticationStatus;
/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthBlocStateCopyWith<AuthBlocState> get copyWith => _$AuthBlocStateCopyWithImpl<AuthBlocState>(this as AuthBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthBlocState&&(identical(other.currentUser, currentUser) || other.currentUser == currentUser)&&(identical(other.encryptionKeyStatus, encryptionKeyStatus) || other.encryptionKeyStatus == encryptionKeyStatus)&&(identical(other.isAuthenticating, isAuthenticating) || other.isAuthenticating == isAuthenticating)&&(identical(other.isAuthSetupInProgress, isAuthSetupInProgress) || other.isAuthSetupInProgress == isAuthSetupInProgress)&&(identical(other.isAppTeardownInProgress, isAppTeardownInProgress) || other.isAppTeardownInProgress == isAppTeardownInProgress)&&(identical(other.hasPasswordProvider, hasPasswordProvider) || other.hasPasswordProvider == hasPasswordProvider)&&(identical(other.hasGoogleProvider, hasGoogleProvider) || other.hasGoogleProvider == hasGoogleProvider)&&(identical(other.hasAppleProvider, hasAppleProvider) || other.hasAppleProvider == hasAppleProvider)&&(identical(other.isRegeneratingRecoveryCode, isRegeneratingRecoveryCode) || other.isRegeneratingRecoveryCode == isRegeneratingRecoveryCode)&&(identical(other.newRecoveryCode, newRecoveryCode) || other.newRecoveryCode == newRecoveryCode)&&(identical(other.passwordResetStatus, passwordResetStatus) || other.passwordResetStatus == passwordResetStatus)&&(identical(other.passwordResetSentToEmail, passwordResetSentToEmail) || other.passwordResetSentToEmail == passwordResetSentToEmail)&&(identical(other.reauthenticationStatus, reauthenticationStatus) || other.reauthenticationStatus == reauthenticationStatus));
}


@override
int get hashCode => Object.hash(runtimeType,currentUser,encryptionKeyStatus,isAuthenticating,isAuthSetupInProgress,isAppTeardownInProgress,hasPasswordProvider,hasGoogleProvider,hasAppleProvider,isRegeneratingRecoveryCode,newRecoveryCode,passwordResetStatus,passwordResetSentToEmail,reauthenticationStatus);

@override
String toString() {
  return 'AuthBlocState(currentUser: $currentUser, encryptionKeyStatus: $encryptionKeyStatus, isAuthenticating: $isAuthenticating, isAuthSetupInProgress: $isAuthSetupInProgress, isAppTeardownInProgress: $isAppTeardownInProgress, hasPasswordProvider: $hasPasswordProvider, hasGoogleProvider: $hasGoogleProvider, hasAppleProvider: $hasAppleProvider, isRegeneratingRecoveryCode: $isRegeneratingRecoveryCode, newRecoveryCode: $newRecoveryCode, passwordResetStatus: $passwordResetStatus, passwordResetSentToEmail: $passwordResetSentToEmail, reauthenticationStatus: $reauthenticationStatus)';
}


}

/// @nodoc
abstract mixin class $AuthBlocStateCopyWith<$Res>  {
  factory $AuthBlocStateCopyWith(AuthBlocState value, $Res Function(AuthBlocState) _then) = _$AuthBlocStateCopyWithImpl;
@useResult
$Res call({
 AppUser? currentUser, EncryptionKeyStatus encryptionKeyStatus, bool isAuthenticating, bool isAuthSetupInProgress, bool isAppTeardownInProgress, bool hasPasswordProvider, bool hasGoogleProvider, bool hasAppleProvider, bool isRegeneratingRecoveryCode, String? newRecoveryCode, PasswordResetStatus passwordResetStatus, String? passwordResetSentToEmail, ReauthenticationStatus reauthenticationStatus
});


$AppUserCopyWith<$Res>? get currentUser;

}
/// @nodoc
class _$AuthBlocStateCopyWithImpl<$Res>
    implements $AuthBlocStateCopyWith<$Res> {
  _$AuthBlocStateCopyWithImpl(this._self, this._then);

  final AuthBlocState _self;
  final $Res Function(AuthBlocState) _then;

/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentUser = freezed,Object? encryptionKeyStatus = null,Object? isAuthenticating = null,Object? isAuthSetupInProgress = null,Object? isAppTeardownInProgress = null,Object? hasPasswordProvider = null,Object? hasGoogleProvider = null,Object? hasAppleProvider = null,Object? isRegeneratingRecoveryCode = null,Object? newRecoveryCode = freezed,Object? passwordResetStatus = null,Object? passwordResetSentToEmail = freezed,Object? reauthenticationStatus = null,}) {
  return _then(_self.copyWith(
currentUser: freezed == currentUser ? _self.currentUser : currentUser // ignore: cast_nullable_to_non_nullable
as AppUser?,encryptionKeyStatus: null == encryptionKeyStatus ? _self.encryptionKeyStatus : encryptionKeyStatus // ignore: cast_nullable_to_non_nullable
as EncryptionKeyStatus,isAuthenticating: null == isAuthenticating ? _self.isAuthenticating : isAuthenticating // ignore: cast_nullable_to_non_nullable
as bool,isAuthSetupInProgress: null == isAuthSetupInProgress ? _self.isAuthSetupInProgress : isAuthSetupInProgress // ignore: cast_nullable_to_non_nullable
as bool,isAppTeardownInProgress: null == isAppTeardownInProgress ? _self.isAppTeardownInProgress : isAppTeardownInProgress // ignore: cast_nullable_to_non_nullable
as bool,hasPasswordProvider: null == hasPasswordProvider ? _self.hasPasswordProvider : hasPasswordProvider // ignore: cast_nullable_to_non_nullable
as bool,hasGoogleProvider: null == hasGoogleProvider ? _self.hasGoogleProvider : hasGoogleProvider // ignore: cast_nullable_to_non_nullable
as bool,hasAppleProvider: null == hasAppleProvider ? _self.hasAppleProvider : hasAppleProvider // ignore: cast_nullable_to_non_nullable
as bool,isRegeneratingRecoveryCode: null == isRegeneratingRecoveryCode ? _self.isRegeneratingRecoveryCode : isRegeneratingRecoveryCode // ignore: cast_nullable_to_non_nullable
as bool,newRecoveryCode: freezed == newRecoveryCode ? _self.newRecoveryCode : newRecoveryCode // ignore: cast_nullable_to_non_nullable
as String?,passwordResetStatus: null == passwordResetStatus ? _self.passwordResetStatus : passwordResetStatus // ignore: cast_nullable_to_non_nullable
as PasswordResetStatus,passwordResetSentToEmail: freezed == passwordResetSentToEmail ? _self.passwordResetSentToEmail : passwordResetSentToEmail // ignore: cast_nullable_to_non_nullable
as String?,reauthenticationStatus: null == reauthenticationStatus ? _self.reauthenticationStatus : reauthenticationStatus // ignore: cast_nullable_to_non_nullable
as ReauthenticationStatus,
  ));
}
/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res>? get currentUser {
    if (_self.currentUser == null) {
    return null;
  }

  return $AppUserCopyWith<$Res>(_self.currentUser!, (value) {
    return _then(_self.copyWith(currentUser: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthBlocState].
extension AuthBlocStatePatterns on AuthBlocState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthBlocState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthBlocState value)  $default,){
final _that = this;
switch (_that) {
case _AuthBlocState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthBlocState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppUser? currentUser,  EncryptionKeyStatus encryptionKeyStatus,  bool isAuthenticating,  bool isAuthSetupInProgress,  bool isAppTeardownInProgress,  bool hasPasswordProvider,  bool hasGoogleProvider,  bool hasAppleProvider,  bool isRegeneratingRecoveryCode,  String? newRecoveryCode,  PasswordResetStatus passwordResetStatus,  String? passwordResetSentToEmail,  ReauthenticationStatus reauthenticationStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthBlocState() when $default != null:
return $default(_that.currentUser,_that.encryptionKeyStatus,_that.isAuthenticating,_that.isAuthSetupInProgress,_that.isAppTeardownInProgress,_that.hasPasswordProvider,_that.hasGoogleProvider,_that.hasAppleProvider,_that.isRegeneratingRecoveryCode,_that.newRecoveryCode,_that.passwordResetStatus,_that.passwordResetSentToEmail,_that.reauthenticationStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppUser? currentUser,  EncryptionKeyStatus encryptionKeyStatus,  bool isAuthenticating,  bool isAuthSetupInProgress,  bool isAppTeardownInProgress,  bool hasPasswordProvider,  bool hasGoogleProvider,  bool hasAppleProvider,  bool isRegeneratingRecoveryCode,  String? newRecoveryCode,  PasswordResetStatus passwordResetStatus,  String? passwordResetSentToEmail,  ReauthenticationStatus reauthenticationStatus)  $default,) {final _that = this;
switch (_that) {
case _AuthBlocState():
return $default(_that.currentUser,_that.encryptionKeyStatus,_that.isAuthenticating,_that.isAuthSetupInProgress,_that.isAppTeardownInProgress,_that.hasPasswordProvider,_that.hasGoogleProvider,_that.hasAppleProvider,_that.isRegeneratingRecoveryCode,_that.newRecoveryCode,_that.passwordResetStatus,_that.passwordResetSentToEmail,_that.reauthenticationStatus);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppUser? currentUser,  EncryptionKeyStatus encryptionKeyStatus,  bool isAuthenticating,  bool isAuthSetupInProgress,  bool isAppTeardownInProgress,  bool hasPasswordProvider,  bool hasGoogleProvider,  bool hasAppleProvider,  bool isRegeneratingRecoveryCode,  String? newRecoveryCode,  PasswordResetStatus passwordResetStatus,  String? passwordResetSentToEmail,  ReauthenticationStatus reauthenticationStatus)?  $default,) {final _that = this;
switch (_that) {
case _AuthBlocState() when $default != null:
return $default(_that.currentUser,_that.encryptionKeyStatus,_that.isAuthenticating,_that.isAuthSetupInProgress,_that.isAppTeardownInProgress,_that.hasPasswordProvider,_that.hasGoogleProvider,_that.hasAppleProvider,_that.isRegeneratingRecoveryCode,_that.newRecoveryCode,_that.passwordResetStatus,_that.passwordResetSentToEmail,_that.reauthenticationStatus);case _:
  return null;

}
}

}

/// @nodoc


class _AuthBlocState implements AuthBlocState {
  const _AuthBlocState({this.currentUser, this.encryptionKeyStatus = EncryptionKeyStatus.unknown, this.isAuthenticating = false, this.isAuthSetupInProgress = false, this.isAppTeardownInProgress = false, this.hasPasswordProvider = false, this.hasGoogleProvider = false, this.hasAppleProvider = false, this.isRegeneratingRecoveryCode = false, this.newRecoveryCode, this.passwordResetStatus = PasswordResetStatus.idle, this.passwordResetSentToEmail, this.reauthenticationStatus = ReauthenticationStatus.idle});
  

@override final  AppUser? currentUser;
@override@JsonKey() final  EncryptionKeyStatus encryptionKeyStatus;
@override@JsonKey() final  bool isAuthenticating;
// true between Firebase auth success and PostAuthSetupService finishing.
// router guards use this to hold redirects until setup is done.
@override@JsonKey() final  bool isAuthSetupInProgress;
// true while any reInitializeApp flow is wiping local state.
// router guards redirect to LoadingRoute so the interim null currentUser
// doesn't bounce through AuthRoute before the new router takes over.
@override@JsonKey() final  bool isAppTeardownInProgress;
@override@JsonKey() final  bool hasPasswordProvider;
@override@JsonKey() final  bool hasGoogleProvider;
@override@JsonKey() final  bool hasAppleProvider;
@override@JsonKey() final  bool isRegeneratingRecoveryCode;
// set after regeneration, cleared after the display page reads it
@override final  String? newRecoveryCode;
@override@JsonKey() final  PasswordResetStatus passwordResetStatus;
@override final  String? passwordResetSentToEmail;
@override@JsonKey() final  ReauthenticationStatus reauthenticationStatus;

/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthBlocStateCopyWith<_AuthBlocState> get copyWith => __$AuthBlocStateCopyWithImpl<_AuthBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthBlocState&&(identical(other.currentUser, currentUser) || other.currentUser == currentUser)&&(identical(other.encryptionKeyStatus, encryptionKeyStatus) || other.encryptionKeyStatus == encryptionKeyStatus)&&(identical(other.isAuthenticating, isAuthenticating) || other.isAuthenticating == isAuthenticating)&&(identical(other.isAuthSetupInProgress, isAuthSetupInProgress) || other.isAuthSetupInProgress == isAuthSetupInProgress)&&(identical(other.isAppTeardownInProgress, isAppTeardownInProgress) || other.isAppTeardownInProgress == isAppTeardownInProgress)&&(identical(other.hasPasswordProvider, hasPasswordProvider) || other.hasPasswordProvider == hasPasswordProvider)&&(identical(other.hasGoogleProvider, hasGoogleProvider) || other.hasGoogleProvider == hasGoogleProvider)&&(identical(other.hasAppleProvider, hasAppleProvider) || other.hasAppleProvider == hasAppleProvider)&&(identical(other.isRegeneratingRecoveryCode, isRegeneratingRecoveryCode) || other.isRegeneratingRecoveryCode == isRegeneratingRecoveryCode)&&(identical(other.newRecoveryCode, newRecoveryCode) || other.newRecoveryCode == newRecoveryCode)&&(identical(other.passwordResetStatus, passwordResetStatus) || other.passwordResetStatus == passwordResetStatus)&&(identical(other.passwordResetSentToEmail, passwordResetSentToEmail) || other.passwordResetSentToEmail == passwordResetSentToEmail)&&(identical(other.reauthenticationStatus, reauthenticationStatus) || other.reauthenticationStatus == reauthenticationStatus));
}


@override
int get hashCode => Object.hash(runtimeType,currentUser,encryptionKeyStatus,isAuthenticating,isAuthSetupInProgress,isAppTeardownInProgress,hasPasswordProvider,hasGoogleProvider,hasAppleProvider,isRegeneratingRecoveryCode,newRecoveryCode,passwordResetStatus,passwordResetSentToEmail,reauthenticationStatus);

@override
String toString() {
  return 'AuthBlocState(currentUser: $currentUser, encryptionKeyStatus: $encryptionKeyStatus, isAuthenticating: $isAuthenticating, isAuthSetupInProgress: $isAuthSetupInProgress, isAppTeardownInProgress: $isAppTeardownInProgress, hasPasswordProvider: $hasPasswordProvider, hasGoogleProvider: $hasGoogleProvider, hasAppleProvider: $hasAppleProvider, isRegeneratingRecoveryCode: $isRegeneratingRecoveryCode, newRecoveryCode: $newRecoveryCode, passwordResetStatus: $passwordResetStatus, passwordResetSentToEmail: $passwordResetSentToEmail, reauthenticationStatus: $reauthenticationStatus)';
}


}

/// @nodoc
abstract mixin class _$AuthBlocStateCopyWith<$Res> implements $AuthBlocStateCopyWith<$Res> {
  factory _$AuthBlocStateCopyWith(_AuthBlocState value, $Res Function(_AuthBlocState) _then) = __$AuthBlocStateCopyWithImpl;
@override @useResult
$Res call({
 AppUser? currentUser, EncryptionKeyStatus encryptionKeyStatus, bool isAuthenticating, bool isAuthSetupInProgress, bool isAppTeardownInProgress, bool hasPasswordProvider, bool hasGoogleProvider, bool hasAppleProvider, bool isRegeneratingRecoveryCode, String? newRecoveryCode, PasswordResetStatus passwordResetStatus, String? passwordResetSentToEmail, ReauthenticationStatus reauthenticationStatus
});


@override $AppUserCopyWith<$Res>? get currentUser;

}
/// @nodoc
class __$AuthBlocStateCopyWithImpl<$Res>
    implements _$AuthBlocStateCopyWith<$Res> {
  __$AuthBlocStateCopyWithImpl(this._self, this._then);

  final _AuthBlocState _self;
  final $Res Function(_AuthBlocState) _then;

/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentUser = freezed,Object? encryptionKeyStatus = null,Object? isAuthenticating = null,Object? isAuthSetupInProgress = null,Object? isAppTeardownInProgress = null,Object? hasPasswordProvider = null,Object? hasGoogleProvider = null,Object? hasAppleProvider = null,Object? isRegeneratingRecoveryCode = null,Object? newRecoveryCode = freezed,Object? passwordResetStatus = null,Object? passwordResetSentToEmail = freezed,Object? reauthenticationStatus = null,}) {
  return _then(_AuthBlocState(
currentUser: freezed == currentUser ? _self.currentUser : currentUser // ignore: cast_nullable_to_non_nullable
as AppUser?,encryptionKeyStatus: null == encryptionKeyStatus ? _self.encryptionKeyStatus : encryptionKeyStatus // ignore: cast_nullable_to_non_nullable
as EncryptionKeyStatus,isAuthenticating: null == isAuthenticating ? _self.isAuthenticating : isAuthenticating // ignore: cast_nullable_to_non_nullable
as bool,isAuthSetupInProgress: null == isAuthSetupInProgress ? _self.isAuthSetupInProgress : isAuthSetupInProgress // ignore: cast_nullable_to_non_nullable
as bool,isAppTeardownInProgress: null == isAppTeardownInProgress ? _self.isAppTeardownInProgress : isAppTeardownInProgress // ignore: cast_nullable_to_non_nullable
as bool,hasPasswordProvider: null == hasPasswordProvider ? _self.hasPasswordProvider : hasPasswordProvider // ignore: cast_nullable_to_non_nullable
as bool,hasGoogleProvider: null == hasGoogleProvider ? _self.hasGoogleProvider : hasGoogleProvider // ignore: cast_nullable_to_non_nullable
as bool,hasAppleProvider: null == hasAppleProvider ? _self.hasAppleProvider : hasAppleProvider // ignore: cast_nullable_to_non_nullable
as bool,isRegeneratingRecoveryCode: null == isRegeneratingRecoveryCode ? _self.isRegeneratingRecoveryCode : isRegeneratingRecoveryCode // ignore: cast_nullable_to_non_nullable
as bool,newRecoveryCode: freezed == newRecoveryCode ? _self.newRecoveryCode : newRecoveryCode // ignore: cast_nullable_to_non_nullable
as String?,passwordResetStatus: null == passwordResetStatus ? _self.passwordResetStatus : passwordResetStatus // ignore: cast_nullable_to_non_nullable
as PasswordResetStatus,passwordResetSentToEmail: freezed == passwordResetSentToEmail ? _self.passwordResetSentToEmail : passwordResetSentToEmail // ignore: cast_nullable_to_non_nullable
as String?,reauthenticationStatus: null == reauthenticationStatus ? _self.reauthenticationStatus : reauthenticationStatus // ignore: cast_nullable_to_non_nullable
as ReauthenticationStatus,
  ));
}

/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res>? get currentUser {
    if (_self.currentUser == null) {
    return null;
  }

  return $AppUserCopyWith<$Res>(_self.currentUser!, (value) {
    return _then(_self.copyWith(currentUser: value));
  });
}
}

// dart format on
