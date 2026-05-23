// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_account_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResetAccountResponseDto {

 bool get success;// Server's new ResetAt in UTC. ResetAccountUseCase copies it into
// the local user row so the first sync after a self-reset doesn't
// 409. Null when success is false.
 DateTime? get resetAtUtc;
/// Create a copy of ResetAccountResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetAccountResponseDtoCopyWith<ResetAccountResponseDto> get copyWith => _$ResetAccountResponseDtoCopyWithImpl<ResetAccountResponseDto>(this as ResetAccountResponseDto, _$identity);

  /// Serializes this ResetAccountResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetAccountResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.resetAtUtc, resetAtUtc) || other.resetAtUtc == resetAtUtc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,resetAtUtc);

@override
String toString() {
  return 'ResetAccountResponseDto(success: $success, resetAtUtc: $resetAtUtc)';
}


}

/// @nodoc
abstract mixin class $ResetAccountResponseDtoCopyWith<$Res>  {
  factory $ResetAccountResponseDtoCopyWith(ResetAccountResponseDto value, $Res Function(ResetAccountResponseDto) _then) = _$ResetAccountResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, DateTime? resetAtUtc
});




}
/// @nodoc
class _$ResetAccountResponseDtoCopyWithImpl<$Res>
    implements $ResetAccountResponseDtoCopyWith<$Res> {
  _$ResetAccountResponseDtoCopyWithImpl(this._self, this._then);

  final ResetAccountResponseDto _self;
  final $Res Function(ResetAccountResponseDto) _then;

/// Create a copy of ResetAccountResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? resetAtUtc = freezed,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,resetAtUtc: freezed == resetAtUtc ? _self.resetAtUtc : resetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetAccountResponseDto].
extension ResetAccountResponseDtoPatterns on ResetAccountResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetAccountResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetAccountResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetAccountResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ResetAccountResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetAccountResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ResetAccountResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  DateTime? resetAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetAccountResponseDto() when $default != null:
return $default(_that.success,_that.resetAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  DateTime? resetAtUtc)  $default,) {final _that = this;
switch (_that) {
case _ResetAccountResponseDto():
return $default(_that.success,_that.resetAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  DateTime? resetAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _ResetAccountResponseDto() when $default != null:
return $default(_that.success,_that.resetAtUtc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResetAccountResponseDto implements ResetAccountResponseDto {
  const _ResetAccountResponseDto({required this.success, this.resetAtUtc});
  factory _ResetAccountResponseDto.fromJson(Map<String, dynamic> json) => _$ResetAccountResponseDtoFromJson(json);

@override final  bool success;
// Server's new ResetAt in UTC. ResetAccountUseCase copies it into
// the local user row so the first sync after a self-reset doesn't
// 409. Null when success is false.
@override final  DateTime? resetAtUtc;

/// Create a copy of ResetAccountResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetAccountResponseDtoCopyWith<_ResetAccountResponseDto> get copyWith => __$ResetAccountResponseDtoCopyWithImpl<_ResetAccountResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResetAccountResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetAccountResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.resetAtUtc, resetAtUtc) || other.resetAtUtc == resetAtUtc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,resetAtUtc);

@override
String toString() {
  return 'ResetAccountResponseDto(success: $success, resetAtUtc: $resetAtUtc)';
}


}

/// @nodoc
abstract mixin class _$ResetAccountResponseDtoCopyWith<$Res> implements $ResetAccountResponseDtoCopyWith<$Res> {
  factory _$ResetAccountResponseDtoCopyWith(_ResetAccountResponseDto value, $Res Function(_ResetAccountResponseDto) _then) = __$ResetAccountResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, DateTime? resetAtUtc
});




}
/// @nodoc
class __$ResetAccountResponseDtoCopyWithImpl<$Res>
    implements _$ResetAccountResponseDtoCopyWith<$Res> {
  __$ResetAccountResponseDtoCopyWithImpl(this._self, this._then);

  final _ResetAccountResponseDto _self;
  final $Res Function(_ResetAccountResponseDto) _then;

/// Create a copy of ResetAccountResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? resetAtUtc = freezed,}) {
  return _then(_ResetAccountResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,resetAtUtc: freezed == resetAtUtc ? _self.resetAtUtc : resetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
