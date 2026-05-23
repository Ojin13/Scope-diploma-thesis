// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_rank_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserRankState {

 UserRankStatus get status; int? get rank; int? get totalPlayers;
/// Create a copy of UserRankState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserRankStateCopyWith<UserRankState> get copyWith => _$UserRankStateCopyWithImpl<UserRankState>(this as UserRankState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserRankState&&(identical(other.status, status) || other.status == status)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.totalPlayers, totalPlayers) || other.totalPlayers == totalPlayers));
}


@override
int get hashCode => Object.hash(runtimeType,status,rank,totalPlayers);

@override
String toString() {
  return 'UserRankState(status: $status, rank: $rank, totalPlayers: $totalPlayers)';
}


}

/// @nodoc
abstract mixin class $UserRankStateCopyWith<$Res>  {
  factory $UserRankStateCopyWith(UserRankState value, $Res Function(UserRankState) _then) = _$UserRankStateCopyWithImpl;
@useResult
$Res call({
 UserRankStatus status, int? rank, int? totalPlayers
});




}
/// @nodoc
class _$UserRankStateCopyWithImpl<$Res>
    implements $UserRankStateCopyWith<$Res> {
  _$UserRankStateCopyWithImpl(this._self, this._then);

  final UserRankState _self;
  final $Res Function(UserRankState) _then;

/// Create a copy of UserRankState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? rank = freezed,Object? totalPlayers = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UserRankStatus,rank: freezed == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int?,totalPlayers: freezed == totalPlayers ? _self.totalPlayers : totalPlayers // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserRankState].
extension UserRankStatePatterns on UserRankState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserRankState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserRankState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserRankState value)  $default,){
final _that = this;
switch (_that) {
case _UserRankState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserRankState value)?  $default,){
final _that = this;
switch (_that) {
case _UserRankState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserRankStatus status,  int? rank,  int? totalPlayers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserRankState() when $default != null:
return $default(_that.status,_that.rank,_that.totalPlayers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserRankStatus status,  int? rank,  int? totalPlayers)  $default,) {final _that = this;
switch (_that) {
case _UserRankState():
return $default(_that.status,_that.rank,_that.totalPlayers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserRankStatus status,  int? rank,  int? totalPlayers)?  $default,) {final _that = this;
switch (_that) {
case _UserRankState() when $default != null:
return $default(_that.status,_that.rank,_that.totalPlayers);case _:
  return null;

}
}

}

/// @nodoc


class _UserRankState implements UserRankState {
  const _UserRankState({this.status = UserRankStatus.initial, this.rank, this.totalPlayers});
  

@override@JsonKey() final  UserRankStatus status;
@override final  int? rank;
@override final  int? totalPlayers;

/// Create a copy of UserRankState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserRankStateCopyWith<_UserRankState> get copyWith => __$UserRankStateCopyWithImpl<_UserRankState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserRankState&&(identical(other.status, status) || other.status == status)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.totalPlayers, totalPlayers) || other.totalPlayers == totalPlayers));
}


@override
int get hashCode => Object.hash(runtimeType,status,rank,totalPlayers);

@override
String toString() {
  return 'UserRankState(status: $status, rank: $rank, totalPlayers: $totalPlayers)';
}


}

/// @nodoc
abstract mixin class _$UserRankStateCopyWith<$Res> implements $UserRankStateCopyWith<$Res> {
  factory _$UserRankStateCopyWith(_UserRankState value, $Res Function(_UserRankState) _then) = __$UserRankStateCopyWithImpl;
@override @useResult
$Res call({
 UserRankStatus status, int? rank, int? totalPlayers
});




}
/// @nodoc
class __$UserRankStateCopyWithImpl<$Res>
    implements _$UserRankStateCopyWith<$Res> {
  __$UserRankStateCopyWithImpl(this._self, this._then);

  final _UserRankState _self;
  final $Res Function(_UserRankState) _then;

/// Create a copy of UserRankState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? rank = freezed,Object? totalPlayers = freezed,}) {
  return _then(_UserRankState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UserRankStatus,rank: freezed == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int?,totalPlayers: freezed == totalPlayers ? _self.totalPlayers : totalPlayers // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
