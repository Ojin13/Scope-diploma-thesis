// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'early_unlock_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EarlyUnlockState {

// keyed by premade goal id since the Goal entity may not exist yet
 Map<String, EarlyUnlockInfo> get unlockInfoByGoalId;
/// Create a copy of EarlyUnlockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EarlyUnlockStateCopyWith<EarlyUnlockState> get copyWith => _$EarlyUnlockStateCopyWithImpl<EarlyUnlockState>(this as EarlyUnlockState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EarlyUnlockState&&const DeepCollectionEquality().equals(other.unlockInfoByGoalId, unlockInfoByGoalId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(unlockInfoByGoalId));

@override
String toString() {
  return 'EarlyUnlockState(unlockInfoByGoalId: $unlockInfoByGoalId)';
}


}

/// @nodoc
abstract mixin class $EarlyUnlockStateCopyWith<$Res>  {
  factory $EarlyUnlockStateCopyWith(EarlyUnlockState value, $Res Function(EarlyUnlockState) _then) = _$EarlyUnlockStateCopyWithImpl;
@useResult
$Res call({
 Map<String, EarlyUnlockInfo> unlockInfoByGoalId
});




}
/// @nodoc
class _$EarlyUnlockStateCopyWithImpl<$Res>
    implements $EarlyUnlockStateCopyWith<$Res> {
  _$EarlyUnlockStateCopyWithImpl(this._self, this._then);

  final EarlyUnlockState _self;
  final $Res Function(EarlyUnlockState) _then;

/// Create a copy of EarlyUnlockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unlockInfoByGoalId = null,}) {
  return _then(_self.copyWith(
unlockInfoByGoalId: null == unlockInfoByGoalId ? _self.unlockInfoByGoalId : unlockInfoByGoalId // ignore: cast_nullable_to_non_nullable
as Map<String, EarlyUnlockInfo>,
  ));
}

}


/// Adds pattern-matching-related methods to [EarlyUnlockState].
extension EarlyUnlockStatePatterns on EarlyUnlockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EarlyUnlockState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EarlyUnlockState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EarlyUnlockState value)  $default,){
final _that = this;
switch (_that) {
case _EarlyUnlockState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EarlyUnlockState value)?  $default,){
final _that = this;
switch (_that) {
case _EarlyUnlockState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, EarlyUnlockInfo> unlockInfoByGoalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EarlyUnlockState() when $default != null:
return $default(_that.unlockInfoByGoalId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, EarlyUnlockInfo> unlockInfoByGoalId)  $default,) {final _that = this;
switch (_that) {
case _EarlyUnlockState():
return $default(_that.unlockInfoByGoalId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, EarlyUnlockInfo> unlockInfoByGoalId)?  $default,) {final _that = this;
switch (_that) {
case _EarlyUnlockState() when $default != null:
return $default(_that.unlockInfoByGoalId);case _:
  return null;

}
}

}

/// @nodoc


class _EarlyUnlockState implements EarlyUnlockState {
  const _EarlyUnlockState({final  Map<String, EarlyUnlockInfo> unlockInfoByGoalId = const {}}): _unlockInfoByGoalId = unlockInfoByGoalId;
  

// keyed by premade goal id since the Goal entity may not exist yet
 final  Map<String, EarlyUnlockInfo> _unlockInfoByGoalId;
// keyed by premade goal id since the Goal entity may not exist yet
@override@JsonKey() Map<String, EarlyUnlockInfo> get unlockInfoByGoalId {
  if (_unlockInfoByGoalId is EqualUnmodifiableMapView) return _unlockInfoByGoalId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_unlockInfoByGoalId);
}


/// Create a copy of EarlyUnlockState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EarlyUnlockStateCopyWith<_EarlyUnlockState> get copyWith => __$EarlyUnlockStateCopyWithImpl<_EarlyUnlockState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EarlyUnlockState&&const DeepCollectionEquality().equals(other._unlockInfoByGoalId, _unlockInfoByGoalId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_unlockInfoByGoalId));

@override
String toString() {
  return 'EarlyUnlockState(unlockInfoByGoalId: $unlockInfoByGoalId)';
}


}

/// @nodoc
abstract mixin class _$EarlyUnlockStateCopyWith<$Res> implements $EarlyUnlockStateCopyWith<$Res> {
  factory _$EarlyUnlockStateCopyWith(_EarlyUnlockState value, $Res Function(_EarlyUnlockState) _then) = __$EarlyUnlockStateCopyWithImpl;
@override @useResult
$Res call({
 Map<String, EarlyUnlockInfo> unlockInfoByGoalId
});




}
/// @nodoc
class __$EarlyUnlockStateCopyWithImpl<$Res>
    implements _$EarlyUnlockStateCopyWith<$Res> {
  __$EarlyUnlockStateCopyWithImpl(this._self, this._then);

  final _EarlyUnlockState _self;
  final $Res Function(_EarlyUnlockState) _then;

/// Create a copy of EarlyUnlockState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unlockInfoByGoalId = null,}) {
  return _then(_EarlyUnlockState(
unlockInfoByGoalId: null == unlockInfoByGoalId ? _self._unlockInfoByGoalId : unlockInfoByGoalId // ignore: cast_nullable_to_non_nullable
as Map<String, EarlyUnlockInfo>,
  ));
}


}

// dart format on
