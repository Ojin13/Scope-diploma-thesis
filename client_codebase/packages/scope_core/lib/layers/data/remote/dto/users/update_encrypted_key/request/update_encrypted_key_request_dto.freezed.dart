// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_encrypted_key_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateEncryptedKeyRequestDto {

 String get encryptedEncryptionKey;
/// Create a copy of UpdateEncryptedKeyRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateEncryptedKeyRequestDtoCopyWith<UpdateEncryptedKeyRequestDto> get copyWith => _$UpdateEncryptedKeyRequestDtoCopyWithImpl<UpdateEncryptedKeyRequestDto>(this as UpdateEncryptedKeyRequestDto, _$identity);

  /// Serializes this UpdateEncryptedKeyRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateEncryptedKeyRequestDto&&(identical(other.encryptedEncryptionKey, encryptedEncryptionKey) || other.encryptedEncryptionKey == encryptedEncryptionKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,encryptedEncryptionKey);

@override
String toString() {
  return 'UpdateEncryptedKeyRequestDto(encryptedEncryptionKey: $encryptedEncryptionKey)';
}


}

/// @nodoc
abstract mixin class $UpdateEncryptedKeyRequestDtoCopyWith<$Res>  {
  factory $UpdateEncryptedKeyRequestDtoCopyWith(UpdateEncryptedKeyRequestDto value, $Res Function(UpdateEncryptedKeyRequestDto) _then) = _$UpdateEncryptedKeyRequestDtoCopyWithImpl;
@useResult
$Res call({
 String encryptedEncryptionKey
});




}
/// @nodoc
class _$UpdateEncryptedKeyRequestDtoCopyWithImpl<$Res>
    implements $UpdateEncryptedKeyRequestDtoCopyWith<$Res> {
  _$UpdateEncryptedKeyRequestDtoCopyWithImpl(this._self, this._then);

  final UpdateEncryptedKeyRequestDto _self;
  final $Res Function(UpdateEncryptedKeyRequestDto) _then;

/// Create a copy of UpdateEncryptedKeyRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? encryptedEncryptionKey = null,}) {
  return _then(_self.copyWith(
encryptedEncryptionKey: null == encryptedEncryptionKey ? _self.encryptedEncryptionKey : encryptedEncryptionKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateEncryptedKeyRequestDto].
extension UpdateEncryptedKeyRequestDtoPatterns on UpdateEncryptedKeyRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateEncryptedKeyRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateEncryptedKeyRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateEncryptedKeyRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _UpdateEncryptedKeyRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateEncryptedKeyRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateEncryptedKeyRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String encryptedEncryptionKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateEncryptedKeyRequestDto() when $default != null:
return $default(_that.encryptedEncryptionKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String encryptedEncryptionKey)  $default,) {final _that = this;
switch (_that) {
case _UpdateEncryptedKeyRequestDto():
return $default(_that.encryptedEncryptionKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String encryptedEncryptionKey)?  $default,) {final _that = this;
switch (_that) {
case _UpdateEncryptedKeyRequestDto() when $default != null:
return $default(_that.encryptedEncryptionKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateEncryptedKeyRequestDto implements UpdateEncryptedKeyRequestDto {
  const _UpdateEncryptedKeyRequestDto({required this.encryptedEncryptionKey});
  factory _UpdateEncryptedKeyRequestDto.fromJson(Map<String, dynamic> json) => _$UpdateEncryptedKeyRequestDtoFromJson(json);

@override final  String encryptedEncryptionKey;

/// Create a copy of UpdateEncryptedKeyRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateEncryptedKeyRequestDtoCopyWith<_UpdateEncryptedKeyRequestDto> get copyWith => __$UpdateEncryptedKeyRequestDtoCopyWithImpl<_UpdateEncryptedKeyRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateEncryptedKeyRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateEncryptedKeyRequestDto&&(identical(other.encryptedEncryptionKey, encryptedEncryptionKey) || other.encryptedEncryptionKey == encryptedEncryptionKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,encryptedEncryptionKey);

@override
String toString() {
  return 'UpdateEncryptedKeyRequestDto(encryptedEncryptionKey: $encryptedEncryptionKey)';
}


}

/// @nodoc
abstract mixin class _$UpdateEncryptedKeyRequestDtoCopyWith<$Res> implements $UpdateEncryptedKeyRequestDtoCopyWith<$Res> {
  factory _$UpdateEncryptedKeyRequestDtoCopyWith(_UpdateEncryptedKeyRequestDto value, $Res Function(_UpdateEncryptedKeyRequestDto) _then) = __$UpdateEncryptedKeyRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String encryptedEncryptionKey
});




}
/// @nodoc
class __$UpdateEncryptedKeyRequestDtoCopyWithImpl<$Res>
    implements _$UpdateEncryptedKeyRequestDtoCopyWith<$Res> {
  __$UpdateEncryptedKeyRequestDtoCopyWithImpl(this._self, this._then);

  final _UpdateEncryptedKeyRequestDto _self;
  final $Res Function(_UpdateEncryptedKeyRequestDto) _then;

/// Create a copy of UpdateEncryptedKeyRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? encryptedEncryptionKey = null,}) {
  return _then(_UpdateEncryptedKeyRequestDto(
encryptedEncryptionKey: null == encryptedEncryptionKey ? _self.encryptedEncryptionKey : encryptedEncryptionKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
