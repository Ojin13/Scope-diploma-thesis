// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_user_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateUserResponseDto {

 String get userId;
/// Create a copy of CreateUserResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateUserResponseDtoCopyWith<CreateUserResponseDto> get copyWith => _$CreateUserResponseDtoCopyWithImpl<CreateUserResponseDto>(this as CreateUserResponseDto, _$identity);

  /// Serializes this CreateUserResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateUserResponseDto&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'CreateUserResponseDto(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $CreateUserResponseDtoCopyWith<$Res>  {
  factory $CreateUserResponseDtoCopyWith(CreateUserResponseDto value, $Res Function(CreateUserResponseDto) _then) = _$CreateUserResponseDtoCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class _$CreateUserResponseDtoCopyWithImpl<$Res>
    implements $CreateUserResponseDtoCopyWith<$Res> {
  _$CreateUserResponseDtoCopyWithImpl(this._self, this._then);

  final CreateUserResponseDto _self;
  final $Res Function(CreateUserResponseDto) _then;

/// Create a copy of CreateUserResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateUserResponseDto].
extension CreateUserResponseDtoPatterns on CreateUserResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateUserResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateUserResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateUserResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateUserResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateUserResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateUserResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateUserResponseDto() when $default != null:
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId)  $default,) {final _that = this;
switch (_that) {
case _CreateUserResponseDto():
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId)?  $default,) {final _that = this;
switch (_that) {
case _CreateUserResponseDto() when $default != null:
return $default(_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateUserResponseDto implements CreateUserResponseDto {
  const _CreateUserResponseDto({required this.userId});
  factory _CreateUserResponseDto.fromJson(Map<String, dynamic> json) => _$CreateUserResponseDtoFromJson(json);

@override final  String userId;

/// Create a copy of CreateUserResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateUserResponseDtoCopyWith<_CreateUserResponseDto> get copyWith => __$CreateUserResponseDtoCopyWithImpl<_CreateUserResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateUserResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateUserResponseDto&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'CreateUserResponseDto(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$CreateUserResponseDtoCopyWith<$Res> implements $CreateUserResponseDtoCopyWith<$Res> {
  factory _$CreateUserResponseDtoCopyWith(_CreateUserResponseDto value, $Res Function(_CreateUserResponseDto) _then) = __$CreateUserResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$CreateUserResponseDtoCopyWithImpl<$Res>
    implements _$CreateUserResponseDtoCopyWith<$Res> {
  __$CreateUserResponseDtoCopyWithImpl(this._self, this._then);

  final _CreateUserResponseDto _self;
  final $Res Function(_CreateUserResponseDto) _then;

/// Create a copy of CreateUserResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_CreateUserResponseDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
