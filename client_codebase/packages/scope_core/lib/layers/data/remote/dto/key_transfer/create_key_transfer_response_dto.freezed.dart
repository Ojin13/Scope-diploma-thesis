// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_key_transfer_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateKeyTransferResponseDto {

 String get token; DateTime get expiresAt;
/// Create a copy of CreateKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateKeyTransferResponseDtoCopyWith<CreateKeyTransferResponseDto> get copyWith => _$CreateKeyTransferResponseDtoCopyWithImpl<CreateKeyTransferResponseDto>(this as CreateKeyTransferResponseDto, _$identity);

  /// Serializes this CreateKeyTransferResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateKeyTransferResponseDto&&(identical(other.token, token) || other.token == token)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,expiresAt);

@override
String toString() {
  return 'CreateKeyTransferResponseDto(token: $token, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $CreateKeyTransferResponseDtoCopyWith<$Res>  {
  factory $CreateKeyTransferResponseDtoCopyWith(CreateKeyTransferResponseDto value, $Res Function(CreateKeyTransferResponseDto) _then) = _$CreateKeyTransferResponseDtoCopyWithImpl;
@useResult
$Res call({
 String token, DateTime expiresAt
});




}
/// @nodoc
class _$CreateKeyTransferResponseDtoCopyWithImpl<$Res>
    implements $CreateKeyTransferResponseDtoCopyWith<$Res> {
  _$CreateKeyTransferResponseDtoCopyWithImpl(this._self, this._then);

  final CreateKeyTransferResponseDto _self;
  final $Res Function(CreateKeyTransferResponseDto) _then;

/// Create a copy of CreateKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? expiresAt = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateKeyTransferResponseDto].
extension CreateKeyTransferResponseDtoPatterns on CreateKeyTransferResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateKeyTransferResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateKeyTransferResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateKeyTransferResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateKeyTransferResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateKeyTransferResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateKeyTransferResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateKeyTransferResponseDto() when $default != null:
return $default(_that.token,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _CreateKeyTransferResponseDto():
return $default(_that.token,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _CreateKeyTransferResponseDto() when $default != null:
return $default(_that.token,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateKeyTransferResponseDto implements CreateKeyTransferResponseDto {
  const _CreateKeyTransferResponseDto({required this.token, required this.expiresAt});
  factory _CreateKeyTransferResponseDto.fromJson(Map<String, dynamic> json) => _$CreateKeyTransferResponseDtoFromJson(json);

@override final  String token;
@override final  DateTime expiresAt;

/// Create a copy of CreateKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateKeyTransferResponseDtoCopyWith<_CreateKeyTransferResponseDto> get copyWith => __$CreateKeyTransferResponseDtoCopyWithImpl<_CreateKeyTransferResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateKeyTransferResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateKeyTransferResponseDto&&(identical(other.token, token) || other.token == token)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,expiresAt);

@override
String toString() {
  return 'CreateKeyTransferResponseDto(token: $token, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$CreateKeyTransferResponseDtoCopyWith<$Res> implements $CreateKeyTransferResponseDtoCopyWith<$Res> {
  factory _$CreateKeyTransferResponseDtoCopyWith(_CreateKeyTransferResponseDto value, $Res Function(_CreateKeyTransferResponseDto) _then) = __$CreateKeyTransferResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String token, DateTime expiresAt
});




}
/// @nodoc
class __$CreateKeyTransferResponseDtoCopyWithImpl<$Res>
    implements _$CreateKeyTransferResponseDtoCopyWith<$Res> {
  __$CreateKeyTransferResponseDtoCopyWithImpl(this._self, this._then);

  final _CreateKeyTransferResponseDto _self;
  final $Res Function(_CreateKeyTransferResponseDto) _then;

/// Create a copy of CreateKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? expiresAt = null,}) {
  return _then(_CreateKeyTransferResponseDto(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
