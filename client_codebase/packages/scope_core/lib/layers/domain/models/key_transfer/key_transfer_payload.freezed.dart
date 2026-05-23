// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'key_transfer_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KeyTransferPayload {

// Payload format version.
// ignore: invalid_annotation_target
@JsonKey(name: 'v') int get version;// Server-tracked token for one-time validation.
// ignore: invalid_annotation_target
@JsonKey(name: 't') String get token;// PBKDF2 salt, base64.
// ignore: invalid_annotation_target
@JsonKey(name: 's') String get salt;// Main encryption key wrapped by the PIN-derived key, base64.
// ignore: invalid_annotation_target
@JsonKey(name: 'k') String get encryptedKey;
/// Create a copy of KeyTransferPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyTransferPayloadCopyWith<KeyTransferPayload> get copyWith => _$KeyTransferPayloadCopyWithImpl<KeyTransferPayload>(this as KeyTransferPayload, _$identity);

  /// Serializes this KeyTransferPayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyTransferPayload&&(identical(other.version, version) || other.version == version)&&(identical(other.token, token) || other.token == token)&&(identical(other.salt, salt) || other.salt == salt)&&(identical(other.encryptedKey, encryptedKey) || other.encryptedKey == encryptedKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,token,salt,encryptedKey);

@override
String toString() {
  return 'KeyTransferPayload(version: $version, token: $token, salt: $salt, encryptedKey: $encryptedKey)';
}


}

/// @nodoc
abstract mixin class $KeyTransferPayloadCopyWith<$Res>  {
  factory $KeyTransferPayloadCopyWith(KeyTransferPayload value, $Res Function(KeyTransferPayload) _then) = _$KeyTransferPayloadCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'v') int version,@JsonKey(name: 't') String token,@JsonKey(name: 's') String salt,@JsonKey(name: 'k') String encryptedKey
});




}
/// @nodoc
class _$KeyTransferPayloadCopyWithImpl<$Res>
    implements $KeyTransferPayloadCopyWith<$Res> {
  _$KeyTransferPayloadCopyWithImpl(this._self, this._then);

  final KeyTransferPayload _self;
  final $Res Function(KeyTransferPayload) _then;

/// Create a copy of KeyTransferPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? token = null,Object? salt = null,Object? encryptedKey = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,salt: null == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as String,encryptedKey: null == encryptedKey ? _self.encryptedKey : encryptedKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [KeyTransferPayload].
extension KeyTransferPayloadPatterns on KeyTransferPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeyTransferPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeyTransferPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyTransferPayload value)  $default,){
final _that = this;
switch (_that) {
case _KeyTransferPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyTransferPayload value)?  $default,){
final _that = this;
switch (_that) {
case _KeyTransferPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'v')  int version, @JsonKey(name: 't')  String token, @JsonKey(name: 's')  String salt, @JsonKey(name: 'k')  String encryptedKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeyTransferPayload() when $default != null:
return $default(_that.version,_that.token,_that.salt,_that.encryptedKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'v')  int version, @JsonKey(name: 't')  String token, @JsonKey(name: 's')  String salt, @JsonKey(name: 'k')  String encryptedKey)  $default,) {final _that = this;
switch (_that) {
case _KeyTransferPayload():
return $default(_that.version,_that.token,_that.salt,_that.encryptedKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'v')  int version, @JsonKey(name: 't')  String token, @JsonKey(name: 's')  String salt, @JsonKey(name: 'k')  String encryptedKey)?  $default,) {final _that = this;
switch (_that) {
case _KeyTransferPayload() when $default != null:
return $default(_that.version,_that.token,_that.salt,_that.encryptedKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KeyTransferPayload implements KeyTransferPayload {
  const _KeyTransferPayload({@JsonKey(name: 'v') required this.version, @JsonKey(name: 't') required this.token, @JsonKey(name: 's') required this.salt, @JsonKey(name: 'k') required this.encryptedKey});
  factory _KeyTransferPayload.fromJson(Map<String, dynamic> json) => _$KeyTransferPayloadFromJson(json);

// Payload format version.
// ignore: invalid_annotation_target
@override@JsonKey(name: 'v') final  int version;
// Server-tracked token for one-time validation.
// ignore: invalid_annotation_target
@override@JsonKey(name: 't') final  String token;
// PBKDF2 salt, base64.
// ignore: invalid_annotation_target
@override@JsonKey(name: 's') final  String salt;
// Main encryption key wrapped by the PIN-derived key, base64.
// ignore: invalid_annotation_target
@override@JsonKey(name: 'k') final  String encryptedKey;

/// Create a copy of KeyTransferPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeyTransferPayloadCopyWith<_KeyTransferPayload> get copyWith => __$KeyTransferPayloadCopyWithImpl<_KeyTransferPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KeyTransferPayloadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeyTransferPayload&&(identical(other.version, version) || other.version == version)&&(identical(other.token, token) || other.token == token)&&(identical(other.salt, salt) || other.salt == salt)&&(identical(other.encryptedKey, encryptedKey) || other.encryptedKey == encryptedKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,token,salt,encryptedKey);

@override
String toString() {
  return 'KeyTransferPayload(version: $version, token: $token, salt: $salt, encryptedKey: $encryptedKey)';
}


}

/// @nodoc
abstract mixin class _$KeyTransferPayloadCopyWith<$Res> implements $KeyTransferPayloadCopyWith<$Res> {
  factory _$KeyTransferPayloadCopyWith(_KeyTransferPayload value, $Res Function(_KeyTransferPayload) _then) = __$KeyTransferPayloadCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'v') int version,@JsonKey(name: 't') String token,@JsonKey(name: 's') String salt,@JsonKey(name: 'k') String encryptedKey
});




}
/// @nodoc
class __$KeyTransferPayloadCopyWithImpl<$Res>
    implements _$KeyTransferPayloadCopyWith<$Res> {
  __$KeyTransferPayloadCopyWithImpl(this._self, this._then);

  final _KeyTransferPayload _self;
  final $Res Function(_KeyTransferPayload) _then;

/// Create a copy of KeyTransferPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? token = null,Object? salt = null,Object? encryptedKey = null,}) {
  return _then(_KeyTransferPayload(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,salt: null == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as String,encryptedKey: null == encryptedKey ? _self.encryptedKey : encryptedKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
