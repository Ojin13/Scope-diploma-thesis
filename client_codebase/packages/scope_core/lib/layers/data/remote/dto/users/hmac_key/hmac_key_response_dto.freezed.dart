// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hmac_key_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HmacKeyResponseDto {

 String get hmacKey;
/// Create a copy of HmacKeyResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HmacKeyResponseDtoCopyWith<HmacKeyResponseDto> get copyWith => _$HmacKeyResponseDtoCopyWithImpl<HmacKeyResponseDto>(this as HmacKeyResponseDto, _$identity);

  /// Serializes this HmacKeyResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HmacKeyResponseDto&&(identical(other.hmacKey, hmacKey) || other.hmacKey == hmacKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hmacKey);

@override
String toString() {
  return 'HmacKeyResponseDto(hmacKey: $hmacKey)';
}


}

/// @nodoc
abstract mixin class $HmacKeyResponseDtoCopyWith<$Res>  {
  factory $HmacKeyResponseDtoCopyWith(HmacKeyResponseDto value, $Res Function(HmacKeyResponseDto) _then) = _$HmacKeyResponseDtoCopyWithImpl;
@useResult
$Res call({
 String hmacKey
});




}
/// @nodoc
class _$HmacKeyResponseDtoCopyWithImpl<$Res>
    implements $HmacKeyResponseDtoCopyWith<$Res> {
  _$HmacKeyResponseDtoCopyWithImpl(this._self, this._then);

  final HmacKeyResponseDto _self;
  final $Res Function(HmacKeyResponseDto) _then;

/// Create a copy of HmacKeyResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hmacKey = null,}) {
  return _then(_self.copyWith(
hmacKey: null == hmacKey ? _self.hmacKey : hmacKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HmacKeyResponseDto].
extension HmacKeyResponseDtoPatterns on HmacKeyResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HmacKeyResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HmacKeyResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HmacKeyResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _HmacKeyResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HmacKeyResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _HmacKeyResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String hmacKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HmacKeyResponseDto() when $default != null:
return $default(_that.hmacKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String hmacKey)  $default,) {final _that = this;
switch (_that) {
case _HmacKeyResponseDto():
return $default(_that.hmacKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String hmacKey)?  $default,) {final _that = this;
switch (_that) {
case _HmacKeyResponseDto() when $default != null:
return $default(_that.hmacKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HmacKeyResponseDto implements HmacKeyResponseDto {
  const _HmacKeyResponseDto({required this.hmacKey});
  factory _HmacKeyResponseDto.fromJson(Map<String, dynamic> json) => _$HmacKeyResponseDtoFromJson(json);

@override final  String hmacKey;

/// Create a copy of HmacKeyResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HmacKeyResponseDtoCopyWith<_HmacKeyResponseDto> get copyWith => __$HmacKeyResponseDtoCopyWithImpl<_HmacKeyResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HmacKeyResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HmacKeyResponseDto&&(identical(other.hmacKey, hmacKey) || other.hmacKey == hmacKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hmacKey);

@override
String toString() {
  return 'HmacKeyResponseDto(hmacKey: $hmacKey)';
}


}

/// @nodoc
abstract mixin class _$HmacKeyResponseDtoCopyWith<$Res> implements $HmacKeyResponseDtoCopyWith<$Res> {
  factory _$HmacKeyResponseDtoCopyWith(_HmacKeyResponseDto value, $Res Function(_HmacKeyResponseDto) _then) = __$HmacKeyResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String hmacKey
});




}
/// @nodoc
class __$HmacKeyResponseDtoCopyWithImpl<$Res>
    implements _$HmacKeyResponseDtoCopyWith<$Res> {
  __$HmacKeyResponseDtoCopyWithImpl(this._self, this._then);

  final _HmacKeyResponseDto _self;
  final $Res Function(_HmacKeyResponseDto) _then;

/// Create a copy of HmacKeyResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hmacKey = null,}) {
  return _then(_HmacKeyResponseDto(
hmacKey: null == hmacKey ? _self.hmacKey : hmacKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
