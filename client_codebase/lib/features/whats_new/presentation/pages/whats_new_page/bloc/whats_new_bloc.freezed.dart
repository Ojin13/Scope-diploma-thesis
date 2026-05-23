// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'whats_new_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WhatsNewBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WhatsNewBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WhatsNewBlocEvent()';
}


}

/// @nodoc
class $WhatsNewBlocEventCopyWith<$Res>  {
$WhatsNewBlocEventCopyWith(WhatsNewBlocEvent _, $Res Function(WhatsNewBlocEvent) __);
}


/// Adds pattern-matching-related methods to [WhatsNewBlocEvent].
extension WhatsNewBlocEventPatterns on WhatsNewBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Load value)?  load,TResult Function( _MarkAsSeen value)?  markAsSeen,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Load() when load != null:
return load(_that);case _MarkAsSeen() when markAsSeen != null:
return markAsSeen(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Load value)  load,required TResult Function( _MarkAsSeen value)  markAsSeen,}){
final _that = this;
switch (_that) {
case _Load():
return load(_that);case _MarkAsSeen():
return markAsSeen(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Load value)?  load,TResult? Function( _MarkAsSeen value)?  markAsSeen,}){
final _that = this;
switch (_that) {
case _Load() when load != null:
return load(_that);case _MarkAsSeen() when markAsSeen != null:
return markAsSeen(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function()?  markAsSeen,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Load() when load != null:
return load();case _MarkAsSeen() when markAsSeen != null:
return markAsSeen();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function()  markAsSeen,}) {final _that = this;
switch (_that) {
case _Load():
return load();case _MarkAsSeen():
return markAsSeen();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function()?  markAsSeen,}) {final _that = this;
switch (_that) {
case _Load() when load != null:
return load();case _MarkAsSeen() when markAsSeen != null:
return markAsSeen();case _:
  return null;

}
}

}

/// @nodoc


class _Load implements WhatsNewBlocEvent {
  const _Load();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Load);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WhatsNewBlocEvent.load()';
}


}




/// @nodoc


class _MarkAsSeen implements WhatsNewBlocEvent {
  const _MarkAsSeen();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAsSeen);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WhatsNewBlocEvent.markAsSeen()';
}


}




/// @nodoc
mixin _$WhatsNewBlocState {

 WhatsNewBlocStatus get status; List<WhatsNewItem> get items; DateTime? get lastSeenAt;
/// Create a copy of WhatsNewBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WhatsNewBlocStateCopyWith<WhatsNewBlocState> get copyWith => _$WhatsNewBlocStateCopyWithImpl<WhatsNewBlocState>(this as WhatsNewBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WhatsNewBlocState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(items),lastSeenAt);

@override
String toString() {
  return 'WhatsNewBlocState(status: $status, items: $items, lastSeenAt: $lastSeenAt)';
}


}

/// @nodoc
abstract mixin class $WhatsNewBlocStateCopyWith<$Res>  {
  factory $WhatsNewBlocStateCopyWith(WhatsNewBlocState value, $Res Function(WhatsNewBlocState) _then) = _$WhatsNewBlocStateCopyWithImpl;
@useResult
$Res call({
 WhatsNewBlocStatus status, List<WhatsNewItem> items, DateTime? lastSeenAt
});




}
/// @nodoc
class _$WhatsNewBlocStateCopyWithImpl<$Res>
    implements $WhatsNewBlocStateCopyWith<$Res> {
  _$WhatsNewBlocStateCopyWithImpl(this._self, this._then);

  final WhatsNewBlocState _self;
  final $Res Function(WhatsNewBlocState) _then;

/// Create a copy of WhatsNewBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? items = null,Object? lastSeenAt = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WhatsNewBlocStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WhatsNewItem>,lastSeenAt: freezed == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WhatsNewBlocState].
extension WhatsNewBlocStatePatterns on WhatsNewBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WhatsNewBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WhatsNewBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WhatsNewBlocState value)  $default,){
final _that = this;
switch (_that) {
case _WhatsNewBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WhatsNewBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _WhatsNewBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WhatsNewBlocStatus status,  List<WhatsNewItem> items,  DateTime? lastSeenAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WhatsNewBlocState() when $default != null:
return $default(_that.status,_that.items,_that.lastSeenAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WhatsNewBlocStatus status,  List<WhatsNewItem> items,  DateTime? lastSeenAt)  $default,) {final _that = this;
switch (_that) {
case _WhatsNewBlocState():
return $default(_that.status,_that.items,_that.lastSeenAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WhatsNewBlocStatus status,  List<WhatsNewItem> items,  DateTime? lastSeenAt)?  $default,) {final _that = this;
switch (_that) {
case _WhatsNewBlocState() when $default != null:
return $default(_that.status,_that.items,_that.lastSeenAt);case _:
  return null;

}
}

}

/// @nodoc


class _WhatsNewBlocState extends WhatsNewBlocState {
  const _WhatsNewBlocState({this.status = WhatsNewBlocStatus.initial, final  List<WhatsNewItem> items = const <WhatsNewItem>[], this.lastSeenAt}): _items = items,super._();
  

@override@JsonKey() final  WhatsNewBlocStatus status;
 final  List<WhatsNewItem> _items;
@override@JsonKey() List<WhatsNewItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  DateTime? lastSeenAt;

/// Create a copy of WhatsNewBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WhatsNewBlocStateCopyWith<_WhatsNewBlocState> get copyWith => __$WhatsNewBlocStateCopyWithImpl<_WhatsNewBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WhatsNewBlocState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_items),lastSeenAt);

@override
String toString() {
  return 'WhatsNewBlocState(status: $status, items: $items, lastSeenAt: $lastSeenAt)';
}


}

/// @nodoc
abstract mixin class _$WhatsNewBlocStateCopyWith<$Res> implements $WhatsNewBlocStateCopyWith<$Res> {
  factory _$WhatsNewBlocStateCopyWith(_WhatsNewBlocState value, $Res Function(_WhatsNewBlocState) _then) = __$WhatsNewBlocStateCopyWithImpl;
@override @useResult
$Res call({
 WhatsNewBlocStatus status, List<WhatsNewItem> items, DateTime? lastSeenAt
});




}
/// @nodoc
class __$WhatsNewBlocStateCopyWithImpl<$Res>
    implements _$WhatsNewBlocStateCopyWith<$Res> {
  __$WhatsNewBlocStateCopyWithImpl(this._self, this._then);

  final _WhatsNewBlocState _self;
  final $Res Function(_WhatsNewBlocState) _then;

/// Create a copy of WhatsNewBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? items = null,Object? lastSeenAt = freezed,}) {
  return _then(_WhatsNewBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WhatsNewBlocStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WhatsNewItem>,lastSeenAt: freezed == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
