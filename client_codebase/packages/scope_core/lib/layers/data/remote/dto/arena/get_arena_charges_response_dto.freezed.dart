// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_arena_charges_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetArenaChargesResponseDto {

 ArenaChargesDto get charges;
/// Create a copy of GetArenaChargesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetArenaChargesResponseDtoCopyWith<GetArenaChargesResponseDto> get copyWith => _$GetArenaChargesResponseDtoCopyWithImpl<GetArenaChargesResponseDto>(this as GetArenaChargesResponseDto, _$identity);

  /// Serializes this GetArenaChargesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetArenaChargesResponseDto&&(identical(other.charges, charges) || other.charges == charges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,charges);

@override
String toString() {
  return 'GetArenaChargesResponseDto(charges: $charges)';
}


}

/// @nodoc
abstract mixin class $GetArenaChargesResponseDtoCopyWith<$Res>  {
  factory $GetArenaChargesResponseDtoCopyWith(GetArenaChargesResponseDto value, $Res Function(GetArenaChargesResponseDto) _then) = _$GetArenaChargesResponseDtoCopyWithImpl;
@useResult
$Res call({
 ArenaChargesDto charges
});


$ArenaChargesDtoCopyWith<$Res> get charges;

}
/// @nodoc
class _$GetArenaChargesResponseDtoCopyWithImpl<$Res>
    implements $GetArenaChargesResponseDtoCopyWith<$Res> {
  _$GetArenaChargesResponseDtoCopyWithImpl(this._self, this._then);

  final GetArenaChargesResponseDto _self;
  final $Res Function(GetArenaChargesResponseDto) _then;

/// Create a copy of GetArenaChargesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? charges = null,}) {
  return _then(_self.copyWith(
charges: null == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as ArenaChargesDto,
  ));
}
/// Create a copy of GetArenaChargesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArenaChargesDtoCopyWith<$Res> get charges {
  
  return $ArenaChargesDtoCopyWith<$Res>(_self.charges, (value) {
    return _then(_self.copyWith(charges: value));
  });
}
}


/// Adds pattern-matching-related methods to [GetArenaChargesResponseDto].
extension GetArenaChargesResponseDtoPatterns on GetArenaChargesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetArenaChargesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetArenaChargesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetArenaChargesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _GetArenaChargesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetArenaChargesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _GetArenaChargesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ArenaChargesDto charges)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetArenaChargesResponseDto() when $default != null:
return $default(_that.charges);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ArenaChargesDto charges)  $default,) {final _that = this;
switch (_that) {
case _GetArenaChargesResponseDto():
return $default(_that.charges);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ArenaChargesDto charges)?  $default,) {final _that = this;
switch (_that) {
case _GetArenaChargesResponseDto() when $default != null:
return $default(_that.charges);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetArenaChargesResponseDto implements GetArenaChargesResponseDto {
  const _GetArenaChargesResponseDto({required this.charges});
  factory _GetArenaChargesResponseDto.fromJson(Map<String, dynamic> json) => _$GetArenaChargesResponseDtoFromJson(json);

@override final  ArenaChargesDto charges;

/// Create a copy of GetArenaChargesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetArenaChargesResponseDtoCopyWith<_GetArenaChargesResponseDto> get copyWith => __$GetArenaChargesResponseDtoCopyWithImpl<_GetArenaChargesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetArenaChargesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetArenaChargesResponseDto&&(identical(other.charges, charges) || other.charges == charges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,charges);

@override
String toString() {
  return 'GetArenaChargesResponseDto(charges: $charges)';
}


}

/// @nodoc
abstract mixin class _$GetArenaChargesResponseDtoCopyWith<$Res> implements $GetArenaChargesResponseDtoCopyWith<$Res> {
  factory _$GetArenaChargesResponseDtoCopyWith(_GetArenaChargesResponseDto value, $Res Function(_GetArenaChargesResponseDto) _then) = __$GetArenaChargesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 ArenaChargesDto charges
});


@override $ArenaChargesDtoCopyWith<$Res> get charges;

}
/// @nodoc
class __$GetArenaChargesResponseDtoCopyWithImpl<$Res>
    implements _$GetArenaChargesResponseDtoCopyWith<$Res> {
  __$GetArenaChargesResponseDtoCopyWithImpl(this._self, this._then);

  final _GetArenaChargesResponseDto _self;
  final $Res Function(_GetArenaChargesResponseDto) _then;

/// Create a copy of GetArenaChargesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? charges = null,}) {
  return _then(_GetArenaChargesResponseDto(
charges: null == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as ArenaChargesDto,
  ));
}

/// Create a copy of GetArenaChargesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArenaChargesDtoCopyWith<$Res> get charges {
  
  return $ArenaChargesDtoCopyWith<$Res>(_self.charges, (value) {
    return _then(_self.copyWith(charges: value));
  });
}
}

// dart format on
