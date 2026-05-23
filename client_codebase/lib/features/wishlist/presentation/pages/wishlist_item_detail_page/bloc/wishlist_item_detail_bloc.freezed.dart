// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_item_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishlistItemDetailBlocEvent {

 String get itemId;
/// Create a copy of WishlistItemDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistItemDetailBlocEventCopyWith<WishlistItemDetailBlocEvent> get copyWith => _$WishlistItemDetailBlocEventCopyWithImpl<WishlistItemDetailBlocEvent>(this as WishlistItemDetailBlocEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistItemDetailBlocEvent&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode => Object.hash(runtimeType,itemId);

@override
String toString() {
  return 'WishlistItemDetailBlocEvent(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class $WishlistItemDetailBlocEventCopyWith<$Res>  {
  factory $WishlistItemDetailBlocEventCopyWith(WishlistItemDetailBlocEvent value, $Res Function(WishlistItemDetailBlocEvent) _then) = _$WishlistItemDetailBlocEventCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$WishlistItemDetailBlocEventCopyWithImpl<$Res>
    implements $WishlistItemDetailBlocEventCopyWith<$Res> {
  _$WishlistItemDetailBlocEventCopyWithImpl(this._self, this._then);

  final WishlistItemDetailBlocEvent _self;
  final $Res Function(WishlistItemDetailBlocEvent) _then;

/// Create a copy of WishlistItemDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,}) {
  return _then(_self.copyWith(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistItemDetailBlocEvent].
extension WishlistItemDetailBlocEventPatterns on WishlistItemDetailBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchItem value)?  watchItem,TResult Function( _BuyItem value)?  buyItem,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchItem() when watchItem != null:
return watchItem(_that);case _BuyItem() when buyItem != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchItem value)  watchItem,required TResult Function( _BuyItem value)  buyItem,}){
final _that = this;
switch (_that) {
case _WatchItem():
return watchItem(_that);case _BuyItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchItem value)?  watchItem,TResult? Function( _BuyItem value)?  buyItem,}){
final _that = this;
switch (_that) {
case _WatchItem() when watchItem != null:
return watchItem(_that);case _BuyItem() when buyItem != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String itemId)?  watchItem,TResult Function( String itemId)?  buyItem,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchItem() when watchItem != null:
return watchItem(_that.itemId);case _BuyItem() when buyItem != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String itemId)  watchItem,required TResult Function( String itemId)  buyItem,}) {final _that = this;
switch (_that) {
case _WatchItem():
return watchItem(_that.itemId);case _BuyItem():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String itemId)?  watchItem,TResult? Function( String itemId)?  buyItem,}) {final _that = this;
switch (_that) {
case _WatchItem() when watchItem != null:
return watchItem(_that.itemId);case _BuyItem() when buyItem != null:
return buyItem(_that.itemId);case _:
  return null;

}
}

}

/// @nodoc


class _WatchItem implements WishlistItemDetailBlocEvent {
  const _WatchItem(this.itemId);
  

@override final  String itemId;

/// Create a copy of WishlistItemDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchItemCopyWith<_WatchItem> get copyWith => __$WatchItemCopyWithImpl<_WatchItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchItem&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode => Object.hash(runtimeType,itemId);

@override
String toString() {
  return 'WishlistItemDetailBlocEvent.watchItem(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class _$WatchItemCopyWith<$Res> implements $WishlistItemDetailBlocEventCopyWith<$Res> {
  factory _$WatchItemCopyWith(_WatchItem value, $Res Function(_WatchItem) _then) = __$WatchItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId
});




}
/// @nodoc
class __$WatchItemCopyWithImpl<$Res>
    implements _$WatchItemCopyWith<$Res> {
  __$WatchItemCopyWithImpl(this._self, this._then);

  final _WatchItem _self;
  final $Res Function(_WatchItem) _then;

/// Create a copy of WishlistItemDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(_WatchItem(
null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _BuyItem implements WishlistItemDetailBlocEvent {
  const _BuyItem(this.itemId);
  

@override final  String itemId;

/// Create a copy of WishlistItemDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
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
  return 'WishlistItemDetailBlocEvent.buyItem(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class _$BuyItemCopyWith<$Res> implements $WishlistItemDetailBlocEventCopyWith<$Res> {
  factory _$BuyItemCopyWith(_BuyItem value, $Res Function(_BuyItem) _then) = __$BuyItemCopyWithImpl;
@override @useResult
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

/// Create a copy of WishlistItemDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(_BuyItem(
null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WishlistItemDetailBlocState {

 WishlistItemDetailBlocStatus get blocStatus; WishlistItem? get item; int get currentSilver; bool get isBuying;
/// Create a copy of WishlistItemDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistItemDetailBlocStateCopyWith<WishlistItemDetailBlocState> get copyWith => _$WishlistItemDetailBlocStateCopyWithImpl<WishlistItemDetailBlocState>(this as WishlistItemDetailBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistItemDetailBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.item, item) || other.item == item)&&(identical(other.currentSilver, currentSilver) || other.currentSilver == currentSilver)&&(identical(other.isBuying, isBuying) || other.isBuying == isBuying));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,item,currentSilver,isBuying);

@override
String toString() {
  return 'WishlistItemDetailBlocState(blocStatus: $blocStatus, item: $item, currentSilver: $currentSilver, isBuying: $isBuying)';
}


}

/// @nodoc
abstract mixin class $WishlistItemDetailBlocStateCopyWith<$Res>  {
  factory $WishlistItemDetailBlocStateCopyWith(WishlistItemDetailBlocState value, $Res Function(WishlistItemDetailBlocState) _then) = _$WishlistItemDetailBlocStateCopyWithImpl;
@useResult
$Res call({
 WishlistItemDetailBlocStatus blocStatus, WishlistItem? item, int currentSilver, bool isBuying
});


$WishlistItemCopyWith<$Res>? get item;

}
/// @nodoc
class _$WishlistItemDetailBlocStateCopyWithImpl<$Res>
    implements $WishlistItemDetailBlocStateCopyWith<$Res> {
  _$WishlistItemDetailBlocStateCopyWithImpl(this._self, this._then);

  final WishlistItemDetailBlocState _self;
  final $Res Function(WishlistItemDetailBlocState) _then;

/// Create a copy of WishlistItemDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? item = freezed,Object? currentSilver = null,Object? isBuying = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as WishlistItemDetailBlocStatus,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as WishlistItem?,currentSilver: null == currentSilver ? _self.currentSilver : currentSilver // ignore: cast_nullable_to_non_nullable
as int,isBuying: null == isBuying ? _self.isBuying : isBuying // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of WishlistItemDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WishlistItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $WishlistItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [WishlistItemDetailBlocState].
extension WishlistItemDetailBlocStatePatterns on WishlistItemDetailBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistItemDetailBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistItemDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistItemDetailBlocState value)  $default,){
final _that = this;
switch (_that) {
case _WishlistItemDetailBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistItemDetailBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistItemDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WishlistItemDetailBlocStatus blocStatus,  WishlistItem? item,  int currentSilver,  bool isBuying)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistItemDetailBlocState() when $default != null:
return $default(_that.blocStatus,_that.item,_that.currentSilver,_that.isBuying);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WishlistItemDetailBlocStatus blocStatus,  WishlistItem? item,  int currentSilver,  bool isBuying)  $default,) {final _that = this;
switch (_that) {
case _WishlistItemDetailBlocState():
return $default(_that.blocStatus,_that.item,_that.currentSilver,_that.isBuying);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WishlistItemDetailBlocStatus blocStatus,  WishlistItem? item,  int currentSilver,  bool isBuying)?  $default,) {final _that = this;
switch (_that) {
case _WishlistItemDetailBlocState() when $default != null:
return $default(_that.blocStatus,_that.item,_that.currentSilver,_that.isBuying);case _:
  return null;

}
}

}

/// @nodoc


class _WishlistItemDetailBlocState implements WishlistItemDetailBlocState {
  const _WishlistItemDetailBlocState({this.blocStatus = WishlistItemDetailBlocStatus.loading, this.item, this.currentSilver = 0, this.isBuying = false});
  

@override@JsonKey() final  WishlistItemDetailBlocStatus blocStatus;
@override final  WishlistItem? item;
@override@JsonKey() final  int currentSilver;
@override@JsonKey() final  bool isBuying;

/// Create a copy of WishlistItemDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistItemDetailBlocStateCopyWith<_WishlistItemDetailBlocState> get copyWith => __$WishlistItemDetailBlocStateCopyWithImpl<_WishlistItemDetailBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistItemDetailBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.item, item) || other.item == item)&&(identical(other.currentSilver, currentSilver) || other.currentSilver == currentSilver)&&(identical(other.isBuying, isBuying) || other.isBuying == isBuying));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,item,currentSilver,isBuying);

@override
String toString() {
  return 'WishlistItemDetailBlocState(blocStatus: $blocStatus, item: $item, currentSilver: $currentSilver, isBuying: $isBuying)';
}


}

/// @nodoc
abstract mixin class _$WishlistItemDetailBlocStateCopyWith<$Res> implements $WishlistItemDetailBlocStateCopyWith<$Res> {
  factory _$WishlistItemDetailBlocStateCopyWith(_WishlistItemDetailBlocState value, $Res Function(_WishlistItemDetailBlocState) _then) = __$WishlistItemDetailBlocStateCopyWithImpl;
@override @useResult
$Res call({
 WishlistItemDetailBlocStatus blocStatus, WishlistItem? item, int currentSilver, bool isBuying
});


@override $WishlistItemCopyWith<$Res>? get item;

}
/// @nodoc
class __$WishlistItemDetailBlocStateCopyWithImpl<$Res>
    implements _$WishlistItemDetailBlocStateCopyWith<$Res> {
  __$WishlistItemDetailBlocStateCopyWithImpl(this._self, this._then);

  final _WishlistItemDetailBlocState _self;
  final $Res Function(_WishlistItemDetailBlocState) _then;

/// Create a copy of WishlistItemDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? item = freezed,Object? currentSilver = null,Object? isBuying = null,}) {
  return _then(_WishlistItemDetailBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as WishlistItemDetailBlocStatus,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as WishlistItem?,currentSilver: null == currentSilver ? _self.currentSilver : currentSilver // ignore: cast_nullable_to_non_nullable
as int,isBuying: null == isBuying ? _self.isBuying : isBuying // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of WishlistItemDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WishlistItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $WishlistItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

// dart format on
