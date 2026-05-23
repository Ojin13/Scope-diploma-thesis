// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_key_transfer_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CompleteKeyTransferResponseDto {

 bool get success;
/// Create a copy of CompleteKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompleteKeyTransferResponseDtoCopyWith<CompleteKeyTransferResponseDto> get copyWith => _$CompleteKeyTransferResponseDtoCopyWithImpl<CompleteKeyTransferResponseDto>(this as CompleteKeyTransferResponseDto, _$identity);

  /// Serializes this CompleteKeyTransferResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompleteKeyTransferResponseDto&&(identical(other.success, success) || other.success == success));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success);

@override
String toString() {
  return 'CompleteKeyTransferResponseDto(success: $success)';
}


}

/// @nodoc
abstract mixin class $CompleteKeyTransferResponseDtoCopyWith<$Res>  {
  factory $CompleteKeyTransferResponseDtoCopyWith(CompleteKeyTransferResponseDto value, $Res Function(CompleteKeyTransferResponseDto) _then) = _$CompleteKeyTransferResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success
});




}
/// @nodoc
class _$CompleteKeyTransferResponseDtoCopyWithImpl<$Res>
    implements $CompleteKeyTransferResponseDtoCopyWith<$Res> {
  _$CompleteKeyTransferResponseDtoCopyWithImpl(this._self, this._then);

  final CompleteKeyTransferResponseDto _self;
  final $Res Function(CompleteKeyTransferResponseDto) _then;

/// Create a copy of CompleteKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CompleteKeyTransferResponseDto].
extension CompleteKeyTransferResponseDtoPatterns on CompleteKeyTransferResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompleteKeyTransferResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompleteKeyTransferResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompleteKeyTransferResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _CompleteKeyTransferResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompleteKeyTransferResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _CompleteKeyTransferResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompleteKeyTransferResponseDto() when $default != null:
return $default(_that.success);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success)  $default,) {final _that = this;
switch (_that) {
case _CompleteKeyTransferResponseDto():
return $default(_that.success);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success)?  $default,) {final _that = this;
switch (_that) {
case _CompleteKeyTransferResponseDto() when $default != null:
return $default(_that.success);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompleteKeyTransferResponseDto implements CompleteKeyTransferResponseDto {
  const _CompleteKeyTransferResponseDto({required this.success});
  factory _CompleteKeyTransferResponseDto.fromJson(Map<String, dynamic> json) => _$CompleteKeyTransferResponseDtoFromJson(json);

@override final  bool success;

/// Create a copy of CompleteKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteKeyTransferResponseDtoCopyWith<_CompleteKeyTransferResponseDto> get copyWith => __$CompleteKeyTransferResponseDtoCopyWithImpl<_CompleteKeyTransferResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompleteKeyTransferResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteKeyTransferResponseDto&&(identical(other.success, success) || other.success == success));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success);

@override
String toString() {
  return 'CompleteKeyTransferResponseDto(success: $success)';
}


}

/// @nodoc
abstract mixin class _$CompleteKeyTransferResponseDtoCopyWith<$Res> implements $CompleteKeyTransferResponseDtoCopyWith<$Res> {
  factory _$CompleteKeyTransferResponseDtoCopyWith(_CompleteKeyTransferResponseDto value, $Res Function(_CompleteKeyTransferResponseDto) _then) = __$CompleteKeyTransferResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success
});




}
/// @nodoc
class __$CompleteKeyTransferResponseDtoCopyWithImpl<$Res>
    implements _$CompleteKeyTransferResponseDtoCopyWith<$Res> {
  __$CompleteKeyTransferResponseDtoCopyWithImpl(this._self, this._then);

  final _CompleteKeyTransferResponseDto _self;
  final $Res Function(_CompleteKeyTransferResponseDto) _then;

/// Create a copy of CompleteKeyTransferResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,}) {
  return _then(_CompleteKeyTransferResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
