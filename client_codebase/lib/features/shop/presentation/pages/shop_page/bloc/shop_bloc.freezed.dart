// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shop_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShopBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShopBlocEvent()';
}


}

/// @nodoc
class $ShopBlocEventCopyWith<$Res>  {
$ShopBlocEventCopyWith(ShopBlocEvent _, $Res Function(ShopBlocEvent) __);
}


/// Adds pattern-matching-related methods to [ShopBlocEvent].
extension ShopBlocEventPatterns on ShopBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchShopItems value)?  watchShopItems,TResult Function( _RetryWatch value)?  retryWatch,TResult Function( _BuyItem value)?  buyItem,TResult Function( _RerollShop value)?  rerollShop,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchShopItems() when watchShopItems != null:
return watchShopItems(_that);case _RetryWatch() when retryWatch != null:
return retryWatch(_that);case _BuyItem() when buyItem != null:
return buyItem(_that);case _RerollShop() when rerollShop != null:
return rerollShop(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchShopItems value)  watchShopItems,required TResult Function( _RetryWatch value)  retryWatch,required TResult Function( _BuyItem value)  buyItem,required TResult Function( _RerollShop value)  rerollShop,}){
final _that = this;
switch (_that) {
case _WatchShopItems():
return watchShopItems(_that);case _RetryWatch():
return retryWatch(_that);case _BuyItem():
return buyItem(_that);case _RerollShop():
return rerollShop(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchShopItems value)?  watchShopItems,TResult? Function( _RetryWatch value)?  retryWatch,TResult? Function( _BuyItem value)?  buyItem,TResult? Function( _RerollShop value)?  rerollShop,}){
final _that = this;
switch (_that) {
case _WatchShopItems() when watchShopItems != null:
return watchShopItems(_that);case _RetryWatch() when retryWatch != null:
return retryWatch(_that);case _BuyItem() when buyItem != null:
return buyItem(_that);case _RerollShop() when rerollShop != null:
return rerollShop(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchShopItems,TResult Function()?  retryWatch,TResult Function( String itemId,  String itemName,  int buyPrice)?  buyItem,TResult Function()?  rerollShop,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchShopItems() when watchShopItems != null:
return watchShopItems();case _RetryWatch() when retryWatch != null:
return retryWatch();case _BuyItem() when buyItem != null:
return buyItem(_that.itemId,_that.itemName,_that.buyPrice);case _RerollShop() when rerollShop != null:
return rerollShop();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchShopItems,required TResult Function()  retryWatch,required TResult Function( String itemId,  String itemName,  int buyPrice)  buyItem,required TResult Function()  rerollShop,}) {final _that = this;
switch (_that) {
case _WatchShopItems():
return watchShopItems();case _RetryWatch():
return retryWatch();case _BuyItem():
return buyItem(_that.itemId,_that.itemName,_that.buyPrice);case _RerollShop():
return rerollShop();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchShopItems,TResult? Function()?  retryWatch,TResult? Function( String itemId,  String itemName,  int buyPrice)?  buyItem,TResult? Function()?  rerollShop,}) {final _that = this;
switch (_that) {
case _WatchShopItems() when watchShopItems != null:
return watchShopItems();case _RetryWatch() when retryWatch != null:
return retryWatch();case _BuyItem() when buyItem != null:
return buyItem(_that.itemId,_that.itemName,_that.buyPrice);case _RerollShop() when rerollShop != null:
return rerollShop();case _:
  return null;

}
}

}

/// @nodoc


class _WatchShopItems implements ShopBlocEvent {
  const _WatchShopItems();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchShopItems);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShopBlocEvent.watchShopItems()';
}


}




/// @nodoc


class _RetryWatch implements ShopBlocEvent {
  const _RetryWatch();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetryWatch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShopBlocEvent.retryWatch()';
}


}




/// @nodoc


class _BuyItem implements ShopBlocEvent {
  const _BuyItem({required this.itemId, required this.itemName, required this.buyPrice});
  

 final  String itemId;
 final  String itemName;
 final  int buyPrice;

/// Create a copy of ShopBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuyItemCopyWith<_BuyItem> get copyWith => __$BuyItemCopyWithImpl<_BuyItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuyItem&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice));
}


@override
int get hashCode => Object.hash(runtimeType,itemId,itemName,buyPrice);

@override
String toString() {
  return 'ShopBlocEvent.buyItem(itemId: $itemId, itemName: $itemName, buyPrice: $buyPrice)';
}


}

/// @nodoc
abstract mixin class _$BuyItemCopyWith<$Res> implements $ShopBlocEventCopyWith<$Res> {
  factory _$BuyItemCopyWith(_BuyItem value, $Res Function(_BuyItem) _then) = __$BuyItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String itemName, int buyPrice
});




}
/// @nodoc
class __$BuyItemCopyWithImpl<$Res>
    implements _$BuyItemCopyWith<$Res> {
  __$BuyItemCopyWithImpl(this._self, this._then);

  final _BuyItem _self;
  final $Res Function(_BuyItem) _then;

/// Create a copy of ShopBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? itemName = null,Object? buyPrice = null,}) {
  return _then(_BuyItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,buyPrice: null == buyPrice ? _self.buyPrice : buyPrice // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _RerollShop implements ShopBlocEvent {
  const _RerollShop();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RerollShop);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShopBlocEvent.rerollShop()';
}


}




/// @nodoc
mixin _$ShopBlocState {

 ShopBlocStatus get blocStatus; List<ShopItemViewData> get items; Set<String> get inFlightItemIds; bool get isRerolling; String? get lastActionErrorItemId; DateTime? get nextRefreshTime;
/// Create a copy of ShopBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopBlocStateCopyWith<ShopBlocState> get copyWith => _$ShopBlocStateCopyWithImpl<ShopBlocState>(this as ShopBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.inFlightItemIds, inFlightItemIds)&&(identical(other.isRerolling, isRerolling) || other.isRerolling == isRerolling)&&(identical(other.lastActionErrorItemId, lastActionErrorItemId) || other.lastActionErrorItemId == lastActionErrorItemId)&&(identical(other.nextRefreshTime, nextRefreshTime) || other.nextRefreshTime == nextRefreshTime));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(inFlightItemIds),isRerolling,lastActionErrorItemId,nextRefreshTime);

@override
String toString() {
  return 'ShopBlocState(blocStatus: $blocStatus, items: $items, inFlightItemIds: $inFlightItemIds, isRerolling: $isRerolling, lastActionErrorItemId: $lastActionErrorItemId, nextRefreshTime: $nextRefreshTime)';
}


}

/// @nodoc
abstract mixin class $ShopBlocStateCopyWith<$Res>  {
  factory $ShopBlocStateCopyWith(ShopBlocState value, $Res Function(ShopBlocState) _then) = _$ShopBlocStateCopyWithImpl;
@useResult
$Res call({
 ShopBlocStatus blocStatus, List<ShopItemViewData> items, Set<String> inFlightItemIds, bool isRerolling, String? lastActionErrorItemId, DateTime? nextRefreshTime
});




}
/// @nodoc
class _$ShopBlocStateCopyWithImpl<$Res>
    implements $ShopBlocStateCopyWith<$Res> {
  _$ShopBlocStateCopyWithImpl(this._self, this._then);

  final ShopBlocState _self;
  final $Res Function(ShopBlocState) _then;

/// Create a copy of ShopBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? items = null,Object? inFlightItemIds = null,Object? isRerolling = null,Object? lastActionErrorItemId = freezed,Object? nextRefreshTime = freezed,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as ShopBlocStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ShopItemViewData>,inFlightItemIds: null == inFlightItemIds ? _self.inFlightItemIds : inFlightItemIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isRerolling: null == isRerolling ? _self.isRerolling : isRerolling // ignore: cast_nullable_to_non_nullable
as bool,lastActionErrorItemId: freezed == lastActionErrorItemId ? _self.lastActionErrorItemId : lastActionErrorItemId // ignore: cast_nullable_to_non_nullable
as String?,nextRefreshTime: freezed == nextRefreshTime ? _self.nextRefreshTime : nextRefreshTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopBlocState].
extension ShopBlocStatePatterns on ShopBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopBlocState value)  $default,){
final _that = this;
switch (_that) {
case _ShopBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _ShopBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ShopBlocStatus blocStatus,  List<ShopItemViewData> items,  Set<String> inFlightItemIds,  bool isRerolling,  String? lastActionErrorItemId,  DateTime? nextRefreshTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopBlocState() when $default != null:
return $default(_that.blocStatus,_that.items,_that.inFlightItemIds,_that.isRerolling,_that.lastActionErrorItemId,_that.nextRefreshTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ShopBlocStatus blocStatus,  List<ShopItemViewData> items,  Set<String> inFlightItemIds,  bool isRerolling,  String? lastActionErrorItemId,  DateTime? nextRefreshTime)  $default,) {final _that = this;
switch (_that) {
case _ShopBlocState():
return $default(_that.blocStatus,_that.items,_that.inFlightItemIds,_that.isRerolling,_that.lastActionErrorItemId,_that.nextRefreshTime);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ShopBlocStatus blocStatus,  List<ShopItemViewData> items,  Set<String> inFlightItemIds,  bool isRerolling,  String? lastActionErrorItemId,  DateTime? nextRefreshTime)?  $default,) {final _that = this;
switch (_that) {
case _ShopBlocState() when $default != null:
return $default(_that.blocStatus,_that.items,_that.inFlightItemIds,_that.isRerolling,_that.lastActionErrorItemId,_that.nextRefreshTime);case _:
  return null;

}
}

}

/// @nodoc


class _ShopBlocState implements ShopBlocState {
  const _ShopBlocState({this.blocStatus = ShopBlocStatus.loading, final  List<ShopItemViewData> items = const [], final  Set<String> inFlightItemIds = const <String>{}, this.isRerolling = false, this.lastActionErrorItemId, this.nextRefreshTime}): _items = items,_inFlightItemIds = inFlightItemIds;
  

@override@JsonKey() final  ShopBlocStatus blocStatus;
 final  List<ShopItemViewData> _items;
@override@JsonKey() List<ShopItemViewData> get items {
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

@override@JsonKey() final  bool isRerolling;
@override final  String? lastActionErrorItemId;
@override final  DateTime? nextRefreshTime;

/// Create a copy of ShopBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopBlocStateCopyWith<_ShopBlocState> get copyWith => __$ShopBlocStateCopyWithImpl<_ShopBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._inFlightItemIds, _inFlightItemIds)&&(identical(other.isRerolling, isRerolling) || other.isRerolling == isRerolling)&&(identical(other.lastActionErrorItemId, lastActionErrorItemId) || other.lastActionErrorItemId == lastActionErrorItemId)&&(identical(other.nextRefreshTime, nextRefreshTime) || other.nextRefreshTime == nextRefreshTime));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_inFlightItemIds),isRerolling,lastActionErrorItemId,nextRefreshTime);

@override
String toString() {
  return 'ShopBlocState(blocStatus: $blocStatus, items: $items, inFlightItemIds: $inFlightItemIds, isRerolling: $isRerolling, lastActionErrorItemId: $lastActionErrorItemId, nextRefreshTime: $nextRefreshTime)';
}


}

/// @nodoc
abstract mixin class _$ShopBlocStateCopyWith<$Res> implements $ShopBlocStateCopyWith<$Res> {
  factory _$ShopBlocStateCopyWith(_ShopBlocState value, $Res Function(_ShopBlocState) _then) = __$ShopBlocStateCopyWithImpl;
@override @useResult
$Res call({
 ShopBlocStatus blocStatus, List<ShopItemViewData> items, Set<String> inFlightItemIds, bool isRerolling, String? lastActionErrorItemId, DateTime? nextRefreshTime
});




}
/// @nodoc
class __$ShopBlocStateCopyWithImpl<$Res>
    implements _$ShopBlocStateCopyWith<$Res> {
  __$ShopBlocStateCopyWithImpl(this._self, this._then);

  final _ShopBlocState _self;
  final $Res Function(_ShopBlocState) _then;

/// Create a copy of ShopBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? items = null,Object? inFlightItemIds = null,Object? isRerolling = null,Object? lastActionErrorItemId = freezed,Object? nextRefreshTime = freezed,}) {
  return _then(_ShopBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as ShopBlocStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ShopItemViewData>,inFlightItemIds: null == inFlightItemIds ? _self._inFlightItemIds : inFlightItemIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isRerolling: null == isRerolling ? _self.isRerolling : isRerolling // ignore: cast_nullable_to_non_nullable
as bool,lastActionErrorItemId: freezed == lastActionErrorItemId ? _self.lastActionErrorItemId : lastActionErrorItemId // ignore: cast_nullable_to_non_nullable
as String?,nextRefreshTime: freezed == nextRefreshTime ? _self.nextRefreshTime : nextRefreshTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
