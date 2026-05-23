// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_permission_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationPermissionState {

 bool get isLoading; bool get isPermanentlyDenied; bool get isGranted; bool get canScheduleExactAlarms;
/// Create a copy of NotificationPermissionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPermissionStateCopyWith<NotificationPermissionState> get copyWith => _$NotificationPermissionStateCopyWithImpl<NotificationPermissionState>(this as NotificationPermissionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPermissionState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isPermanentlyDenied, isPermanentlyDenied) || other.isPermanentlyDenied == isPermanentlyDenied)&&(identical(other.isGranted, isGranted) || other.isGranted == isGranted)&&(identical(other.canScheduleExactAlarms, canScheduleExactAlarms) || other.canScheduleExactAlarms == canScheduleExactAlarms));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isPermanentlyDenied,isGranted,canScheduleExactAlarms);

@override
String toString() {
  return 'NotificationPermissionState(isLoading: $isLoading, isPermanentlyDenied: $isPermanentlyDenied, isGranted: $isGranted, canScheduleExactAlarms: $canScheduleExactAlarms)';
}


}

/// @nodoc
abstract mixin class $NotificationPermissionStateCopyWith<$Res>  {
  factory $NotificationPermissionStateCopyWith(NotificationPermissionState value, $Res Function(NotificationPermissionState) _then) = _$NotificationPermissionStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isPermanentlyDenied, bool isGranted, bool canScheduleExactAlarms
});




}
/// @nodoc
class _$NotificationPermissionStateCopyWithImpl<$Res>
    implements $NotificationPermissionStateCopyWith<$Res> {
  _$NotificationPermissionStateCopyWithImpl(this._self, this._then);

  final NotificationPermissionState _self;
  final $Res Function(NotificationPermissionState) _then;

/// Create a copy of NotificationPermissionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isPermanentlyDenied = null,Object? isGranted = null,Object? canScheduleExactAlarms = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isPermanentlyDenied: null == isPermanentlyDenied ? _self.isPermanentlyDenied : isPermanentlyDenied // ignore: cast_nullable_to_non_nullable
as bool,isGranted: null == isGranted ? _self.isGranted : isGranted // ignore: cast_nullable_to_non_nullable
as bool,canScheduleExactAlarms: null == canScheduleExactAlarms ? _self.canScheduleExactAlarms : canScheduleExactAlarms // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationPermissionState].
extension NotificationPermissionStatePatterns on NotificationPermissionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationPermissionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationPermissionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationPermissionState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationPermissionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationPermissionState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationPermissionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isPermanentlyDenied,  bool isGranted,  bool canScheduleExactAlarms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationPermissionState() when $default != null:
return $default(_that.isLoading,_that.isPermanentlyDenied,_that.isGranted,_that.canScheduleExactAlarms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isPermanentlyDenied,  bool isGranted,  bool canScheduleExactAlarms)  $default,) {final _that = this;
switch (_that) {
case _NotificationPermissionState():
return $default(_that.isLoading,_that.isPermanentlyDenied,_that.isGranted,_that.canScheduleExactAlarms);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isPermanentlyDenied,  bool isGranted,  bool canScheduleExactAlarms)?  $default,) {final _that = this;
switch (_that) {
case _NotificationPermissionState() when $default != null:
return $default(_that.isLoading,_that.isPermanentlyDenied,_that.isGranted,_that.canScheduleExactAlarms);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationPermissionState implements NotificationPermissionState {
  const _NotificationPermissionState({this.isLoading = true, this.isPermanentlyDenied = false, this.isGranted = false, this.canScheduleExactAlarms = true});
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isPermanentlyDenied;
@override@JsonKey() final  bool isGranted;
@override@JsonKey() final  bool canScheduleExactAlarms;

/// Create a copy of NotificationPermissionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationPermissionStateCopyWith<_NotificationPermissionState> get copyWith => __$NotificationPermissionStateCopyWithImpl<_NotificationPermissionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationPermissionState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isPermanentlyDenied, isPermanentlyDenied) || other.isPermanentlyDenied == isPermanentlyDenied)&&(identical(other.isGranted, isGranted) || other.isGranted == isGranted)&&(identical(other.canScheduleExactAlarms, canScheduleExactAlarms) || other.canScheduleExactAlarms == canScheduleExactAlarms));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isPermanentlyDenied,isGranted,canScheduleExactAlarms);

@override
String toString() {
  return 'NotificationPermissionState(isLoading: $isLoading, isPermanentlyDenied: $isPermanentlyDenied, isGranted: $isGranted, canScheduleExactAlarms: $canScheduleExactAlarms)';
}


}

/// @nodoc
abstract mixin class _$NotificationPermissionStateCopyWith<$Res> implements $NotificationPermissionStateCopyWith<$Res> {
  factory _$NotificationPermissionStateCopyWith(_NotificationPermissionState value, $Res Function(_NotificationPermissionState) _then) = __$NotificationPermissionStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isPermanentlyDenied, bool isGranted, bool canScheduleExactAlarms
});




}
/// @nodoc
class __$NotificationPermissionStateCopyWithImpl<$Res>
    implements _$NotificationPermissionStateCopyWith<$Res> {
  __$NotificationPermissionStateCopyWithImpl(this._self, this._then);

  final _NotificationPermissionState _self;
  final $Res Function(_NotificationPermissionState) _then;

/// Create a copy of NotificationPermissionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isPermanentlyDenied = null,Object? isGranted = null,Object? canScheduleExactAlarms = null,}) {
  return _then(_NotificationPermissionState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isPermanentlyDenied: null == isPermanentlyDenied ? _self.isPermanentlyDenied : isPermanentlyDenied // ignore: cast_nullable_to_non_nullable
as bool,isGranted: null == isGranted ? _self.isGranted : isGranted // ignore: cast_nullable_to_non_nullable
as bool,canScheduleExactAlarms: null == canScheduleExactAlarms ? _self.canScheduleExactAlarms : canScheduleExactAlarms // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
