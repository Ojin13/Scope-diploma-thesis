// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arena_charges_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArenaChargesDto {

 int get free; int get purchased; int get used; int get available; bool get hasJournalEntryToday;
/// Create a copy of ArenaChargesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArenaChargesDtoCopyWith<ArenaChargesDto> get copyWith => _$ArenaChargesDtoCopyWithImpl<ArenaChargesDto>(this as ArenaChargesDto, _$identity);

  /// Serializes this ArenaChargesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArenaChargesDto&&(identical(other.free, free) || other.free == free)&&(identical(other.purchased, purchased) || other.purchased == purchased)&&(identical(other.used, used) || other.used == used)&&(identical(other.available, available) || other.available == available)&&(identical(other.hasJournalEntryToday, hasJournalEntryToday) || other.hasJournalEntryToday == hasJournalEntryToday));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,free,purchased,used,available,hasJournalEntryToday);

@override
String toString() {
  return 'ArenaChargesDto(free: $free, purchased: $purchased, used: $used, available: $available, hasJournalEntryToday: $hasJournalEntryToday)';
}


}

/// @nodoc
abstract mixin class $ArenaChargesDtoCopyWith<$Res>  {
  factory $ArenaChargesDtoCopyWith(ArenaChargesDto value, $Res Function(ArenaChargesDto) _then) = _$ArenaChargesDtoCopyWithImpl;
@useResult
$Res call({
 int free, int purchased, int used, int available, bool hasJournalEntryToday
});




}
/// @nodoc
class _$ArenaChargesDtoCopyWithImpl<$Res>
    implements $ArenaChargesDtoCopyWith<$Res> {
  _$ArenaChargesDtoCopyWithImpl(this._self, this._then);

  final ArenaChargesDto _self;
  final $Res Function(ArenaChargesDto) _then;

/// Create a copy of ArenaChargesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? free = null,Object? purchased = null,Object? used = null,Object? available = null,Object? hasJournalEntryToday = null,}) {
  return _then(_self.copyWith(
free: null == free ? _self.free : free // ignore: cast_nullable_to_non_nullable
as int,purchased: null == purchased ? _self.purchased : purchased // ignore: cast_nullable_to_non_nullable
as int,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,hasJournalEntryToday: null == hasJournalEntryToday ? _self.hasJournalEntryToday : hasJournalEntryToday // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ArenaChargesDto].
extension ArenaChargesDtoPatterns on ArenaChargesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArenaChargesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArenaChargesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArenaChargesDto value)  $default,){
final _that = this;
switch (_that) {
case _ArenaChargesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArenaChargesDto value)?  $default,){
final _that = this;
switch (_that) {
case _ArenaChargesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int free,  int purchased,  int used,  int available,  bool hasJournalEntryToday)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArenaChargesDto() when $default != null:
return $default(_that.free,_that.purchased,_that.used,_that.available,_that.hasJournalEntryToday);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int free,  int purchased,  int used,  int available,  bool hasJournalEntryToday)  $default,) {final _that = this;
switch (_that) {
case _ArenaChargesDto():
return $default(_that.free,_that.purchased,_that.used,_that.available,_that.hasJournalEntryToday);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int free,  int purchased,  int used,  int available,  bool hasJournalEntryToday)?  $default,) {final _that = this;
switch (_that) {
case _ArenaChargesDto() when $default != null:
return $default(_that.free,_that.purchased,_that.used,_that.available,_that.hasJournalEntryToday);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArenaChargesDto implements ArenaChargesDto {
  const _ArenaChargesDto({required this.free, required this.purchased, required this.used, required this.available, required this.hasJournalEntryToday});
  factory _ArenaChargesDto.fromJson(Map<String, dynamic> json) => _$ArenaChargesDtoFromJson(json);

@override final  int free;
@override final  int purchased;
@override final  int used;
@override final  int available;
@override final  bool hasJournalEntryToday;

/// Create a copy of ArenaChargesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArenaChargesDtoCopyWith<_ArenaChargesDto> get copyWith => __$ArenaChargesDtoCopyWithImpl<_ArenaChargesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArenaChargesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArenaChargesDto&&(identical(other.free, free) || other.free == free)&&(identical(other.purchased, purchased) || other.purchased == purchased)&&(identical(other.used, used) || other.used == used)&&(identical(other.available, available) || other.available == available)&&(identical(other.hasJournalEntryToday, hasJournalEntryToday) || other.hasJournalEntryToday == hasJournalEntryToday));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,free,purchased,used,available,hasJournalEntryToday);

@override
String toString() {
  return 'ArenaChargesDto(free: $free, purchased: $purchased, used: $used, available: $available, hasJournalEntryToday: $hasJournalEntryToday)';
}


}

/// @nodoc
abstract mixin class _$ArenaChargesDtoCopyWith<$Res> implements $ArenaChargesDtoCopyWith<$Res> {
  factory _$ArenaChargesDtoCopyWith(_ArenaChargesDto value, $Res Function(_ArenaChargesDto) _then) = __$ArenaChargesDtoCopyWithImpl;
@override @useResult
$Res call({
 int free, int purchased, int used, int available, bool hasJournalEntryToday
});




}
/// @nodoc
class __$ArenaChargesDtoCopyWithImpl<$Res>
    implements _$ArenaChargesDtoCopyWith<$Res> {
  __$ArenaChargesDtoCopyWithImpl(this._self, this._then);

  final _ArenaChargesDto _self;
  final $Res Function(_ArenaChargesDto) _then;

/// Create a copy of ArenaChargesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? free = null,Object? purchased = null,Object? used = null,Object? available = null,Object? hasJournalEntryToday = null,}) {
  return _then(_ArenaChargesDto(
free: null == free ? _self.free : free // ignore: cast_nullable_to_non_nullable
as int,purchased: null == purchased ? _self.purchased : purchased // ignore: cast_nullable_to_non_nullable
as int,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,hasJournalEntryToday: null == hasJournalEntryToday ? _self.hasJournalEntryToday : hasJournalEntryToday // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
