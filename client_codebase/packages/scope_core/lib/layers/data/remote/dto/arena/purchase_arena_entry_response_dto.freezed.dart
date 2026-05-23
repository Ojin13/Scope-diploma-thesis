// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_arena_entry_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseArenaEntryResponseDto {

 int get goldAmount; int get silverAmount; ArenaChargesDto get charges;
/// Create a copy of PurchaseArenaEntryResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseArenaEntryResponseDtoCopyWith<PurchaseArenaEntryResponseDto> get copyWith => _$PurchaseArenaEntryResponseDtoCopyWithImpl<PurchaseArenaEntryResponseDto>(this as PurchaseArenaEntryResponseDto, _$identity);

  /// Serializes this PurchaseArenaEntryResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseArenaEntryResponseDto&&(identical(other.goldAmount, goldAmount) || other.goldAmount == goldAmount)&&(identical(other.silverAmount, silverAmount) || other.silverAmount == silverAmount)&&(identical(other.charges, charges) || other.charges == charges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goldAmount,silverAmount,charges);

@override
String toString() {
  return 'PurchaseArenaEntryResponseDto(goldAmount: $goldAmount, silverAmount: $silverAmount, charges: $charges)';
}


}

/// @nodoc
abstract mixin class $PurchaseArenaEntryResponseDtoCopyWith<$Res>  {
  factory $PurchaseArenaEntryResponseDtoCopyWith(PurchaseArenaEntryResponseDto value, $Res Function(PurchaseArenaEntryResponseDto) _then) = _$PurchaseArenaEntryResponseDtoCopyWithImpl;
@useResult
$Res call({
 int goldAmount, int silverAmount, ArenaChargesDto charges
});


$ArenaChargesDtoCopyWith<$Res> get charges;

}
/// @nodoc
class _$PurchaseArenaEntryResponseDtoCopyWithImpl<$Res>
    implements $PurchaseArenaEntryResponseDtoCopyWith<$Res> {
  _$PurchaseArenaEntryResponseDtoCopyWithImpl(this._self, this._then);

  final PurchaseArenaEntryResponseDto _self;
  final $Res Function(PurchaseArenaEntryResponseDto) _then;

/// Create a copy of PurchaseArenaEntryResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goldAmount = null,Object? silverAmount = null,Object? charges = null,}) {
  return _then(_self.copyWith(
goldAmount: null == goldAmount ? _self.goldAmount : goldAmount // ignore: cast_nullable_to_non_nullable
as int,silverAmount: null == silverAmount ? _self.silverAmount : silverAmount // ignore: cast_nullable_to_non_nullable
as int,charges: null == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as ArenaChargesDto,
  ));
}
/// Create a copy of PurchaseArenaEntryResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArenaChargesDtoCopyWith<$Res> get charges {
  
  return $ArenaChargesDtoCopyWith<$Res>(_self.charges, (value) {
    return _then(_self.copyWith(charges: value));
  });
}
}


/// Adds pattern-matching-related methods to [PurchaseArenaEntryResponseDto].
extension PurchaseArenaEntryResponseDtoPatterns on PurchaseArenaEntryResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseArenaEntryResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseArenaEntryResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseArenaEntryResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseArenaEntryResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseArenaEntryResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseArenaEntryResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int goldAmount,  int silverAmount,  ArenaChargesDto charges)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseArenaEntryResponseDto() when $default != null:
return $default(_that.goldAmount,_that.silverAmount,_that.charges);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int goldAmount,  int silverAmount,  ArenaChargesDto charges)  $default,) {final _that = this;
switch (_that) {
case _PurchaseArenaEntryResponseDto():
return $default(_that.goldAmount,_that.silverAmount,_that.charges);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int goldAmount,  int silverAmount,  ArenaChargesDto charges)?  $default,) {final _that = this;
switch (_that) {
case _PurchaseArenaEntryResponseDto() when $default != null:
return $default(_that.goldAmount,_that.silverAmount,_that.charges);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PurchaseArenaEntryResponseDto implements PurchaseArenaEntryResponseDto {
  const _PurchaseArenaEntryResponseDto({required this.goldAmount, required this.silverAmount, required this.charges});
  factory _PurchaseArenaEntryResponseDto.fromJson(Map<String, dynamic> json) => _$PurchaseArenaEntryResponseDtoFromJson(json);

@override final  int goldAmount;
@override final  int silverAmount;
@override final  ArenaChargesDto charges;

/// Create a copy of PurchaseArenaEntryResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseArenaEntryResponseDtoCopyWith<_PurchaseArenaEntryResponseDto> get copyWith => __$PurchaseArenaEntryResponseDtoCopyWithImpl<_PurchaseArenaEntryResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PurchaseArenaEntryResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseArenaEntryResponseDto&&(identical(other.goldAmount, goldAmount) || other.goldAmount == goldAmount)&&(identical(other.silverAmount, silverAmount) || other.silverAmount == silverAmount)&&(identical(other.charges, charges) || other.charges == charges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goldAmount,silverAmount,charges);

@override
String toString() {
  return 'PurchaseArenaEntryResponseDto(goldAmount: $goldAmount, silverAmount: $silverAmount, charges: $charges)';
}


}

/// @nodoc
abstract mixin class _$PurchaseArenaEntryResponseDtoCopyWith<$Res> implements $PurchaseArenaEntryResponseDtoCopyWith<$Res> {
  factory _$PurchaseArenaEntryResponseDtoCopyWith(_PurchaseArenaEntryResponseDto value, $Res Function(_PurchaseArenaEntryResponseDto) _then) = __$PurchaseArenaEntryResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 int goldAmount, int silverAmount, ArenaChargesDto charges
});


@override $ArenaChargesDtoCopyWith<$Res> get charges;

}
/// @nodoc
class __$PurchaseArenaEntryResponseDtoCopyWithImpl<$Res>
    implements _$PurchaseArenaEntryResponseDtoCopyWith<$Res> {
  __$PurchaseArenaEntryResponseDtoCopyWithImpl(this._self, this._then);

  final _PurchaseArenaEntryResponseDto _self;
  final $Res Function(_PurchaseArenaEntryResponseDto) _then;

/// Create a copy of PurchaseArenaEntryResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goldAmount = null,Object? silverAmount = null,Object? charges = null,}) {
  return _then(_PurchaseArenaEntryResponseDto(
goldAmount: null == goldAmount ? _self.goldAmount : goldAmount // ignore: cast_nullable_to_non_nullable
as int,silverAmount: null == silverAmount ? _self.silverAmount : silverAmount // ignore: cast_nullable_to_non_nullable
as int,charges: null == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as ArenaChargesDto,
  ));
}

/// Create a copy of PurchaseArenaEntryResponseDto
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
