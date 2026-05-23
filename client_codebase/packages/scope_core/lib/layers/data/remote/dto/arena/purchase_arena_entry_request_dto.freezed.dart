// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_arena_entry_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseArenaEntryRequestDto {

 String get idempotencyKey; int get cost;
/// Create a copy of PurchaseArenaEntryRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseArenaEntryRequestDtoCopyWith<PurchaseArenaEntryRequestDto> get copyWith => _$PurchaseArenaEntryRequestDtoCopyWithImpl<PurchaseArenaEntryRequestDto>(this as PurchaseArenaEntryRequestDto, _$identity);

  /// Serializes this PurchaseArenaEntryRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseArenaEntryRequestDto&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.cost, cost) || other.cost == cost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,idempotencyKey,cost);

@override
String toString() {
  return 'PurchaseArenaEntryRequestDto(idempotencyKey: $idempotencyKey, cost: $cost)';
}


}

/// @nodoc
abstract mixin class $PurchaseArenaEntryRequestDtoCopyWith<$Res>  {
  factory $PurchaseArenaEntryRequestDtoCopyWith(PurchaseArenaEntryRequestDto value, $Res Function(PurchaseArenaEntryRequestDto) _then) = _$PurchaseArenaEntryRequestDtoCopyWithImpl;
@useResult
$Res call({
 String idempotencyKey, int cost
});




}
/// @nodoc
class _$PurchaseArenaEntryRequestDtoCopyWithImpl<$Res>
    implements $PurchaseArenaEntryRequestDtoCopyWith<$Res> {
  _$PurchaseArenaEntryRequestDtoCopyWithImpl(this._self, this._then);

  final PurchaseArenaEntryRequestDto _self;
  final $Res Function(PurchaseArenaEntryRequestDto) _then;

/// Create a copy of PurchaseArenaEntryRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idempotencyKey = null,Object? cost = null,}) {
  return _then(_self.copyWith(
idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PurchaseArenaEntryRequestDto].
extension PurchaseArenaEntryRequestDtoPatterns on PurchaseArenaEntryRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseArenaEntryRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseArenaEntryRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseArenaEntryRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseArenaEntryRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseArenaEntryRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseArenaEntryRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String idempotencyKey,  int cost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseArenaEntryRequestDto() when $default != null:
return $default(_that.idempotencyKey,_that.cost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String idempotencyKey,  int cost)  $default,) {final _that = this;
switch (_that) {
case _PurchaseArenaEntryRequestDto():
return $default(_that.idempotencyKey,_that.cost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String idempotencyKey,  int cost)?  $default,) {final _that = this;
switch (_that) {
case _PurchaseArenaEntryRequestDto() when $default != null:
return $default(_that.idempotencyKey,_that.cost);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PurchaseArenaEntryRequestDto implements PurchaseArenaEntryRequestDto {
  const _PurchaseArenaEntryRequestDto({required this.idempotencyKey, required this.cost});
  factory _PurchaseArenaEntryRequestDto.fromJson(Map<String, dynamic> json) => _$PurchaseArenaEntryRequestDtoFromJson(json);

@override final  String idempotencyKey;
@override final  int cost;

/// Create a copy of PurchaseArenaEntryRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseArenaEntryRequestDtoCopyWith<_PurchaseArenaEntryRequestDto> get copyWith => __$PurchaseArenaEntryRequestDtoCopyWithImpl<_PurchaseArenaEntryRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PurchaseArenaEntryRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseArenaEntryRequestDto&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.cost, cost) || other.cost == cost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,idempotencyKey,cost);

@override
String toString() {
  return 'PurchaseArenaEntryRequestDto(idempotencyKey: $idempotencyKey, cost: $cost)';
}


}

/// @nodoc
abstract mixin class _$PurchaseArenaEntryRequestDtoCopyWith<$Res> implements $PurchaseArenaEntryRequestDtoCopyWith<$Res> {
  factory _$PurchaseArenaEntryRequestDtoCopyWith(_PurchaseArenaEntryRequestDto value, $Res Function(_PurchaseArenaEntryRequestDto) _then) = __$PurchaseArenaEntryRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String idempotencyKey, int cost
});




}
/// @nodoc
class __$PurchaseArenaEntryRequestDtoCopyWithImpl<$Res>
    implements _$PurchaseArenaEntryRequestDtoCopyWith<$Res> {
  __$PurchaseArenaEntryRequestDtoCopyWithImpl(this._self, this._then);

  final _PurchaseArenaEntryRequestDto _self;
  final $Res Function(_PurchaseArenaEntryRequestDto) _then;

/// Create a copy of PurchaseArenaEntryRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idempotencyKey = null,Object? cost = null,}) {
  return _then(_PurchaseArenaEntryRequestDto(
idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
