// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishlistBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WishlistBlocEvent()';
}


}

/// @nodoc
class $WishlistBlocEventCopyWith<$Res>  {
$WishlistBlocEventCopyWith(WishlistBlocEvent _, $Res Function(WishlistBlocEvent) __);
}


/// Adds pattern-matching-related methods to [WishlistBlocEvent].
extension WishlistBlocEventPatterns on WishlistBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchItems value)?  watchItems,TResult Function( _BuyItem value)?  buyItem,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchItems() when watchItems != null:
return watchItems(_that);case _BuyItem() when buyItem != null:
return buyItem(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchItems value)  watchItems,required TResult Function( _BuyItem value)  buyItem,}){
final _that = this;
switch (_that) {
case _WatchItems():
return watchItems(_that);case _BuyItem():
return buyItem(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchItems value)?  watchItems,TResult? Function( _BuyItem value)?  buyItem,}){
final _that = this;
switch (_that) {
case _WatchItems() when watchItems != null:
return watchItems(_that);case _BuyItem() when buyItem != null:
return buyItem(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchItems,TResult Function( String itemId)?  buyItem,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchItems() when watchItems != null:
return watchItems();case _BuyItem() when buyItem != null:
return buyItem(_that.itemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchItems,required TResult Function( String itemId)  buyItem,}) {final _that = this;
switch (_that) {
case _WatchItems():
return watchItems();case _BuyItem():
return buyItem(_that.itemId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchItems,TResult? Function( String itemId)?  buyItem,}) {final _that = this;
switch (_that) {
case _WatchItems() when watchItems != null:
return watchItems();case _BuyItem() when buyItem != null:
return buyItem(_that.itemId);case _:
  return null;

}
}

}

/// @nodoc


class _WatchItems implements WishlistBlocEvent {
  const _WatchItems();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchItems);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WishlistBlocEvent.watchItems()';
}


}




/// @nodoc


class _BuyItem implements WishlistBlocEvent {
  const _BuyItem(this.itemId);
  

 final  String itemId;

/// Create a copy of WishlistBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuyItemCopyWith<_BuyItem> get copyWith => __$BuyItemCopyWithImpl<_BuyItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuyItem&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode => Object.hash(runtimeType,itemId);

@override
String toString() {
  return 'WishlistBlocEvent.buyItem(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class _$BuyItemCopyWith<$Res> implements $WishlistBlocEventCopyWith<$Res> {
  factory _$BuyItemCopyWith(_BuyItem value, $Res Function(_BuyItem) _then) = __$BuyItemCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class __$BuyItemCopyWithImpl<$Res>
    implements _$BuyItemCopyWith<$Res> {
  __$BuyItemCopyWithImpl(this._self, this._then);

  final _BuyItem _self;
  final $Res Function(_BuyItem) _then;

/// Create a copy of WishlistBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(_BuyItem(
null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WishlistBlocState {

 WishlistBlocStatus get blocStatus; List<WishlistItem> get items;
/// Create a copy of WishlistBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistBlocStateCopyWith<WishlistBlocState> get copyWith => _$WishlistBlocStateCopyWithImpl<WishlistBlocState>(this as WishlistBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'WishlistBlocState(blocStatus: $blocStatus, items: $items)';
}


}

/// @nodoc
abstract mixin class $WishlistBlocStateCopyWith<$Res>  {
  factory $WishlistBlocStateCopyWith(WishlistBlocState value, $Res Function(WishlistBlocState) _then) = _$WishlistBlocStateCopyWithImpl;
@useResult
$Res call({
 WishlistBlocStatus blocStatus, List<WishlistItem> items
});




}
/// @nodoc
class _$WishlistBlocStateCopyWithImpl<$Res>
    implements $WishlistBlocStateCopyWith<$Res> {
  _$WishlistBlocStateCopyWithImpl(this._self, this._then);

  final WishlistBlocState _self;
  final $Res Function(WishlistBlocState) _then;

/// Create a copy of WishlistBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? items = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as WishlistBlocStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WishlistItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistBlocState].
extension WishlistBlocStatePatterns on WishlistBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistBlocState value)  $default,){
final _that = this;
switch (_that) {
case _WishlistBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WishlistBlocStatus blocStatus,  List<WishlistItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistBlocState() when $default != null:
return $default(_that.blocStatus,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WishlistBlocStatus blocStatus,  List<WishlistItem> items)  $default,) {final _that = this;
switch (_that) {
case _WishlistBlocState():
return $default(_that.blocStatus,_that.items);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WishlistBlocStatus blocStatus,  List<WishlistItem> items)?  $default,) {final _that = this;
switch (_that) {
case _WishlistBlocState() when $default != null:
return $default(_that.blocStatus,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _WishlistBlocState implements WishlistBlocState {
  const _WishlistBlocState({this.blocStatus = WishlistBlocStatus.loading, final  List<WishlistItem> items = const []}): _items = items;
  

@override@JsonKey() final  WishlistBlocStatus blocStatus;
 final  List<WishlistItem> _items;
@override@JsonKey() List<WishlistItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of WishlistBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistBlocStateCopyWith<_WishlistBlocState> get copyWith => __$WishlistBlocStateCopyWithImpl<_WishlistBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'WishlistBlocState(blocStatus: $blocStatus, items: $items)';
}


}

/// @nodoc
abstract mixin class _$WishlistBlocStateCopyWith<$Res> implements $WishlistBlocStateCopyWith<$Res> {
  factory _$WishlistBlocStateCopyWith(_WishlistBlocState value, $Res Function(_WishlistBlocState) _then) = __$WishlistBlocStateCopyWithImpl;
@override @useResult
$Res call({
 WishlistBlocStatus blocStatus, List<WishlistItem> items
});




}
/// @nodoc
class __$WishlistBlocStateCopyWithImpl<$Res>
    implements _$WishlistBlocStateCopyWith<$Res> {
  __$WishlistBlocStateCopyWithImpl(this._self, this._then);

  final _WishlistBlocState _self;
  final $Res Function(_WishlistBlocState) _then;

/// Create a copy of WishlistBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? items = null,}) {
  return _then(_WishlistBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as WishlistBlocStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WishlistItem>,
  ));
}


}

// dart format on
