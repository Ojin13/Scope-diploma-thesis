// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_entry_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InventoryEntryDto {

 String get id; String get itemId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of InventoryEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryEntryDtoCopyWith<InventoryEntryDto> get copyWith => _$InventoryEntryDtoCopyWithImpl<InventoryEntryDto>(this as InventoryEntryDto, _$identity);

  /// Serializes this InventoryEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryEntryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'InventoryEntryDto(id: $id, itemId: $itemId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $InventoryEntryDtoCopyWith<$Res>  {
  factory $InventoryEntryDtoCopyWith(InventoryEntryDto value, $Res Function(InventoryEntryDto) _then) = _$InventoryEntryDtoCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$InventoryEntryDtoCopyWithImpl<$Res>
    implements $InventoryEntryDtoCopyWith<$Res> {
  _$InventoryEntryDtoCopyWithImpl(this._self, this._then);

  final InventoryEntryDto _self;
  final $Res Function(InventoryEntryDto) _then;

/// Create a copy of InventoryEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryEntryDto].
extension InventoryEntryDtoPatterns on InventoryEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _InventoryEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryEntryDto() when $default != null:
return $default(_that.id,_that.itemId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _InventoryEntryDto():
return $default(_that.id,_that.itemId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _InventoryEntryDto() when $default != null:
return $default(_that.id,_that.itemId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InventoryEntryDto implements InventoryEntryDto {
  const _InventoryEntryDto({required this.id, required this.itemId, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _InventoryEntryDto.fromJson(Map<String, dynamic> json) => _$InventoryEntryDtoFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of InventoryEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryEntryDtoCopyWith<_InventoryEntryDto> get copyWith => __$InventoryEntryDtoCopyWithImpl<_InventoryEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InventoryEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryEntryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'InventoryEntryDto(id: $id, itemId: $itemId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$InventoryEntryDtoCopyWith<$Res> implements $InventoryEntryDtoCopyWith<$Res> {
  factory _$InventoryEntryDtoCopyWith(_InventoryEntryDto value, $Res Function(_InventoryEntryDto) _then) = __$InventoryEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$InventoryEntryDtoCopyWithImpl<$Res>
    implements _$InventoryEntryDtoCopyWith<$Res> {
  __$InventoryEntryDtoCopyWithImpl(this._self, this._then);

  final _InventoryEntryDto _self;
  final $Res Function(_InventoryEntryDto) _then;

/// Create a copy of InventoryEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_InventoryEntryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
