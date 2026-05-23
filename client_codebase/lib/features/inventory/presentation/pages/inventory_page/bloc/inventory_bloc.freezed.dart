// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InventoryBlocEvent()';
}


}

/// @nodoc
class $InventoryBlocEventCopyWith<$Res>  {
$InventoryBlocEventCopyWith(InventoryBlocEvent _, $Res Function(InventoryBlocEvent) __);
}


/// Adds pattern-matching-related methods to [InventoryBlocEvent].
extension InventoryBlocEventPatterns on InventoryBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchInventory value)?  watchInventory,TResult Function( _RetryWatch value)?  retryWatch,TResult Function( _RemoveConfirmed value)?  removeConfirmed,TResult Function( _SellConfirmed value)?  sellConfirmed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchInventory() when watchInventory != null:
return watchInventory(_that);case _RetryWatch() when retryWatch != null:
return retryWatch(_that);case _RemoveConfirmed() when removeConfirmed != null:
return removeConfirmed(_that);case _SellConfirmed() when sellConfirmed != null:
return sellConfirmed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchInventory value)  watchInventory,required TResult Function( _RetryWatch value)  retryWatch,required TResult Function( _RemoveConfirmed value)  removeConfirmed,required TResult Function( _SellConfirmed value)  sellConfirmed,}){
final _that = this;
switch (_that) {
case _WatchInventory():
return watchInventory(_that);case _RetryWatch():
return retryWatch(_that);case _RemoveConfirmed():
return removeConfirmed(_that);case _SellConfirmed():
return sellConfirmed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchInventory value)?  watchInventory,TResult? Function( _RetryWatch value)?  retryWatch,TResult? Function( _RemoveConfirmed value)?  removeConfirmed,TResult? Function( _SellConfirmed value)?  sellConfirmed,}){
final _that = this;
switch (_that) {
case _WatchInventory() when watchInventory != null:
return watchInventory(_that);case _RetryWatch() when retryWatch != null:
return retryWatch(_that);case _RemoveConfirmed() when removeConfirmed != null:
return removeConfirmed(_that);case _SellConfirmed() when sellConfirmed != null:
return sellConfirmed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchInventory,TResult Function()?  retryWatch,TResult Function( String itemId,  String itemName)?  removeConfirmed,TResult Function( String itemId,  String itemName,  int sellPrice)?  sellConfirmed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchInventory() when watchInventory != null:
return watchInventory();case _RetryWatch() when retryWatch != null:
return retryWatch();case _RemoveConfirmed() when removeConfirmed != null:
return removeConfirmed(_that.itemId,_that.itemName);case _SellConfirmed() when sellConfirmed != null:
return sellConfirmed(_that.itemId,_that.itemName,_that.sellPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchInventory,required TResult Function()  retryWatch,required TResult Function( String itemId,  String itemName)  removeConfirmed,required TResult Function( String itemId,  String itemName,  int sellPrice)  sellConfirmed,}) {final _that = this;
switch (_that) {
case _WatchInventory():
return watchInventory();case _RetryWatch():
return retryWatch();case _RemoveConfirmed():
return removeConfirmed(_that.itemId,_that.itemName);case _SellConfirmed():
return sellConfirmed(_that.itemId,_that.itemName,_that.sellPrice);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchInventory,TResult? Function()?  retryWatch,TResult? Function( String itemId,  String itemName)?  removeConfirmed,TResult? Function( String itemId,  String itemName,  int sellPrice)?  sellConfirmed,}) {final _that = this;
switch (_that) {
case _WatchInventory() when watchInventory != null:
return watchInventory();case _RetryWatch() when retryWatch != null:
return retryWatch();case _RemoveConfirmed() when removeConfirmed != null:
return removeConfirmed(_that.itemId,_that.itemName);case _SellConfirmed() when sellConfirmed != null:
return sellConfirmed(_that.itemId,_that.itemName,_that.sellPrice);case _:
  return null;

}
}

}

/// @nodoc


class _WatchInventory implements InventoryBlocEvent {
  const _WatchInventory();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchInventory);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InventoryBlocEvent.watchInventory()';
}


}




/// @nodoc


class _RetryWatch implements InventoryBlocEvent {
  const _RetryWatch();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetryWatch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InventoryBlocEvent.retryWatch()';
}


}




/// @nodoc


class _RemoveConfirmed implements InventoryBlocEvent {
  const _RemoveConfirmed({required this.itemId, required this.itemName});
  

 final  String itemId;
 final  String itemName;

/// Create a copy of InventoryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveConfirmedCopyWith<_RemoveConfirmed> get copyWith => __$RemoveConfirmedCopyWithImpl<_RemoveConfirmed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveConfirmed&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName));
}


@override
int get hashCode => Object.hash(runtimeType,itemId,itemName);

@override
String toString() {
  return 'InventoryBlocEvent.removeConfirmed(itemId: $itemId, itemName: $itemName)';
}


}

/// @nodoc
abstract mixin class _$RemoveConfirmedCopyWith<$Res> implements $InventoryBlocEventCopyWith<$Res> {
  factory _$RemoveConfirmedCopyWith(_RemoveConfirmed value, $Res Function(_RemoveConfirmed) _then) = __$RemoveConfirmedCopyWithImpl;
@useResult
$Res call({
 String itemId, String itemName
});




}
/// @nodoc
class __$RemoveConfirmedCopyWithImpl<$Res>
    implements _$RemoveConfirmedCopyWith<$Res> {
  __$RemoveConfirmedCopyWithImpl(this._self, this._then);

  final _RemoveConfirmed _self;
  final $Res Function(_RemoveConfirmed) _then;

/// Create a copy of InventoryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? itemName = null,}) {
  return _then(_RemoveConfirmed(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SellConfirmed implements InventoryBlocEvent {
  const _SellConfirmed({required this.itemId, required this.itemName, required this.sellPrice});
  

 final  String itemId;
 final  String itemName;
 final  int sellPrice;

/// Create a copy of InventoryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SellConfirmedCopyWith<_SellConfirmed> get copyWith => __$SellConfirmedCopyWithImpl<_SellConfirmed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SellConfirmed&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.sellPrice, sellPrice) || other.sellPrice == sellPrice));
}


@override
int get hashCode => Object.hash(runtimeType,itemId,itemName,sellPrice);

@override
String toString() {
  return 'InventoryBlocEvent.sellConfirmed(itemId: $itemId, itemName: $itemName, sellPrice: $sellPrice)';
}


}

/// @nodoc
abstract mixin class _$SellConfirmedCopyWith<$Res> implements $InventoryBlocEventCopyWith<$Res> {
  factory _$SellConfirmedCopyWith(_SellConfirmed value, $Res Function(_SellConfirmed) _then) = __$SellConfirmedCopyWithImpl;
@useResult
$Res call({
 String itemId, String itemName, int sellPrice
});




}
/// @nodoc
class __$SellConfirmedCopyWithImpl<$Res>
    implements _$SellConfirmedCopyWith<$Res> {
  __$SellConfirmedCopyWithImpl(this._self, this._then);

  final _SellConfirmed _self;
  final $Res Function(_SellConfirmed) _then;

/// Create a copy of InventoryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? itemName = null,Object? sellPrice = null,}) {
  return _then(_SellConfirmed(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,sellPrice: null == sellPrice ? _self.sellPrice : sellPrice // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$InventoryBlocState {

 InventoryBlocStatus get blocStatus; List<InventoryItemViewData> get items; Set<String> get inFlightItemIds; String? get lastActionErrorItemId;
/// Create a copy of InventoryBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryBlocStateCopyWith<InventoryBlocState> get copyWith => _$InventoryBlocStateCopyWithImpl<InventoryBlocState>(this as InventoryBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.inFlightItemIds, inFlightItemIds)&&(identical(other.lastActionErrorItemId, lastActionErrorItemId) || other.lastActionErrorItemId == lastActionErrorItemId));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(inFlightItemIds),lastActionErrorItemId);

@override
String toString() {
  return 'InventoryBlocState(blocStatus: $blocStatus, items: $items, inFlightItemIds: $inFlightItemIds, lastActionErrorItemId: $lastActionErrorItemId)';
}


}

/// @nodoc
abstract mixin class $InventoryBlocStateCopyWith<$Res>  {
  factory $InventoryBlocStateCopyWith(InventoryBlocState value, $Res Function(InventoryBlocState) _then) = _$InventoryBlocStateCopyWithImpl;
@useResult
$Res call({
 InventoryBlocStatus blocStatus, List<InventoryItemViewData> items, Set<String> inFlightItemIds, String? lastActionErrorItemId
});




}
/// @nodoc
class _$InventoryBlocStateCopyWithImpl<$Res>
    implements $InventoryBlocStateCopyWith<$Res> {
  _$InventoryBlocStateCopyWithImpl(this._self, this._then);

  final InventoryBlocState _self;
  final $Res Function(InventoryBlocState) _then;

/// Create a copy of InventoryBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? items = null,Object? inFlightItemIds = null,Object? lastActionErrorItemId = freezed,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as InventoryBlocStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<InventoryItemViewData>,inFlightItemIds: null == inFlightItemIds ? _self.inFlightItemIds : inFlightItemIds // ignore: cast_nullable_to_non_nullable
as Set<String>,lastActionErrorItemId: freezed == lastActionErrorItemId ? _self.lastActionErrorItemId : lastActionErrorItemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryBlocState].
extension InventoryBlocStatePatterns on InventoryBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryBlocState value)  $default,){
final _that = this;
switch (_that) {
case _InventoryBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryBlocStatus blocStatus,  List<InventoryItemViewData> items,  Set<String> inFlightItemIds,  String? lastActionErrorItemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryBlocState() when $default != null:
return $default(_that.blocStatus,_that.items,_that.inFlightItemIds,_that.lastActionErrorItemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryBlocStatus blocStatus,  List<InventoryItemViewData> items,  Set<String> inFlightItemIds,  String? lastActionErrorItemId)  $default,) {final _that = this;
switch (_that) {
case _InventoryBlocState():
return $default(_that.blocStatus,_that.items,_that.inFlightItemIds,_that.lastActionErrorItemId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryBlocStatus blocStatus,  List<InventoryItemViewData> items,  Set<String> inFlightItemIds,  String? lastActionErrorItemId)?  $default,) {final _that = this;
switch (_that) {
case _InventoryBlocState() when $default != null:
return $default(_that.blocStatus,_that.items,_that.inFlightItemIds,_that.lastActionErrorItemId);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryBlocState implements InventoryBlocState {
  const _InventoryBlocState({this.blocStatus = InventoryBlocStatus.loading, final  List<InventoryItemViewData> items = const [], final  Set<String> inFlightItemIds = const <String>{}, this.lastActionErrorItemId}): _items = items,_inFlightItemIds = inFlightItemIds;
  

@override@JsonKey() final  InventoryBlocStatus blocStatus;
 final  List<InventoryItemViewData> _items;
@override@JsonKey() List<InventoryItemViewData> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  Set<String> _inFlightItemIds;
@override@JsonKey() Set<String> get inFlightItemIds {
  if (_inFlightItemIds is EqualUnmodifiableSetView) return _inFlightItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightItemIds);
}

@override final  String? lastActionErrorItemId;

/// Create a copy of InventoryBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryBlocStateCopyWith<_InventoryBlocState> get copyWith => __$InventoryBlocStateCopyWithImpl<_InventoryBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._inFlightItemIds, _inFlightItemIds)&&(identical(other.lastActionErrorItemId, lastActionErrorItemId) || other.lastActionErrorItemId == lastActionErrorItemId));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_inFlightItemIds),lastActionErrorItemId);

@override
String toString() {
  return 'InventoryBlocState(blocStatus: $blocStatus, items: $items, inFlightItemIds: $inFlightItemIds, lastActionErrorItemId: $lastActionErrorItemId)';
}


}

/// @nodoc
abstract mixin class _$InventoryBlocStateCopyWith<$Res> implements $InventoryBlocStateCopyWith<$Res> {
  factory _$InventoryBlocStateCopyWith(_InventoryBlocState value, $Res Function(_InventoryBlocState) _then) = __$InventoryBlocStateCopyWithImpl;
@override @useResult
$Res call({
 InventoryBlocStatus blocStatus, List<InventoryItemViewData> items, Set<String> inFlightItemIds, String? lastActionErrorItemId
});




}
/// @nodoc
class __$InventoryBlocStateCopyWithImpl<$Res>
    implements _$InventoryBlocStateCopyWith<$Res> {
  __$InventoryBlocStateCopyWithImpl(this._self, this._then);

  final _InventoryBlocState _self;
  final $Res Function(_InventoryBlocState) _then;

/// Create a copy of InventoryBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? items = null,Object? inFlightItemIds = null,Object? lastActionErrorItemId = freezed,}) {
  return _then(_InventoryBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as InventoryBlocStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<InventoryItemViewData>,inFlightItemIds: null == inFlightItemIds ? _self._inFlightItemIds : inFlightItemIds // ignore: cast_nullable_to_non_nullable
as Set<String>,lastActionErrorItemId: freezed == lastActionErrorItemId ? _self.lastActionErrorItemId : lastActionErrorItemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
