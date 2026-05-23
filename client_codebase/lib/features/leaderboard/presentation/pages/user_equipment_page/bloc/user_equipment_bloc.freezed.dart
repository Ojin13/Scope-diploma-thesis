// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_equipment_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserEquipmentBlocEvent {

 String get userId;
/// Create a copy of UserEquipmentBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEquipmentBlocEventCopyWith<UserEquipmentBlocEvent> get copyWith => _$UserEquipmentBlocEventCopyWithImpl<UserEquipmentBlocEvent>(this as UserEquipmentBlocEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEquipmentBlocEvent&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'UserEquipmentBlocEvent(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $UserEquipmentBlocEventCopyWith<$Res>  {
  factory $UserEquipmentBlocEventCopyWith(UserEquipmentBlocEvent value, $Res Function(UserEquipmentBlocEvent) _then) = _$UserEquipmentBlocEventCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$UserEquipmentBlocEventCopyWithImpl<$Res>
    implements $UserEquipmentBlocEventCopyWith<$Res> {
  _$UserEquipmentBlocEventCopyWithImpl(this._self, this._then);

  final UserEquipmentBlocEvent _self;
  final $Res Function(UserEquipmentBlocEvent) _then;

/// Create a copy of UserEquipmentBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserEquipmentBlocEvent].
extension UserEquipmentBlocEventPatterns on UserEquipmentBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadUserEquipment value)?  loadUserEquipment,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadUserEquipment() when loadUserEquipment != null:
return loadUserEquipment(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadUserEquipment value)  loadUserEquipment,}){
final _that = this;
switch (_that) {
case _LoadUserEquipment():
return loadUserEquipment(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadUserEquipment value)?  loadUserEquipment,}){
final _that = this;
switch (_that) {
case _LoadUserEquipment() when loadUserEquipment != null:
return loadUserEquipment(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String userId)?  loadUserEquipment,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadUserEquipment() when loadUserEquipment != null:
return loadUserEquipment(_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String userId)  loadUserEquipment,}) {final _that = this;
switch (_that) {
case _LoadUserEquipment():
return loadUserEquipment(_that.userId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String userId)?  loadUserEquipment,}) {final _that = this;
switch (_that) {
case _LoadUserEquipment() when loadUserEquipment != null:
return loadUserEquipment(_that.userId);case _:
  return null;

}
}

}

/// @nodoc


class _LoadUserEquipment implements UserEquipmentBlocEvent {
  const _LoadUserEquipment(this.userId);
  

@override final  String userId;

/// Create a copy of UserEquipmentBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadUserEquipmentCopyWith<_LoadUserEquipment> get copyWith => __$LoadUserEquipmentCopyWithImpl<_LoadUserEquipment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadUserEquipment&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'UserEquipmentBlocEvent.loadUserEquipment(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$LoadUserEquipmentCopyWith<$Res> implements $UserEquipmentBlocEventCopyWith<$Res> {
  factory _$LoadUserEquipmentCopyWith(_LoadUserEquipment value, $Res Function(_LoadUserEquipment) _then) = __$LoadUserEquipmentCopyWithImpl;
@override @useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$LoadUserEquipmentCopyWithImpl<$Res>
    implements _$LoadUserEquipmentCopyWith<$Res> {
  __$LoadUserEquipmentCopyWithImpl(this._self, this._then);

  final _LoadUserEquipment _self;
  final $Res Function(_LoadUserEquipment) _then;

/// Create a copy of UserEquipmentBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_LoadUserEquipment(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$UserEquipmentBlocState {

 UserEquipmentBlocStatus get blocStatus; UserEquipmentProfile? get profile;
/// Create a copy of UserEquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEquipmentBlocStateCopyWith<UserEquipmentBlocState> get copyWith => _$UserEquipmentBlocStateCopyWithImpl<UserEquipmentBlocState>(this as UserEquipmentBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEquipmentBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,profile);

@override
String toString() {
  return 'UserEquipmentBlocState(blocStatus: $blocStatus, profile: $profile)';
}


}

/// @nodoc
abstract mixin class $UserEquipmentBlocStateCopyWith<$Res>  {
  factory $UserEquipmentBlocStateCopyWith(UserEquipmentBlocState value, $Res Function(UserEquipmentBlocState) _then) = _$UserEquipmentBlocStateCopyWithImpl;
@useResult
$Res call({
 UserEquipmentBlocStatus blocStatus, UserEquipmentProfile? profile
});


$UserEquipmentProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class _$UserEquipmentBlocStateCopyWithImpl<$Res>
    implements $UserEquipmentBlocStateCopyWith<$Res> {
  _$UserEquipmentBlocStateCopyWithImpl(this._self, this._then);

  final UserEquipmentBlocState _self;
  final $Res Function(UserEquipmentBlocState) _then;

/// Create a copy of UserEquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? profile = freezed,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as UserEquipmentBlocStatus,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserEquipmentProfile?,
  ));
}
/// Create a copy of UserEquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEquipmentProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $UserEquipmentProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserEquipmentBlocState].
extension UserEquipmentBlocStatePatterns on UserEquipmentBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEquipmentBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEquipmentBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEquipmentBlocState value)  $default,){
final _that = this;
switch (_that) {
case _UserEquipmentBlocState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEquipmentBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _UserEquipmentBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserEquipmentBlocStatus blocStatus,  UserEquipmentProfile? profile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEquipmentBlocState() when $default != null:
return $default(_that.blocStatus,_that.profile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserEquipmentBlocStatus blocStatus,  UserEquipmentProfile? profile)  $default,) {final _that = this;
switch (_that) {
case _UserEquipmentBlocState():
return $default(_that.blocStatus,_that.profile);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserEquipmentBlocStatus blocStatus,  UserEquipmentProfile? profile)?  $default,) {final _that = this;
switch (_that) {
case _UserEquipmentBlocState() when $default != null:
return $default(_that.blocStatus,_that.profile);case _:
  return null;

}
}

}

/// @nodoc


class _UserEquipmentBlocState implements UserEquipmentBlocState {
  const _UserEquipmentBlocState({this.blocStatus = UserEquipmentBlocStatus.initial, this.profile});
  

@override@JsonKey() final  UserEquipmentBlocStatus blocStatus;
@override final  UserEquipmentProfile? profile;

/// Create a copy of UserEquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEquipmentBlocStateCopyWith<_UserEquipmentBlocState> get copyWith => __$UserEquipmentBlocStateCopyWithImpl<_UserEquipmentBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEquipmentBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,profile);

@override
String toString() {
  return 'UserEquipmentBlocState(blocStatus: $blocStatus, profile: $profile)';
}


}

/// @nodoc
abstract mixin class _$UserEquipmentBlocStateCopyWith<$Res> implements $UserEquipmentBlocStateCopyWith<$Res> {
  factory _$UserEquipmentBlocStateCopyWith(_UserEquipmentBlocState value, $Res Function(_UserEquipmentBlocState) _then) = __$UserEquipmentBlocStateCopyWithImpl;
@override @useResult
$Res call({
 UserEquipmentBlocStatus blocStatus, UserEquipmentProfile? profile
});


@override $UserEquipmentProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class __$UserEquipmentBlocStateCopyWithImpl<$Res>
    implements _$UserEquipmentBlocStateCopyWith<$Res> {
  __$UserEquipmentBlocStateCopyWithImpl(this._self, this._then);

  final _UserEquipmentBlocState _self;
  final $Res Function(_UserEquipmentBlocState) _then;

/// Create a copy of UserEquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? profile = freezed,}) {
  return _then(_UserEquipmentBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as UserEquipmentBlocStatus,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserEquipmentProfile?,
  ));
}

/// Create a copy of UserEquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEquipmentProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $UserEquipmentProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}

// dart format on
