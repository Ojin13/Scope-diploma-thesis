// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'validate_key_transfer_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ValidateKeyTransferResponseDto {

 bool get valid;// Null when valid is true.
 KeyTransferReason? get reason; DateTime? get expiresAt;
/// Create a copy of ValidateKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidateKeyTransferResponseDtoCopyWith<ValidateKeyTransferResponseDto> get copyWith => _$ValidateKeyTransferResponseDtoCopyWithImpl<ValidateKeyTransferResponseDto>(this as ValidateKeyTransferResponseDto, _$identity);

  /// Serializes this ValidateKeyTransferResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidateKeyTransferResponseDto&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,valid,reason,expiresAt);

@override
String toString() {
  return 'ValidateKeyTransferResponseDto(valid: $valid, reason: $reason, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $ValidateKeyTransferResponseDtoCopyWith<$Res>  {
  factory $ValidateKeyTransferResponseDtoCopyWith(ValidateKeyTransferResponseDto value, $Res Function(ValidateKeyTransferResponseDto) _then) = _$ValidateKeyTransferResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool valid, KeyTransferReason? reason, DateTime? expiresAt
});




}
/// @nodoc
class _$ValidateKeyTransferResponseDtoCopyWithImpl<$Res>
    implements $ValidateKeyTransferResponseDtoCopyWith<$Res> {
  _$ValidateKeyTransferResponseDtoCopyWithImpl(this._self, this._then);

  final ValidateKeyTransferResponseDto _self;
  final $Res Function(ValidateKeyTransferResponseDto) _then;

/// Create a copy of ValidateKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? valid = null,Object? reason = freezed,Object? expiresAt = freezed,}) {
  return _then(_self.copyWith(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as KeyTransferReason?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ValidateKeyTransferResponseDto].
extension ValidateKeyTransferResponseDtoPatterns on ValidateKeyTransferResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValidateKeyTransferResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValidateKeyTransferResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValidateKeyTransferResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ValidateKeyTransferResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValidateKeyTransferResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ValidateKeyTransferResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool valid,  KeyTransferReason? reason,  DateTime? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValidateKeyTransferResponseDto() when $default != null:
return $default(_that.valid,_that.reason,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool valid,  KeyTransferReason? reason,  DateTime? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _ValidateKeyTransferResponseDto():
return $default(_that.valid,_that.reason,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool valid,  KeyTransferReason? reason,  DateTime? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _ValidateKeyTransferResponseDto() when $default != null:
return $default(_that.valid,_that.reason,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ValidateKeyTransferResponseDto implements ValidateKeyTransferResponseDto {
  const _ValidateKeyTransferResponseDto({required this.valid, this.reason, this.expiresAt});
  factory _ValidateKeyTransferResponseDto.fromJson(Map<String, dynamic> json) => _$ValidateKeyTransferResponseDtoFromJson(json);

@override final  bool valid;
// Null when valid is true.
@override final  KeyTransferReason? reason;
@override final  DateTime? expiresAt;

/// Create a copy of ValidateKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValidateKeyTransferResponseDtoCopyWith<_ValidateKeyTransferResponseDto> get copyWith => __$ValidateKeyTransferResponseDtoCopyWithImpl<_ValidateKeyTransferResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ValidateKeyTransferResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValidateKeyTransferResponseDto&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,valid,reason,expiresAt);

@override
String toString() {
  return 'ValidateKeyTransferResponseDto(valid: $valid, reason: $reason, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$ValidateKeyTransferResponseDtoCopyWith<$Res> implements $ValidateKeyTransferResponseDtoCopyWith<$Res> {
  factory _$ValidateKeyTransferResponseDtoCopyWith(_ValidateKeyTransferResponseDto value, $Res Function(_ValidateKeyTransferResponseDto) _then) = __$ValidateKeyTransferResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool valid, KeyTransferReason? reason, DateTime? expiresAt
});




}
/// @nodoc
class __$ValidateKeyTransferResponseDtoCopyWithImpl<$Res>
    implements _$ValidateKeyTransferResponseDtoCopyWith<$Res> {
  __$ValidateKeyTransferResponseDtoCopyWithImpl(this._self, this._then);

  final _ValidateKeyTransferResponseDto _self;
  final $Res Function(_ValidateKeyTransferResponseDto) _then;

/// Create a copy of ValidateKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? valid = null,Object? reason = freezed,Object? expiresAt = freezed,}) {
  return _then(_ValidateKeyTransferResponseDto(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as KeyTransferReason?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
