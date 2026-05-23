// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AvatarBlocEvent {

 String get userId;
/// Create a copy of AvatarBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarBlocEventCopyWith<AvatarBlocEvent> get copyWith => _$AvatarBlocEventCopyWithImpl<AvatarBlocEvent>(this as AvatarBlocEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarBlocEvent&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'AvatarBlocEvent(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $AvatarBlocEventCopyWith<$Res>  {
  factory $AvatarBlocEventCopyWith(AvatarBlocEvent value, $Res Function(AvatarBlocEvent) _then) = _$AvatarBlocEventCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$AvatarBlocEventCopyWithImpl<$Res>
    implements $AvatarBlocEventCopyWith<$Res> {
  _$AvatarBlocEventCopyWithImpl(this._self, this._then);

  final AvatarBlocEvent _self;
  final $Res Function(AvatarBlocEvent) _then;

/// Create a copy of AvatarBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AvatarBlocEvent].
extension AvatarBlocEventPatterns on AvatarBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchAvatarEvent value)?  watchAvatar,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchAvatarEvent() when watchAvatar != null:
return watchAvatar(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchAvatarEvent value)  watchAvatar,}){
final _that = this;
switch (_that) {
case _WatchAvatarEvent():
return watchAvatar(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchAvatarEvent value)?  watchAvatar,}){
final _that = this;
switch (_that) {
case _WatchAvatarEvent() when watchAvatar != null:
return watchAvatar(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String userId)?  watchAvatar,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchAvatarEvent() when watchAvatar != null:
return watchAvatar(_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String userId)  watchAvatar,}) {final _that = this;
switch (_that) {
case _WatchAvatarEvent():
return watchAvatar(_that.userId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String userId)?  watchAvatar,}) {final _that = this;
switch (_that) {
case _WatchAvatarEvent() when watchAvatar != null:
return watchAvatar(_that.userId);case _:
  return null;

}
}

}

/// @nodoc


class _WatchAvatarEvent implements AvatarBlocEvent {
  const _WatchAvatarEvent({required this.userId});
  

@override final  String userId;

/// Create a copy of AvatarBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchAvatarEventCopyWith<_WatchAvatarEvent> get copyWith => __$WatchAvatarEventCopyWithImpl<_WatchAvatarEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchAvatarEvent&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'AvatarBlocEvent.watchAvatar(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$WatchAvatarEventCopyWith<$Res> implements $AvatarBlocEventCopyWith<$Res> {
  factory _$WatchAvatarEventCopyWith(_WatchAvatarEvent value, $Res Function(_WatchAvatarEvent) _then) = __$WatchAvatarEventCopyWithImpl;
@override @useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$WatchAvatarEventCopyWithImpl<$Res>
    implements _$WatchAvatarEventCopyWith<$Res> {
  __$WatchAvatarEventCopyWithImpl(this._self, this._then);

  final _WatchAvatarEvent _self;
  final $Res Function(_WatchAvatarEvent) _then;

/// Create a copy of AvatarBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_WatchAvatarEvent(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AvatarBlocState {

 AvatarStatus get status; ImageData? get data;
/// Create a copy of AvatarBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarBlocStateCopyWith<AvatarBlocState> get copyWith => _$AvatarBlocStateCopyWithImpl<AvatarBlocState>(this as AvatarBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,status,data);

@override
String toString() {
  return 'AvatarBlocState(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class $AvatarBlocStateCopyWith<$Res>  {
  factory $AvatarBlocStateCopyWith(AvatarBlocState value, $Res Function(AvatarBlocState) _then) = _$AvatarBlocStateCopyWithImpl;
@useResult
$Res call({
 AvatarStatus status, ImageData? data
});




}
/// @nodoc
class _$AvatarBlocStateCopyWithImpl<$Res>
    implements $AvatarBlocStateCopyWith<$Res> {
  _$AvatarBlocStateCopyWithImpl(this._self, this._then);

  final AvatarBlocState _self;
  final $Res Function(AvatarBlocState) _then;

/// Create a copy of AvatarBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AvatarStatus,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ImageData?,
  ));
}

}


/// Adds pattern-matching-related methods to [AvatarBlocState].
extension AvatarBlocStatePatterns on AvatarBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvatarBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvatarBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvatarBlocState value)  $default,){
final _that = this;
switch (_that) {
case _AvatarBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvatarBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _AvatarBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AvatarStatus status,  ImageData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvatarBlocState() when $default != null:
return $default(_that.status,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AvatarStatus status,  ImageData? data)  $default,) {final _that = this;
switch (_that) {
case _AvatarBlocState():
return $default(_that.status,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AvatarStatus status,  ImageData? data)?  $default,) {final _that = this;
switch (_that) {
case _AvatarBlocState() when $default != null:
return $default(_that.status,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class _AvatarBlocState implements AvatarBlocState {
  const _AvatarBlocState({this.status = AvatarStatus.initial, this.data});
  

@override@JsonKey() final  AvatarStatus status;
@override final  ImageData? data;

/// Create a copy of AvatarBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvatarBlocStateCopyWith<_AvatarBlocState> get copyWith => __$AvatarBlocStateCopyWithImpl<_AvatarBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvatarBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,status,data);

@override
String toString() {
  return 'AvatarBlocState(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class _$AvatarBlocStateCopyWith<$Res> implements $AvatarBlocStateCopyWith<$Res> {
  factory _$AvatarBlocStateCopyWith(_AvatarBlocState value, $Res Function(_AvatarBlocState) _then) = __$AvatarBlocStateCopyWithImpl;
@override @useResult
$Res call({
 AvatarStatus status, ImageData? data
});




}
/// @nodoc
class __$AvatarBlocStateCopyWithImpl<$Res>
    implements _$AvatarBlocStateCopyWith<$Res> {
  __$AvatarBlocStateCopyWithImpl(this._self, this._then);

  final _AvatarBlocState _self;
  final $Res Function(_AvatarBlocState) _then;

/// Create a copy of AvatarBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? data = freezed,}) {
  return _then(_AvatarBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AvatarStatus,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ImageData?,
  ));
}


}

// dart format on
