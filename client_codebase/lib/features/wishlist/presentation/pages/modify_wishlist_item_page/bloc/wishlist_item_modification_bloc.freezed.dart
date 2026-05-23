// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_item_modification_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishlistItemModificationBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistItemModificationBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WishlistItemModificationBlocEvent()';
}


}

/// @nodoc
class $WishlistItemModificationBlocEventCopyWith<$Res>  {
$WishlistItemModificationBlocEventCopyWith(WishlistItemModificationBlocEvent _, $Res Function(WishlistItemModificationBlocEvent) __);
}


/// Adds pattern-matching-related methods to [WishlistItemModificationBlocEvent].
extension WishlistItemModificationBlocEventPatterns on WishlistItemModificationBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadItem value)?  loadItem,TResult Function( _SaveItem value)?  saveItem,TResult Function( _DeleteItem value)?  deleteItem,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadItem() when loadItem != null:
return loadItem(_that);case _SaveItem() when saveItem != null:
return saveItem(_that);case _DeleteItem() when deleteItem != null:
return deleteItem(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadItem value)  loadItem,required TResult Function( _SaveItem value)  saveItem,required TResult Function( _DeleteItem value)  deleteItem,}){
final _that = this;
switch (_that) {
case _LoadItem():
return loadItem(_that);case _SaveItem():
return saveItem(_that);case _DeleteItem():
return deleteItem(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadItem value)?  loadItem,TResult? Function( _SaveItem value)?  saveItem,TResult? Function( _DeleteItem value)?  deleteItem,}){
final _that = this;
switch (_that) {
case _LoadItem() when loadItem != null:
return loadItem(_that);case _SaveItem() when saveItem != null:
return saveItem(_that);case _DeleteItem() when deleteItem != null:
return deleteItem(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? itemId)?  loadItem,TResult Function( WishlistItemCreationDto? creationDto,  WishlistItemModificationDto? modificationDto,  Uint8List? imageData,  String? contentType)?  saveItem,TResult Function( String itemId)?  deleteItem,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadItem() when loadItem != null:
return loadItem(_that.itemId);case _SaveItem() when saveItem != null:
return saveItem(_that.creationDto,_that.modificationDto,_that.imageData,_that.contentType);case _DeleteItem() when deleteItem != null:
return deleteItem(_that.itemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? itemId)  loadItem,required TResult Function( WishlistItemCreationDto? creationDto,  WishlistItemModificationDto? modificationDto,  Uint8List? imageData,  String? contentType)  saveItem,required TResult Function( String itemId)  deleteItem,}) {final _that = this;
switch (_that) {
case _LoadItem():
return loadItem(_that.itemId);case _SaveItem():
return saveItem(_that.creationDto,_that.modificationDto,_that.imageData,_that.contentType);case _DeleteItem():
return deleteItem(_that.itemId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? itemId)?  loadItem,TResult? Function( WishlistItemCreationDto? creationDto,  WishlistItemModificationDto? modificationDto,  Uint8List? imageData,  String? contentType)?  saveItem,TResult? Function( String itemId)?  deleteItem,}) {final _that = this;
switch (_that) {
case _LoadItem() when loadItem != null:
return loadItem(_that.itemId);case _SaveItem() when saveItem != null:
return saveItem(_that.creationDto,_that.modificationDto,_that.imageData,_that.contentType);case _DeleteItem() when deleteItem != null:
return deleteItem(_that.itemId);case _:
  return null;

}
}

}

/// @nodoc


class _LoadItem implements WishlistItemModificationBlocEvent {
  const _LoadItem({this.itemId});
  

 final  String? itemId;

/// Create a copy of WishlistItemModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadItemCopyWith<_LoadItem> get copyWith => __$LoadItemCopyWithImpl<_LoadItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadItem&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode => Object.hash(runtimeType,itemId);

@override
String toString() {
  return 'WishlistItemModificationBlocEvent.loadItem(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class _$LoadItemCopyWith<$Res> implements $WishlistItemModificationBlocEventCopyWith<$Res> {
  factory _$LoadItemCopyWith(_LoadItem value, $Res Function(_LoadItem) _then) = __$LoadItemCopyWithImpl;
@useResult
$Res call({
 String? itemId
});




}
/// @nodoc
class __$LoadItemCopyWithImpl<$Res>
    implements _$LoadItemCopyWith<$Res> {
  __$LoadItemCopyWithImpl(this._self, this._then);

  final _LoadItem _self;
  final $Res Function(_LoadItem) _then;

/// Create a copy of WishlistItemModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = freezed,}) {
  return _then(_LoadItem(
itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _SaveItem implements WishlistItemModificationBlocEvent {
  const _SaveItem({this.creationDto, this.modificationDto, this.imageData, this.contentType});
  

 final  WishlistItemCreationDto? creationDto;
 final  WishlistItemModificationDto? modificationDto;
 final  Uint8List? imageData;
 final  String? contentType;

/// Create a copy of WishlistItemModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveItemCopyWith<_SaveItem> get copyWith => __$SaveItemCopyWithImpl<_SaveItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveItem&&(identical(other.creationDto, creationDto) || other.creationDto == creationDto)&&(identical(other.modificationDto, modificationDto) || other.modificationDto == modificationDto)&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}


@override
int get hashCode => Object.hash(runtimeType,creationDto,modificationDto,const DeepCollectionEquality().hash(imageData),contentType);

@override
String toString() {
  return 'WishlistItemModificationBlocEvent.saveItem(creationDto: $creationDto, modificationDto: $modificationDto, imageData: $imageData, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$SaveItemCopyWith<$Res> implements $WishlistItemModificationBlocEventCopyWith<$Res> {
  factory _$SaveItemCopyWith(_SaveItem value, $Res Function(_SaveItem) _then) = __$SaveItemCopyWithImpl;
@useResult
$Res call({
 WishlistItemCreationDto? creationDto, WishlistItemModificationDto? modificationDto, Uint8List? imageData, String? contentType
});




}
/// @nodoc
class __$SaveItemCopyWithImpl<$Res>
    implements _$SaveItemCopyWith<$Res> {
  __$SaveItemCopyWithImpl(this._self, this._then);

  final _SaveItem _self;
  final $Res Function(_SaveItem) _then;

/// Create a copy of WishlistItemModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? creationDto = freezed,Object? modificationDto = freezed,Object? imageData = freezed,Object? contentType = freezed,}) {
  return _then(_SaveItem(
creationDto: freezed == creationDto ? _self.creationDto : creationDto // ignore: cast_nullable_to_non_nullable
as WishlistItemCreationDto?,modificationDto: freezed == modificationDto ? _self.modificationDto : modificationDto // ignore: cast_nullable_to_non_nullable
as WishlistItemModificationDto?,imageData: freezed == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List?,contentType: freezed == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _DeleteItem implements WishlistItemModificationBlocEvent {
  const _DeleteItem(this.itemId);
  

 final  String itemId;

/// Create a copy of WishlistItemModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteItemCopyWith<_DeleteItem> get copyWith => __$DeleteItemCopyWithImpl<_DeleteItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteItem&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode => Object.hash(runtimeType,itemId);

@override
String toString() {
  return 'WishlistItemModificationBlocEvent.deleteItem(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class _$DeleteItemCopyWith<$Res> implements $WishlistItemModificationBlocEventCopyWith<$Res> {
  factory _$DeleteItemCopyWith(_DeleteItem value, $Res Function(_DeleteItem) _then) = __$DeleteItemCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class __$DeleteItemCopyWithImpl<$Res>
    implements _$DeleteItemCopyWith<$Res> {
  __$DeleteItemCopyWithImpl(this._self, this._then);

  final _DeleteItem _self;
  final $Res Function(_DeleteItem) _then;

/// Create a copy of WishlistItemModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(_DeleteItem(
null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WishlistItemModificationBlocState {

 WishlistItemModificationBlocStatus get blocStatus; WishlistItem? get existingItem; bool get isSaving; bool get saveCompleted;
/// Create a copy of WishlistItemModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistItemModificationBlocStateCopyWith<WishlistItemModificationBlocState> get copyWith => _$WishlistItemModificationBlocStateCopyWithImpl<WishlistItemModificationBlocState>(this as WishlistItemModificationBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistItemModificationBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.existingItem, existingItem) || other.existingItem == existingItem)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.saveCompleted, saveCompleted) || other.saveCompleted == saveCompleted));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,existingItem,isSaving,saveCompleted);

@override
String toString() {
  return 'WishlistItemModificationBlocState(blocStatus: $blocStatus, existingItem: $existingItem, isSaving: $isSaving, saveCompleted: $saveCompleted)';
}


}

/// @nodoc
abstract mixin class $WishlistItemModificationBlocStateCopyWith<$Res>  {
  factory $WishlistItemModificationBlocStateCopyWith(WishlistItemModificationBlocState value, $Res Function(WishlistItemModificationBlocState) _then) = _$WishlistItemModificationBlocStateCopyWithImpl;
@useResult
$Res call({
 WishlistItemModificationBlocStatus blocStatus, WishlistItem? existingItem, bool isSaving, bool saveCompleted
});


$WishlistItemCopyWith<$Res>? get existingItem;

}
/// @nodoc
class _$WishlistItemModificationBlocStateCopyWithImpl<$Res>
    implements $WishlistItemModificationBlocStateCopyWith<$Res> {
  _$WishlistItemModificationBlocStateCopyWithImpl(this._self, this._then);

  final WishlistItemModificationBlocState _self;
  final $Res Function(WishlistItemModificationBlocState) _then;

/// Create a copy of WishlistItemModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? existingItem = freezed,Object? isSaving = null,Object? saveCompleted = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as WishlistItemModificationBlocStatus,existingItem: freezed == existingItem ? _self.existingItem : existingItem // ignore: cast_nullable_to_non_nullable
as WishlistItem?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,saveCompleted: null == saveCompleted ? _self.saveCompleted : saveCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of WishlistItemModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WishlistItemCopyWith<$Res>? get existingItem {
    if (_self.existingItem == null) {
    return null;
  }

  return $WishlistItemCopyWith<$Res>(_self.existingItem!, (value) {
    return _then(_self.copyWith(existingItem: value));
  });
}
}


/// Adds pattern-matching-related methods to [WishlistItemModificationBlocState].
extension WishlistItemModificationBlocStatePatterns on WishlistItemModificationBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistItemModificationBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistItemModificationBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistItemModificationBlocState value)  $default,){
final _that = this;
switch (_that) {
case _WishlistItemModificationBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistItemModificationBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistItemModificationBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WishlistItemModificationBlocStatus blocStatus,  WishlistItem? existingItem,  bool isSaving,  bool saveCompleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistItemModificationBlocState() when $default != null:
return $default(_that.blocStatus,_that.existingItem,_that.isSaving,_that.saveCompleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WishlistItemModificationBlocStatus blocStatus,  WishlistItem? existingItem,  bool isSaving,  bool saveCompleted)  $default,) {final _that = this;
switch (_that) {
case _WishlistItemModificationBlocState():
return $default(_that.blocStatus,_that.existingItem,_that.isSaving,_that.saveCompleted);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WishlistItemModificationBlocStatus blocStatus,  WishlistItem? existingItem,  bool isSaving,  bool saveCompleted)?  $default,) {final _that = this;
switch (_that) {
case _WishlistItemModificationBlocState() when $default != null:
return $default(_that.blocStatus,_that.existingItem,_that.isSaving,_that.saveCompleted);case _:
  return null;

}
}

}

/// @nodoc


class _WishlistItemModificationBlocState implements WishlistItemModificationBlocState {
  const _WishlistItemModificationBlocState({this.blocStatus = WishlistItemModificationBlocStatus.initial, this.existingItem, this.isSaving = false, this.saveCompleted = false});
  

@override@JsonKey() final  WishlistItemModificationBlocStatus blocStatus;
@override final  WishlistItem? existingItem;
@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  bool saveCompleted;

/// Create a copy of WishlistItemModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistItemModificationBlocStateCopyWith<_WishlistItemModificationBlocState> get copyWith => __$WishlistItemModificationBlocStateCopyWithImpl<_WishlistItemModificationBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistItemModificationBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.existingItem, existingItem) || other.existingItem == existingItem)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.saveCompleted, saveCompleted) || other.saveCompleted == saveCompleted));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,existingItem,isSaving,saveCompleted);

@override
String toString() {
  return 'WishlistItemModificationBlocState(blocStatus: $blocStatus, existingItem: $existingItem, isSaving: $isSaving, saveCompleted: $saveCompleted)';
}


}

/// @nodoc
abstract mixin class _$WishlistItemModificationBlocStateCopyWith<$Res> implements $WishlistItemModificationBlocStateCopyWith<$Res> {
  factory _$WishlistItemModificationBlocStateCopyWith(_WishlistItemModificationBlocState value, $Res Function(_WishlistItemModificationBlocState) _then) = __$WishlistItemModificationBlocStateCopyWithImpl;
@override @useResult
$Res call({
 WishlistItemModificationBlocStatus blocStatus, WishlistItem? existingItem, bool isSaving, bool saveCompleted
});


@override $WishlistItemCopyWith<$Res>? get existingItem;

}
/// @nodoc
class __$WishlistItemModificationBlocStateCopyWithImpl<$Res>
    implements _$WishlistItemModificationBlocStateCopyWith<$Res> {
  __$WishlistItemModificationBlocStateCopyWithImpl(this._self, this._then);

  final _WishlistItemModificationBlocState _self;
  final $Res Function(_WishlistItemModificationBlocState) _then;

/// Create a copy of WishlistItemModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? existingItem = freezed,Object? isSaving = null,Object? saveCompleted = null,}) {
  return _then(_WishlistItemModificationBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as WishlistItemModificationBlocStatus,existingItem: freezed == existingItem ? _self.existingItem : existingItem // ignore: cast_nullable_to_non_nullable
as WishlistItem?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,saveCompleted: null == saveCompleted ? _self.saveCompleted : saveCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of WishlistItemModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WishlistItemCopyWith<$Res>? get existingItem {
    if (_self.existingItem == null) {
    return null;
  }

  return $WishlistItemCopyWith<$Res>(_self.existingItem!, (value) {
    return _then(_self.copyWith(existingItem: value));
  });
}
}

// dart format on
