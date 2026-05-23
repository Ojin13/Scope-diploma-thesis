// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryEntry {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get itemId; bool get isDeleted;
/// Create a copy of InventoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryEntryCopyWith<InventoryEntry> get copyWith => _$InventoryEntryCopyWithImpl<InventoryEntry>(this as InventoryEntry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryEntry&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,itemId,isDeleted);

@override
String toString() {
  return 'InventoryEntry(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, itemId: $itemId, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $InventoryEntryCopyWith<$Res>  {
  factory $InventoryEntryCopyWith(InventoryEntry value, $Res Function(InventoryEntry) _then) = _$InventoryEntryCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$InventoryEntryCopyWithImpl<$Res>
    implements $InventoryEntryCopyWith<$Res> {
  _$InventoryEntryCopyWithImpl(this._self, this._then);

  final InventoryEntry _self;
  final $Res Function(InventoryEntry) _then;

/// Create a copy of InventoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryEntry].
extension InventoryEntryPatterns on InventoryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryEntry value)  $default,){
final _that = this;
switch (_that) {
case _InventoryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryEntry() when $default != null:
return $default(_that.id,_that.itemId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _InventoryEntry():
return $default(_that.id,_that.itemId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _InventoryEntry() when $default != null:
return $default(_that.id,_that.itemId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryEntry extends InventoryEntry {
   _InventoryEntry({required this.id, required this.itemId, required this.isDeleted, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String itemId;
@override final  bool isDeleted;

/// Create a copy of InventoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryEntryCopyWith<_InventoryEntry> get copyWith => __$InventoryEntryCopyWithImpl<_InventoryEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,itemId,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'InventoryEntry(id: $id, itemId: $itemId, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$InventoryEntryCopyWith<$Res> implements $InventoryEntryCopyWith<$Res> {
  factory _$InventoryEntryCopyWith(_InventoryEntry value, $Res Function(_InventoryEntry) _then) = __$InventoryEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$InventoryEntryCopyWithImpl<$Res>
    implements _$InventoryEntryCopyWith<$Res> {
  __$InventoryEntryCopyWithImpl(this._self, this._then);

  final _InventoryEntry _self;
  final $Res Function(_InventoryEntry) _then;

/// Create a copy of InventoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_InventoryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
