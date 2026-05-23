// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EquipmentBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EquipmentBlocEvent()';
}


}

/// @nodoc
class $EquipmentBlocEventCopyWith<$Res>  {
$EquipmentBlocEventCopyWith(EquipmentBlocEvent _, $Res Function(EquipmentBlocEvent) __);
}


/// Adds pattern-matching-related methods to [EquipmentBlocEvent].
extension EquipmentBlocEventPatterns on EquipmentBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchEquipment value)?  watchEquipment,TResult Function( _EquipItem value)?  equipItem,TResult Function( _UnequipItem value)?  unequipItem,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchEquipment() when watchEquipment != null:
return watchEquipment(_that);case _EquipItem() when equipItem != null:
return equipItem(_that);case _UnequipItem() when unequipItem != null:
return unequipItem(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchEquipment value)  watchEquipment,required TResult Function( _EquipItem value)  equipItem,required TResult Function( _UnequipItem value)  unequipItem,}){
final _that = this;
switch (_that) {
case _WatchEquipment():
return watchEquipment(_that);case _EquipItem():
return equipItem(_that);case _UnequipItem():
return unequipItem(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchEquipment value)?  watchEquipment,TResult? Function( _EquipItem value)?  equipItem,TResult? Function( _UnequipItem value)?  unequipItem,}){
final _that = this;
switch (_that) {
case _WatchEquipment() when watchEquipment != null:
return watchEquipment(_that);case _EquipItem() when equipItem != null:
return equipItem(_that);case _UnequipItem() when unequipItem != null:
return unequipItem(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchEquipment,TResult Function( EquipmentSlot slot,  String itemInstanceId)?  equipItem,TResult Function( EquipmentSlot slot)?  unequipItem,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchEquipment() when watchEquipment != null:
return watchEquipment();case _EquipItem() when equipItem != null:
return equipItem(_that.slot,_that.itemInstanceId);case _UnequipItem() when unequipItem != null:
return unequipItem(_that.slot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchEquipment,required TResult Function( EquipmentSlot slot,  String itemInstanceId)  equipItem,required TResult Function( EquipmentSlot slot)  unequipItem,}) {final _that = this;
switch (_that) {
case _WatchEquipment():
return watchEquipment();case _EquipItem():
return equipItem(_that.slot,_that.itemInstanceId);case _UnequipItem():
return unequipItem(_that.slot);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchEquipment,TResult? Function( EquipmentSlot slot,  String itemInstanceId)?  equipItem,TResult? Function( EquipmentSlot slot)?  unequipItem,}) {final _that = this;
switch (_that) {
case _WatchEquipment() when watchEquipment != null:
return watchEquipment();case _EquipItem() when equipItem != null:
return equipItem(_that.slot,_that.itemInstanceId);case _UnequipItem() when unequipItem != null:
return unequipItem(_that.slot);case _:
  return null;

}
}

}

/// @nodoc


class _WatchEquipment implements EquipmentBlocEvent {
  const _WatchEquipment();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchEquipment);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EquipmentBlocEvent.watchEquipment()';
}


}




/// @nodoc


class _EquipItem implements EquipmentBlocEvent {
  const _EquipItem({required this.slot, required this.itemInstanceId});
  

 final  EquipmentSlot slot;
 final  String itemInstanceId;

/// Create a copy of EquipmentBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipItemCopyWith<_EquipItem> get copyWith => __$EquipItemCopyWithImpl<_EquipItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipItem&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.itemInstanceId, itemInstanceId) || other.itemInstanceId == itemInstanceId));
}


@override
int get hashCode => Object.hash(runtimeType,slot,itemInstanceId);

@override
String toString() {
  return 'EquipmentBlocEvent.equipItem(slot: $slot, itemInstanceId: $itemInstanceId)';
}


}

/// @nodoc
abstract mixin class _$EquipItemCopyWith<$Res> implements $EquipmentBlocEventCopyWith<$Res> {
  factory _$EquipItemCopyWith(_EquipItem value, $Res Function(_EquipItem) _then) = __$EquipItemCopyWithImpl;
@useResult
$Res call({
 EquipmentSlot slot, String itemInstanceId
});




}
/// @nodoc
class __$EquipItemCopyWithImpl<$Res>
    implements _$EquipItemCopyWith<$Res> {
  __$EquipItemCopyWithImpl(this._self, this._then);

  final _EquipItem _self;
  final $Res Function(_EquipItem) _then;

/// Create a copy of EquipmentBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slot = null,Object? itemInstanceId = null,}) {
  return _then(_EquipItem(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as EquipmentSlot,itemInstanceId: null == itemInstanceId ? _self.itemInstanceId : itemInstanceId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UnequipItem implements EquipmentBlocEvent {
  const _UnequipItem({required this.slot});
  

 final  EquipmentSlot slot;

/// Create a copy of EquipmentBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnequipItemCopyWith<_UnequipItem> get copyWith => __$UnequipItemCopyWithImpl<_UnequipItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnequipItem&&(identical(other.slot, slot) || other.slot == slot));
}


@override
int get hashCode => Object.hash(runtimeType,slot);

@override
String toString() {
  return 'EquipmentBlocEvent.unequipItem(slot: $slot)';
}


}

/// @nodoc
abstract mixin class _$UnequipItemCopyWith<$Res> implements $EquipmentBlocEventCopyWith<$Res> {
  factory _$UnequipItemCopyWith(_UnequipItem value, $Res Function(_UnequipItem) _then) = __$UnequipItemCopyWithImpl;
@useResult
$Res call({
 EquipmentSlot slot
});




}
/// @nodoc
class __$UnequipItemCopyWithImpl<$Res>
    implements _$UnequipItemCopyWith<$Res> {
  __$UnequipItemCopyWithImpl(this._self, this._then);

  final _UnequipItem _self;
  final $Res Function(_UnequipItem) _then;

/// Create a copy of EquipmentBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slot = null,}) {
  return _then(_UnequipItem(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as EquipmentSlot,
  ));
}


}

/// @nodoc
mixin _$EquipmentBlocState {

 EquipmentBlocStatus get blocStatus; List<EquippedItem> get loadout; List<InventoryItemViewData> get inventory; Set<String> get inFlightItemIds;
/// Create a copy of EquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentBlocStateCopyWith<EquipmentBlocState> get copyWith => _$EquipmentBlocStateCopyWithImpl<EquipmentBlocState>(this as EquipmentBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.loadout, loadout)&&const DeepCollectionEquality().equals(other.inventory, inventory)&&const DeepCollectionEquality().equals(other.inFlightItemIds, inFlightItemIds));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(loadout),const DeepCollectionEquality().hash(inventory),const DeepCollectionEquality().hash(inFlightItemIds));

@override
String toString() {
  return 'EquipmentBlocState(blocStatus: $blocStatus, loadout: $loadout, inventory: $inventory, inFlightItemIds: $inFlightItemIds)';
}


}

/// @nodoc
abstract mixin class $EquipmentBlocStateCopyWith<$Res>  {
  factory $EquipmentBlocStateCopyWith(EquipmentBlocState value, $Res Function(EquipmentBlocState) _then) = _$EquipmentBlocStateCopyWithImpl;
@useResult
$Res call({
 EquipmentBlocStatus blocStatus, List<EquippedItem> loadout, List<InventoryItemViewData> inventory, Set<String> inFlightItemIds
});




}
/// @nodoc
class _$EquipmentBlocStateCopyWithImpl<$Res>
    implements $EquipmentBlocStateCopyWith<$Res> {
  _$EquipmentBlocStateCopyWithImpl(this._self, this._then);

  final EquipmentBlocState _self;
  final $Res Function(EquipmentBlocState) _then;

/// Create a copy of EquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? loadout = null,Object? inventory = null,Object? inFlightItemIds = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as EquipmentBlocStatus,loadout: null == loadout ? _self.loadout : loadout // ignore: cast_nullable_to_non_nullable
as List<EquippedItem>,inventory: null == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as List<InventoryItemViewData>,inFlightItemIds: null == inFlightItemIds ? _self.inFlightItemIds : inFlightItemIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentBlocState].
extension EquipmentBlocStatePatterns on EquipmentBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentBlocState value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentBlocState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EquipmentBlocStatus blocStatus,  List<EquippedItem> loadout,  List<InventoryItemViewData> inventory,  Set<String> inFlightItemIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentBlocState() when $default != null:
return $default(_that.blocStatus,_that.loadout,_that.inventory,_that.inFlightItemIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EquipmentBlocStatus blocStatus,  List<EquippedItem> loadout,  List<InventoryItemViewData> inventory,  Set<String> inFlightItemIds)  $default,) {final _that = this;
switch (_that) {
case _EquipmentBlocState():
return $default(_that.blocStatus,_that.loadout,_that.inventory,_that.inFlightItemIds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EquipmentBlocStatus blocStatus,  List<EquippedItem> loadout,  List<InventoryItemViewData> inventory,  Set<String> inFlightItemIds)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentBlocState() when $default != null:
return $default(_that.blocStatus,_that.loadout,_that.inventory,_that.inFlightItemIds);case _:
  return null;

}
}

}

/// @nodoc


class _EquipmentBlocState implements EquipmentBlocState {
  const _EquipmentBlocState({this.blocStatus = EquipmentBlocStatus.initial, final  List<EquippedItem> loadout = const [], final  List<InventoryItemViewData> inventory = const [], final  Set<String> inFlightItemIds = const <String>{}}): _loadout = loadout,_inventory = inventory,_inFlightItemIds = inFlightItemIds;
  

@override@JsonKey() final  EquipmentBlocStatus blocStatus;
 final  List<EquippedItem> _loadout;
@override@JsonKey() List<EquippedItem> get loadout {
  if (_loadout is EqualUnmodifiableListView) return _loadout;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_loadout);
}

 final  List<InventoryItemViewData> _inventory;
@override@JsonKey() List<InventoryItemViewData> get inventory {
  if (_inventory is EqualUnmodifiableListView) return _inventory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inventory);
}

 final  Set<String> _inFlightItemIds;
@override@JsonKey() Set<String> get inFlightItemIds {
  if (_inFlightItemIds is EqualUnmodifiableSetView) return _inFlightItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightItemIds);
}


/// Create a copy of EquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentBlocStateCopyWith<_EquipmentBlocState> get copyWith => __$EquipmentBlocStateCopyWithImpl<_EquipmentBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._loadout, _loadout)&&const DeepCollectionEquality().equals(other._inventory, _inventory)&&const DeepCollectionEquality().equals(other._inFlightItemIds, _inFlightItemIds));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_loadout),const DeepCollectionEquality().hash(_inventory),const DeepCollectionEquality().hash(_inFlightItemIds));

@override
String toString() {
  return 'EquipmentBlocState(blocStatus: $blocStatus, loadout: $loadout, inventory: $inventory, inFlightItemIds: $inFlightItemIds)';
}


}

/// @nodoc
abstract mixin class _$EquipmentBlocStateCopyWith<$Res> implements $EquipmentBlocStateCopyWith<$Res> {
  factory _$EquipmentBlocStateCopyWith(_EquipmentBlocState value, $Res Function(_EquipmentBlocState) _then) = __$EquipmentBlocStateCopyWithImpl;
@override @useResult
$Res call({
 EquipmentBlocStatus blocStatus, List<EquippedItem> loadout, List<InventoryItemViewData> inventory, Set<String> inFlightItemIds
});




}
/// @nodoc
class __$EquipmentBlocStateCopyWithImpl<$Res>
    implements _$EquipmentBlocStateCopyWith<$Res> {
  __$EquipmentBlocStateCopyWithImpl(this._self, this._then);

  final _EquipmentBlocState _self;
  final $Res Function(_EquipmentBlocState) _then;

/// Create a copy of EquipmentBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? loadout = null,Object? inventory = null,Object? inFlightItemIds = null,}) {
  return _then(_EquipmentBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as EquipmentBlocStatus,loadout: null == loadout ? _self._loadout : loadout // ignore: cast_nullable_to_non_nullable
as List<EquippedItem>,inventory: null == inventory ? _self._inventory : inventory // ignore: cast_nullable_to_non_nullable
as List<InventoryItemViewData>,inFlightItemIds: null == inFlightItemIds ? _self._inFlightItemIds : inFlightItemIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
