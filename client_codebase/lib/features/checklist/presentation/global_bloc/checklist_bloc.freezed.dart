// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChecklistBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChecklistBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChecklistBlocEvent()';
}


}

/// @nodoc
class $ChecklistBlocEventCopyWith<$Res>  {
$ChecklistBlocEventCopyWith(ChecklistBlocEvent _, $Res Function(ChecklistBlocEvent) __);
}


/// Adds pattern-matching-related methods to [ChecklistBlocEvent].
extension ChecklistBlocEventPatterns on ChecklistBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchItemsEvent value)?  watchItems,TResult Function( _SeedItemsEvent value)?  seedItems,TResult Function( _CompleteItemEvent value)?  completeItem,TResult Function( _RetrySeedingEvent value)?  retrySeeding,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchItemsEvent() when watchItems != null:
return watchItems(_that);case _SeedItemsEvent() when seedItems != null:
return seedItems(_that);case _CompleteItemEvent() when completeItem != null:
return completeItem(_that);case _RetrySeedingEvent() when retrySeeding != null:
return retrySeeding(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchItemsEvent value)  watchItems,required TResult Function( _SeedItemsEvent value)  seedItems,required TResult Function( _CompleteItemEvent value)  completeItem,required TResult Function( _RetrySeedingEvent value)  retrySeeding,}){
final _that = this;
switch (_that) {
case _WatchItemsEvent():
return watchItems(_that);case _SeedItemsEvent():
return seedItems(_that);case _CompleteItemEvent():
return completeItem(_that);case _RetrySeedingEvent():
return retrySeeding(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchItemsEvent value)?  watchItems,TResult? Function( _SeedItemsEvent value)?  seedItems,TResult? Function( _CompleteItemEvent value)?  completeItem,TResult? Function( _RetrySeedingEvent value)?  retrySeeding,}){
final _that = this;
switch (_that) {
case _WatchItemsEvent() when watchItems != null:
return watchItems(_that);case _SeedItemsEvent() when seedItems != null:
return seedItems(_that);case _CompleteItemEvent() when completeItem != null:
return completeItem(_that);case _RetrySeedingEvent() when retrySeeding != null:
return retrySeeding(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchItems,TResult Function()?  seedItems,TResult Function( ChecklistItemType itemType)?  completeItem,TResult Function()?  retrySeeding,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchItemsEvent() when watchItems != null:
return watchItems();case _SeedItemsEvent() when seedItems != null:
return seedItems();case _CompleteItemEvent() when completeItem != null:
return completeItem(_that.itemType);case _RetrySeedingEvent() when retrySeeding != null:
return retrySeeding();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchItems,required TResult Function()  seedItems,required TResult Function( ChecklistItemType itemType)  completeItem,required TResult Function()  retrySeeding,}) {final _that = this;
switch (_that) {
case _WatchItemsEvent():
return watchItems();case _SeedItemsEvent():
return seedItems();case _CompleteItemEvent():
return completeItem(_that.itemType);case _RetrySeedingEvent():
return retrySeeding();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchItems,TResult? Function()?  seedItems,TResult? Function( ChecklistItemType itemType)?  completeItem,TResult? Function()?  retrySeeding,}) {final _that = this;
switch (_that) {
case _WatchItemsEvent() when watchItems != null:
return watchItems();case _SeedItemsEvent() when seedItems != null:
return seedItems();case _CompleteItemEvent() when completeItem != null:
return completeItem(_that.itemType);case _RetrySeedingEvent() when retrySeeding != null:
return retrySeeding();case _:
  return null;

}
}

}

/// @nodoc


class _WatchItemsEvent implements ChecklistBlocEvent {
  const _WatchItemsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchItemsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChecklistBlocEvent.watchItems()';
}


}




/// @nodoc


class _SeedItemsEvent implements ChecklistBlocEvent {
  const _SeedItemsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeedItemsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChecklistBlocEvent.seedItems()';
}


}




/// @nodoc


class _CompleteItemEvent implements ChecklistBlocEvent {
  const _CompleteItemEvent(this.itemType);
  

 final  ChecklistItemType itemType;

/// Create a copy of ChecklistBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteItemEventCopyWith<_CompleteItemEvent> get copyWith => __$CompleteItemEventCopyWithImpl<_CompleteItemEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteItemEvent&&(identical(other.itemType, itemType) || other.itemType == itemType));
}


@override
int get hashCode => Object.hash(runtimeType,itemType);

@override
String toString() {
  return 'ChecklistBlocEvent.completeItem(itemType: $itemType)';
}


}

/// @nodoc
abstract mixin class _$CompleteItemEventCopyWith<$Res> implements $ChecklistBlocEventCopyWith<$Res> {
  factory _$CompleteItemEventCopyWith(_CompleteItemEvent value, $Res Function(_CompleteItemEvent) _then) = __$CompleteItemEventCopyWithImpl;
@useResult
$Res call({
 ChecklistItemType itemType
});




}
/// @nodoc
class __$CompleteItemEventCopyWithImpl<$Res>
    implements _$CompleteItemEventCopyWith<$Res> {
  __$CompleteItemEventCopyWithImpl(this._self, this._then);

  final _CompleteItemEvent _self;
  final $Res Function(_CompleteItemEvent) _then;

/// Create a copy of ChecklistBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemType = null,}) {
  return _then(_CompleteItemEvent(
null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ChecklistItemType,
  ));
}


}

/// @nodoc


class _RetrySeedingEvent implements ChecklistBlocEvent {
  const _RetrySeedingEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetrySeedingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChecklistBlocEvent.retrySeeding()';
}


}




/// @nodoc
mixin _$ChecklistBlocState {

 List<ChecklistItem> get items; ChecklistBlocStatus get status; bool get hasCompletedChecklist;
/// Create a copy of ChecklistBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChecklistBlocStateCopyWith<ChecklistBlocState> get copyWith => _$ChecklistBlocStateCopyWithImpl<ChecklistBlocState>(this as ChecklistBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChecklistBlocState&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.status, status) || other.status == status)&&(identical(other.hasCompletedChecklist, hasCompletedChecklist) || other.hasCompletedChecklist == hasCompletedChecklist));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),status,hasCompletedChecklist);

@override
String toString() {
  return 'ChecklistBlocState(items: $items, status: $status, hasCompletedChecklist: $hasCompletedChecklist)';
}


}

/// @nodoc
abstract mixin class $ChecklistBlocStateCopyWith<$Res>  {
  factory $ChecklistBlocStateCopyWith(ChecklistBlocState value, $Res Function(ChecklistBlocState) _then) = _$ChecklistBlocStateCopyWithImpl;
@useResult
$Res call({
 List<ChecklistItem> items, ChecklistBlocStatus status, bool hasCompletedChecklist
});




}
/// @nodoc
class _$ChecklistBlocStateCopyWithImpl<$Res>
    implements $ChecklistBlocStateCopyWith<$Res> {
  _$ChecklistBlocStateCopyWithImpl(this._self, this._then);

  final ChecklistBlocState _self;
  final $Res Function(ChecklistBlocState) _then;

/// Create a copy of ChecklistBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? status = null,Object? hasCompletedChecklist = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ChecklistItem>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChecklistBlocStatus,hasCompletedChecklist: null == hasCompletedChecklist ? _self.hasCompletedChecklist : hasCompletedChecklist // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChecklistBlocState].
extension ChecklistBlocStatePatterns on ChecklistBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChecklistBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChecklistBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChecklistBlocState value)  $default,){
final _that = this;
switch (_that) {
case _ChecklistBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChecklistBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _ChecklistBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ChecklistItem> items,  ChecklistBlocStatus status,  bool hasCompletedChecklist)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChecklistBlocState() when $default != null:
return $default(_that.items,_that.status,_that.hasCompletedChecklist);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ChecklistItem> items,  ChecklistBlocStatus status,  bool hasCompletedChecklist)  $default,) {final _that = this;
switch (_that) {
case _ChecklistBlocState():
return $default(_that.items,_that.status,_that.hasCompletedChecklist);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ChecklistItem> items,  ChecklistBlocStatus status,  bool hasCompletedChecklist)?  $default,) {final _that = this;
switch (_that) {
case _ChecklistBlocState() when $default != null:
return $default(_that.items,_that.status,_that.hasCompletedChecklist);case _:
  return null;

}
}

}

/// @nodoc


class _ChecklistBlocState implements ChecklistBlocState {
  const _ChecklistBlocState({final  List<ChecklistItem> items = const [], this.status = ChecklistBlocStatus.loading, this.hasCompletedChecklist = false}): _items = items;
  

 final  List<ChecklistItem> _items;
@override@JsonKey() List<ChecklistItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  ChecklistBlocStatus status;
@override@JsonKey() final  bool hasCompletedChecklist;

/// Create a copy of ChecklistBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChecklistBlocStateCopyWith<_ChecklistBlocState> get copyWith => __$ChecklistBlocStateCopyWithImpl<_ChecklistBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChecklistBlocState&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.status, status) || other.status == status)&&(identical(other.hasCompletedChecklist, hasCompletedChecklist) || other.hasCompletedChecklist == hasCompletedChecklist));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),status,hasCompletedChecklist);

@override
String toString() {
  return 'ChecklistBlocState(items: $items, status: $status, hasCompletedChecklist: $hasCompletedChecklist)';
}


}

/// @nodoc
abstract mixin class _$ChecklistBlocStateCopyWith<$Res> implements $ChecklistBlocStateCopyWith<$Res> {
  factory _$ChecklistBlocStateCopyWith(_ChecklistBlocState value, $Res Function(_ChecklistBlocState) _then) = __$ChecklistBlocStateCopyWithImpl;
@override @useResult
$Res call({
 List<ChecklistItem> items, ChecklistBlocStatus status, bool hasCompletedChecklist
});




}
/// @nodoc
class __$ChecklistBlocStateCopyWithImpl<$Res>
    implements _$ChecklistBlocStateCopyWith<$Res> {
  __$ChecklistBlocStateCopyWithImpl(this._self, this._then);

  final _ChecklistBlocState _self;
  final $Res Function(_ChecklistBlocState) _then;

/// Create a copy of ChecklistBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? status = null,Object? hasCompletedChecklist = null,}) {
  return _then(_ChecklistBlocState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ChecklistItem>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChecklistBlocStatus,hasCompletedChecklist: null == hasCompletedChecklist ? _self.hasCompletedChecklist : hasCompletedChecklist // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
