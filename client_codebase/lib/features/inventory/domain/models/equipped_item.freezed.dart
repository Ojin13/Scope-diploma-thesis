// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipped_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EquippedItem {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; EquipmentSlot get slot; ItemInstance get itemInstance; bool get isDeleted;
/// Create a copy of EquippedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquippedItemCopyWith<EquippedItem> get copyWith => _$EquippedItemCopyWithImpl<EquippedItem>(this as EquippedItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquippedItem&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.itemInstance, itemInstance) || other.itemInstance == itemInstance)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,slot,itemInstance,isDeleted);

@override
String toString() {
  return 'EquippedItem(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, slot: $slot, itemInstance: $itemInstance, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $EquippedItemCopyWith<$Res>  {
  factory $EquippedItemCopyWith(EquippedItem value, $Res Function(EquippedItem) _then) = _$EquippedItemCopyWithImpl;
@useResult
$Res call({
 String id, EquipmentSlot slot, ItemInstance itemInstance, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});


$ItemInstanceCopyWith<$Res> get itemInstance;

}
/// @nodoc
class _$EquippedItemCopyWithImpl<$Res>
    implements $EquippedItemCopyWith<$Res> {
  _$EquippedItemCopyWithImpl(this._self, this._then);

  final EquippedItem _self;
  final $Res Function(EquippedItem) _then;

/// Create a copy of EquippedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slot = null,Object? itemInstance = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as EquipmentSlot,itemInstance: null == itemInstance ? _self.itemInstance : itemInstance // ignore: cast_nullable_to_non_nullable
as ItemInstance,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of EquippedItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemInstanceCopyWith<$Res> get itemInstance {
  
  return $ItemInstanceCopyWith<$Res>(_self.itemInstance, (value) {
    return _then(_self.copyWith(itemInstance: value));
  });
}
}


/// Adds pattern-matching-related methods to [EquippedItem].
extension EquippedItemPatterns on EquippedItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquippedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquippedItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquippedItem value)  $default,){
final _that = this;
switch (_that) {
case _EquippedItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquippedItem value)?  $default,){
final _that = this;
switch (_that) {
case _EquippedItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  EquipmentSlot slot,  ItemInstance itemInstance,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquippedItem() when $default != null:
return $default(_that.id,_that.slot,_that.itemInstance,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  EquipmentSlot slot,  ItemInstance itemInstance,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _EquippedItem():
return $default(_that.id,_that.slot,_that.itemInstance,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  EquipmentSlot slot,  ItemInstance itemInstance,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _EquippedItem() when $default != null:
return $default(_that.id,_that.slot,_that.itemInstance,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _EquippedItem extends EquippedItem {
   _EquippedItem({required this.id, required this.slot, required this.itemInstance, required this.isDeleted, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  EquipmentSlot slot;
@override final  ItemInstance itemInstance;
@override final  bool isDeleted;

/// Create a copy of EquippedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquippedItemCopyWith<_EquippedItem> get copyWith => __$EquippedItemCopyWithImpl<_EquippedItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquippedItem&&(identical(other.id, id) || other.id == id)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.itemInstance, itemInstance) || other.itemInstance == itemInstance)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,slot,itemInstance,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'EquippedItem(id: $id, slot: $slot, itemInstance: $itemInstance, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$EquippedItemCopyWith<$Res> implements $EquippedItemCopyWith<$Res> {
  factory _$EquippedItemCopyWith(_EquippedItem value, $Res Function(_EquippedItem) _then) = __$EquippedItemCopyWithImpl;
@override @useResult
$Res call({
 String id, EquipmentSlot slot, ItemInstance itemInstance, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $ItemInstanceCopyWith<$Res> get itemInstance;

}
/// @nodoc
class __$EquippedItemCopyWithImpl<$Res>
    implements _$EquippedItemCopyWith<$Res> {
  __$EquippedItemCopyWithImpl(this._self, this._then);

  final _EquippedItem _self;
  final $Res Function(_EquippedItem) _then;

/// Create a copy of EquippedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slot = null,Object? itemInstance = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_EquippedItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as EquipmentSlot,itemInstance: null == itemInstance ? _self.itemInstance : itemInstance // ignore: cast_nullable_to_non_nullable
as ItemInstance,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of EquippedItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemInstanceCopyWith<$Res> get itemInstance {
  
  return $ItemInstanceCopyWith<$Res>(_self.itemInstance, (value) {
    return _then(_self.copyWith(itemInstance: value));
  });
}
}

// dart format on
