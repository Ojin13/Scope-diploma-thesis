// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaderboardResponseDto {

 List<LeaderboardEntryDto> get entries; int get totalCount;
/// Create a copy of LeaderboardResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderboardResponseDtoCopyWith<LeaderboardResponseDto> get copyWith => _$LeaderboardResponseDtoCopyWithImpl<LeaderboardResponseDto>(this as LeaderboardResponseDto, _$identity);

  /// Serializes this LeaderboardResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardResponseDto&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entries),totalCount);

@override
String toString() {
  return 'LeaderboardResponseDto(entries: $entries, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class $LeaderboardResponseDtoCopyWith<$Res>  {
  factory $LeaderboardResponseDtoCopyWith(LeaderboardResponseDto value, $Res Function(LeaderboardResponseDto) _then) = _$LeaderboardResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<LeaderboardEntryDto> entries, int totalCount
});




}
/// @nodoc
class _$LeaderboardResponseDtoCopyWithImpl<$Res>
    implements $LeaderboardResponseDtoCopyWith<$Res> {
  _$LeaderboardResponseDtoCopyWithImpl(this._self, this._then);

  final LeaderboardResponseDto _self;
  final $Res Function(LeaderboardResponseDto) _then;

/// Create a copy of LeaderboardResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,Object? totalCount = null,}) {
  return _then(_self.copyWith(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<LeaderboardEntryDto>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaderboardResponseDto].
extension LeaderboardResponseDtoPatterns on LeaderboardResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderboardResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderboardResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderboardResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _LeaderboardResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderboardResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderboardResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LeaderboardEntryDto> entries,  int totalCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderboardResponseDto() when $default != null:
return $default(_that.entries,_that.totalCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LeaderboardEntryDto> entries,  int totalCount)  $default,) {final _that = this;
switch (_that) {
case _LeaderboardResponseDto():
return $default(_that.entries,_that.totalCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LeaderboardEntryDto> entries,  int totalCount)?  $default,) {final _that = this;
switch (_that) {
case _LeaderboardResponseDto() when $default != null:
return $default(_that.entries,_that.totalCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaderboardResponseDto implements LeaderboardResponseDto {
  const _LeaderboardResponseDto({required final  List<LeaderboardEntryDto> entries, required this.totalCount}): _entries = entries;
  factory _LeaderboardResponseDto.fromJson(Map<String, dynamic> json) => _$LeaderboardResponseDtoFromJson(json);

 final  List<LeaderboardEntryDto> _entries;
@override List<LeaderboardEntryDto> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override final  int totalCount;

/// Create a copy of LeaderboardResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderboardResponseDtoCopyWith<_LeaderboardResponseDto> get copyWith => __$LeaderboardResponseDtoCopyWithImpl<_LeaderboardResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaderboardResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderboardResponseDto&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries),totalCount);

@override
String toString() {
  return 'LeaderboardResponseDto(entries: $entries, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class _$LeaderboardResponseDtoCopyWith<$Res> implements $LeaderboardResponseDtoCopyWith<$Res> {
  factory _$LeaderboardResponseDtoCopyWith(_LeaderboardResponseDto value, $Res Function(_LeaderboardResponseDto) _then) = __$LeaderboardResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<LeaderboardEntryDto> entries, int totalCount
});




}
/// @nodoc
class __$LeaderboardResponseDtoCopyWithImpl<$Res>
    implements _$LeaderboardResponseDtoCopyWith<$Res> {
  __$LeaderboardResponseDtoCopyWithImpl(this._self, this._then);

  final _LeaderboardResponseDto _self;
  final $Res Function(_LeaderboardResponseDto) _then;

/// Create a copy of LeaderboardResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? totalCount = null,}) {
  return _then(_LeaderboardResponseDto(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<LeaderboardEntryDto>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
