// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'publish_habit_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublishHabitResponseDto {

 String get premadeHabitId;
/// Create a copy of PublishHabitResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublishHabitResponseDtoCopyWith<PublishHabitResponseDto> get copyWith => _$PublishHabitResponseDtoCopyWithImpl<PublishHabitResponseDto>(this as PublishHabitResponseDto, _$identity);

  /// Serializes this PublishHabitResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishHabitResponseDto&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,premadeHabitId);

@override
String toString() {
  return 'PublishHabitResponseDto(premadeHabitId: $premadeHabitId)';
}


}

/// @nodoc
abstract mixin class $PublishHabitResponseDtoCopyWith<$Res>  {
  factory $PublishHabitResponseDtoCopyWith(PublishHabitResponseDto value, $Res Function(PublishHabitResponseDto) _then) = _$PublishHabitResponseDtoCopyWithImpl;
@useResult
$Res call({
 String premadeHabitId
});




}
/// @nodoc
class _$PublishHabitResponseDtoCopyWithImpl<$Res>
    implements $PublishHabitResponseDtoCopyWith<$Res> {
  _$PublishHabitResponseDtoCopyWithImpl(this._self, this._then);

  final PublishHabitResponseDto _self;
  final $Res Function(PublishHabitResponseDto) _then;

/// Create a copy of PublishHabitResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? premadeHabitId = null,}) {
  return _then(_self.copyWith(
premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PublishHabitResponseDto].
extension PublishHabitResponseDtoPatterns on PublishHabitResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublishHabitResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublishHabitResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublishHabitResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _PublishHabitResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublishHabitResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _PublishHabitResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String premadeHabitId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublishHabitResponseDto() when $default != null:
return $default(_that.premadeHabitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String premadeHabitId)  $default,) {final _that = this;
switch (_that) {
case _PublishHabitResponseDto():
return $default(_that.premadeHabitId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String premadeHabitId)?  $default,) {final _that = this;
switch (_that) {
case _PublishHabitResponseDto() when $default != null:
return $default(_that.premadeHabitId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PublishHabitResponseDto implements PublishHabitResponseDto {
  const _PublishHabitResponseDto({required this.premadeHabitId});
  factory _PublishHabitResponseDto.fromJson(Map<String, dynamic> json) => _$PublishHabitResponseDtoFromJson(json);

@override final  String premadeHabitId;

/// Create a copy of PublishHabitResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublishHabitResponseDtoCopyWith<_PublishHabitResponseDto> get copyWith => __$PublishHabitResponseDtoCopyWithImpl<_PublishHabitResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublishHabitResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishHabitResponseDto&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,premadeHabitId);

@override
String toString() {
  return 'PublishHabitResponseDto(premadeHabitId: $premadeHabitId)';
}


}

/// @nodoc
abstract mixin class _$PublishHabitResponseDtoCopyWith<$Res> implements $PublishHabitResponseDtoCopyWith<$Res> {
  factory _$PublishHabitResponseDtoCopyWith(_PublishHabitResponseDto value, $Res Function(_PublishHabitResponseDto) _then) = __$PublishHabitResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String premadeHabitId
});




}
/// @nodoc
class __$PublishHabitResponseDtoCopyWithImpl<$Res>
    implements _$PublishHabitResponseDtoCopyWith<$Res> {
  __$PublishHabitResponseDtoCopyWithImpl(this._self, this._then);

  final _PublishHabitResponseDto _self;
  final $Res Function(_PublishHabitResponseDto) _then;

/// Create a copy of PublishHabitResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? premadeHabitId = null,}) {
  return _then(_PublishHabitResponseDto(
premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
