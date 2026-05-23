// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_my_rank_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaderboardMyRankResponseDto {

 int get rank; int get totalPlayers;
/// Create a copy of LeaderboardMyRankResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderboardMyRankResponseDtoCopyWith<LeaderboardMyRankResponseDto> get copyWith => _$LeaderboardMyRankResponseDtoCopyWithImpl<LeaderboardMyRankResponseDto>(this as LeaderboardMyRankResponseDto, _$identity);

  /// Serializes this LeaderboardMyRankResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardMyRankResponseDto&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.totalPlayers, totalPlayers) || other.totalPlayers == totalPlayers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,totalPlayers);

@override
String toString() {
  return 'LeaderboardMyRankResponseDto(rank: $rank, totalPlayers: $totalPlayers)';
}


}

/// @nodoc
abstract mixin class $LeaderboardMyRankResponseDtoCopyWith<$Res>  {
  factory $LeaderboardMyRankResponseDtoCopyWith(LeaderboardMyRankResponseDto value, $Res Function(LeaderboardMyRankResponseDto) _then) = _$LeaderboardMyRankResponseDtoCopyWithImpl;
@useResult
$Res call({
 int rank, int totalPlayers
});




}
/// @nodoc
class _$LeaderboardMyRankResponseDtoCopyWithImpl<$Res>
    implements $LeaderboardMyRankResponseDtoCopyWith<$Res> {
  _$LeaderboardMyRankResponseDtoCopyWithImpl(this._self, this._then);

  final LeaderboardMyRankResponseDto _self;
  final $Res Function(LeaderboardMyRankResponseDto) _then;

/// Create a copy of LeaderboardMyRankResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? totalPlayers = null,}) {
  return _then(_self.copyWith(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,totalPlayers: null == totalPlayers ? _self.totalPlayers : totalPlayers // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaderboardMyRankResponseDto].
extension LeaderboardMyRankResponseDtoPatterns on LeaderboardMyRankResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderboardMyRankResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderboardMyRankResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderboardMyRankResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _LeaderboardMyRankResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderboardMyRankResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderboardMyRankResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rank,  int totalPlayers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderboardMyRankResponseDto() when $default != null:
return $default(_that.rank,_that.totalPlayers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rank,  int totalPlayers)  $default,) {final _that = this;
switch (_that) {
case _LeaderboardMyRankResponseDto():
return $default(_that.rank,_that.totalPlayers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rank,  int totalPlayers)?  $default,) {final _that = this;
switch (_that) {
case _LeaderboardMyRankResponseDto() when $default != null:
return $default(_that.rank,_that.totalPlayers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaderboardMyRankResponseDto implements LeaderboardMyRankResponseDto {
  const _LeaderboardMyRankResponseDto({required this.rank, required this.totalPlayers});
  factory _LeaderboardMyRankResponseDto.fromJson(Map<String, dynamic> json) => _$LeaderboardMyRankResponseDtoFromJson(json);

@override final  int rank;
@override final  int totalPlayers;

/// Create a copy of LeaderboardMyRankResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderboardMyRankResponseDtoCopyWith<_LeaderboardMyRankResponseDto> get copyWith => __$LeaderboardMyRankResponseDtoCopyWithImpl<_LeaderboardMyRankResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaderboardMyRankResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderboardMyRankResponseDto&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.totalPlayers, totalPlayers) || other.totalPlayers == totalPlayers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,totalPlayers);

@override
String toString() {
  return 'LeaderboardMyRankResponseDto(rank: $rank, totalPlayers: $totalPlayers)';
}


}

/// @nodoc
abstract mixin class _$LeaderboardMyRankResponseDtoCopyWith<$Res> implements $LeaderboardMyRankResponseDtoCopyWith<$Res> {
  factory _$LeaderboardMyRankResponseDtoCopyWith(_LeaderboardMyRankResponseDto value, $Res Function(_LeaderboardMyRankResponseDto) _then) = __$LeaderboardMyRankResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 int rank, int totalPlayers
});




}
/// @nodoc
class __$LeaderboardMyRankResponseDtoCopyWithImpl<$Res>
    implements _$LeaderboardMyRankResponseDtoCopyWith<$Res> {
  __$LeaderboardMyRankResponseDtoCopyWithImpl(this._self, this._then);

  final _LeaderboardMyRankResponseDto _self;
  final $Res Function(_LeaderboardMyRankResponseDto) _then;

/// Create a copy of LeaderboardMyRankResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? totalPlayers = null,}) {
  return _then(_LeaderboardMyRankResponseDto(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,totalPlayers: null == totalPlayers ? _self.totalPlayers : totalPlayers // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
