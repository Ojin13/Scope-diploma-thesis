// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_premade_habit_by_id_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetPremadeHabitByIdResponseDto {

 PremadeHabitDto get premadeHabit; HabitUnitDto get unit; HabitIntervalDto get interval;
/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetPremadeHabitByIdResponseDtoCopyWith<GetPremadeHabitByIdResponseDto> get copyWith => _$GetPremadeHabitByIdResponseDtoCopyWithImpl<GetPremadeHabitByIdResponseDto>(this as GetPremadeHabitByIdResponseDto, _$identity);

  /// Serializes this GetPremadeHabitByIdResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetPremadeHabitByIdResponseDto&&(identical(other.premadeHabit, premadeHabit) || other.premadeHabit == premadeHabit)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.interval, interval) || other.interval == interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,premadeHabit,unit,interval);

@override
String toString() {
  return 'GetPremadeHabitByIdResponseDto(premadeHabit: $premadeHabit, unit: $unit, interval: $interval)';
}


}

/// @nodoc
abstract mixin class $GetPremadeHabitByIdResponseDtoCopyWith<$Res>  {
  factory $GetPremadeHabitByIdResponseDtoCopyWith(GetPremadeHabitByIdResponseDto value, $Res Function(GetPremadeHabitByIdResponseDto) _then) = _$GetPremadeHabitByIdResponseDtoCopyWithImpl;
@useResult
$Res call({
 PremadeHabitDto premadeHabit, HabitUnitDto unit, HabitIntervalDto interval
});


$PremadeHabitDtoCopyWith<$Res> get premadeHabit;$HabitUnitDtoCopyWith<$Res> get unit;$HabitIntervalDtoCopyWith<$Res> get interval;

}
/// @nodoc
class _$GetPremadeHabitByIdResponseDtoCopyWithImpl<$Res>
    implements $GetPremadeHabitByIdResponseDtoCopyWith<$Res> {
  _$GetPremadeHabitByIdResponseDtoCopyWithImpl(this._self, this._then);

  final GetPremadeHabitByIdResponseDto _self;
  final $Res Function(GetPremadeHabitByIdResponseDto) _then;

/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? premadeHabit = null,Object? unit = null,Object? interval = null,}) {
  return _then(_self.copyWith(
premadeHabit: null == premadeHabit ? _self.premadeHabit : premadeHabit // ignore: cast_nullable_to_non_nullable
as PremadeHabitDto,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as HabitUnitDto,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as HabitIntervalDto,
  ));
}
/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeHabitDtoCopyWith<$Res> get premadeHabit {
  
  return $PremadeHabitDtoCopyWith<$Res>(_self.premadeHabit, (value) {
    return _then(_self.copyWith(premadeHabit: value));
  });
}/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitDtoCopyWith<$Res> get unit {
  
  return $HabitUnitDtoCopyWith<$Res>(_self.unit, (value) {
    return _then(_self.copyWith(unit: value));
  });
}/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitIntervalDtoCopyWith<$Res> get interval {
  
  return $HabitIntervalDtoCopyWith<$Res>(_self.interval, (value) {
    return _then(_self.copyWith(interval: value));
  });
}
}


/// Adds pattern-matching-related methods to [GetPremadeHabitByIdResponseDto].
extension GetPremadeHabitByIdResponseDtoPatterns on GetPremadeHabitByIdResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetPremadeHabitByIdResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetPremadeHabitByIdResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetPremadeHabitByIdResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _GetPremadeHabitByIdResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetPremadeHabitByIdResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _GetPremadeHabitByIdResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PremadeHabitDto premadeHabit,  HabitUnitDto unit,  HabitIntervalDto interval)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetPremadeHabitByIdResponseDto() when $default != null:
return $default(_that.premadeHabit,_that.unit,_that.interval);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PremadeHabitDto premadeHabit,  HabitUnitDto unit,  HabitIntervalDto interval)  $default,) {final _that = this;
switch (_that) {
case _GetPremadeHabitByIdResponseDto():
return $default(_that.premadeHabit,_that.unit,_that.interval);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PremadeHabitDto premadeHabit,  HabitUnitDto unit,  HabitIntervalDto interval)?  $default,) {final _that = this;
switch (_that) {
case _GetPremadeHabitByIdResponseDto() when $default != null:
return $default(_that.premadeHabit,_that.unit,_that.interval);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetPremadeHabitByIdResponseDto implements GetPremadeHabitByIdResponseDto {
  const _GetPremadeHabitByIdResponseDto({required this.premadeHabit, required this.unit, required this.interval});
  factory _GetPremadeHabitByIdResponseDto.fromJson(Map<String, dynamic> json) => _$GetPremadeHabitByIdResponseDtoFromJson(json);

@override final  PremadeHabitDto premadeHabit;
@override final  HabitUnitDto unit;
@override final  HabitIntervalDto interval;

/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetPremadeHabitByIdResponseDtoCopyWith<_GetPremadeHabitByIdResponseDto> get copyWith => __$GetPremadeHabitByIdResponseDtoCopyWithImpl<_GetPremadeHabitByIdResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetPremadeHabitByIdResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetPremadeHabitByIdResponseDto&&(identical(other.premadeHabit, premadeHabit) || other.premadeHabit == premadeHabit)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.interval, interval) || other.interval == interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,premadeHabit,unit,interval);

@override
String toString() {
  return 'GetPremadeHabitByIdResponseDto(premadeHabit: $premadeHabit, unit: $unit, interval: $interval)';
}


}

/// @nodoc
abstract mixin class _$GetPremadeHabitByIdResponseDtoCopyWith<$Res> implements $GetPremadeHabitByIdResponseDtoCopyWith<$Res> {
  factory _$GetPremadeHabitByIdResponseDtoCopyWith(_GetPremadeHabitByIdResponseDto value, $Res Function(_GetPremadeHabitByIdResponseDto) _then) = __$GetPremadeHabitByIdResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 PremadeHabitDto premadeHabit, HabitUnitDto unit, HabitIntervalDto interval
});


@override $PremadeHabitDtoCopyWith<$Res> get premadeHabit;@override $HabitUnitDtoCopyWith<$Res> get unit;@override $HabitIntervalDtoCopyWith<$Res> get interval;

}
/// @nodoc
class __$GetPremadeHabitByIdResponseDtoCopyWithImpl<$Res>
    implements _$GetPremadeHabitByIdResponseDtoCopyWith<$Res> {
  __$GetPremadeHabitByIdResponseDtoCopyWithImpl(this._self, this._then);

  final _GetPremadeHabitByIdResponseDto _self;
  final $Res Function(_GetPremadeHabitByIdResponseDto) _then;

/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? premadeHabit = null,Object? unit = null,Object? interval = null,}) {
  return _then(_GetPremadeHabitByIdResponseDto(
premadeHabit: null == premadeHabit ? _self.premadeHabit : premadeHabit // ignore: cast_nullable_to_non_nullable
as PremadeHabitDto,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as HabitUnitDto,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as HabitIntervalDto,
  ));
}

/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeHabitDtoCopyWith<$Res> get premadeHabit {
  
  return $PremadeHabitDtoCopyWith<$Res>(_self.premadeHabit, (value) {
    return _then(_self.copyWith(premadeHabit: value));
  });
}/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitDtoCopyWith<$Res> get unit {
  
  return $HabitUnitDtoCopyWith<$Res>(_self.unit, (value) {
    return _then(_self.copyWith(unit: value));
  });
}/// Create a copy of GetPremadeHabitByIdResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitIntervalDtoCopyWith<$Res> get interval {
  
  return $HabitIntervalDtoCopyWith<$Res>(_self.interval, (value) {
    return _then(_self.copyWith(interval: value));
  });
}
}

// dart format on
