// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_image_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishlistImageBlocEvent {

 String get itemId; String get filename;
/// Create a copy of WishlistImageBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistImageBlocEventCopyWith<WishlistImageBlocEvent> get copyWith => _$WishlistImageBlocEventCopyWithImpl<WishlistImageBlocEvent>(this as WishlistImageBlocEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistImageBlocEvent&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.filename, filename) || other.filename == filename));
}


@override
int get hashCode => Object.hash(runtimeType,itemId,filename);

@override
String toString() {
  return 'WishlistImageBlocEvent(itemId: $itemId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class $WishlistImageBlocEventCopyWith<$Res>  {
  factory $WishlistImageBlocEventCopyWith(WishlistImageBlocEvent value, $Res Function(WishlistImageBlocEvent) _then) = _$WishlistImageBlocEventCopyWithImpl;
@useResult
$Res call({
 String itemId, String filename
});




}
/// @nodoc
class _$WishlistImageBlocEventCopyWithImpl<$Res>
    implements $WishlistImageBlocEventCopyWith<$Res> {
  _$WishlistImageBlocEventCopyWithImpl(this._self, this._then);

  final WishlistImageBlocEvent _self;
  final $Res Function(WishlistImageBlocEvent) _then;

/// Create a copy of WishlistImageBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? filename = null,}) {
  return _then(_self.copyWith(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistImageBlocEvent].
extension WishlistImageBlocEventPatterns on WishlistImageBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadImageEvent value)?  loadImage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadImageEvent() when loadImage != null:
return loadImage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadImageEvent value)  loadImage,}){
final _that = this;
switch (_that) {
case _LoadImageEvent():
return loadImage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadImageEvent value)?  loadImage,}){
final _that = this;
switch (_that) {
case _LoadImageEvent() when loadImage != null:
return loadImage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String itemId,  String filename)?  loadImage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadImageEvent() when loadImage != null:
return loadImage(_that.itemId,_that.filename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String itemId,  String filename)  loadImage,}) {final _that = this;
switch (_that) {
case _LoadImageEvent():
return loadImage(_that.itemId,_that.filename);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String itemId,  String filename)?  loadImage,}) {final _that = this;
switch (_that) {
case _LoadImageEvent() when loadImage != null:
return loadImage(_that.itemId,_that.filename);case _:
  return null;

}
}

}

/// @nodoc


class _LoadImageEvent implements WishlistImageBlocEvent {
  const _LoadImageEvent({required this.itemId, required this.filename});
  

@override final  String itemId;
@override final  String filename;

/// Create a copy of WishlistImageBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadImageEventCopyWith<_LoadImageEvent> get copyWith => __$LoadImageEventCopyWithImpl<_LoadImageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadImageEvent&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.filename, filename) || other.filename == filename));
}


@override
int get hashCode => Object.hash(runtimeType,itemId,filename);

@override
String toString() {
  return 'WishlistImageBlocEvent.loadImage(itemId: $itemId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class _$LoadImageEventCopyWith<$Res> implements $WishlistImageBlocEventCopyWith<$Res> {
  factory _$LoadImageEventCopyWith(_LoadImageEvent value, $Res Function(_LoadImageEvent) _then) = __$LoadImageEventCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String filename
});




}
/// @nodoc
class __$LoadImageEventCopyWithImpl<$Res>
    implements _$LoadImageEventCopyWith<$Res> {
  __$LoadImageEventCopyWithImpl(this._self, this._then);

  final _LoadImageEvent _self;
  final $Res Function(_LoadImageEvent) _then;

/// Create a copy of WishlistImageBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? filename = null,}) {
  return _then(_LoadImageEvent(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WishlistImageBlocState {

 WishlistImageStatus get status; ImageData? get data;
/// Create a copy of WishlistImageBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistImageBlocStateCopyWith<WishlistImageBlocState> get copyWith => _$WishlistImageBlocStateCopyWithImpl<WishlistImageBlocState>(this as WishlistImageBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistImageBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,status,data);

@override
String toString() {
  return 'WishlistImageBlocState(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class $WishlistImageBlocStateCopyWith<$Res>  {
  factory $WishlistImageBlocStateCopyWith(WishlistImageBlocState value, $Res Function(WishlistImageBlocState) _then) = _$WishlistImageBlocStateCopyWithImpl;
@useResult
$Res call({
 WishlistImageStatus status, ImageData? data
});




}
/// @nodoc
class _$WishlistImageBlocStateCopyWithImpl<$Res>
    implements $WishlistImageBlocStateCopyWith<$Res> {
  _$WishlistImageBlocStateCopyWithImpl(this._self, this._then);

  final WishlistImageBlocState _self;
  final $Res Function(WishlistImageBlocState) _then;

/// Create a copy of WishlistImageBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WishlistImageStatus,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ImageData?,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistImageBlocState].
extension WishlistImageBlocStatePatterns on WishlistImageBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistImageBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistImageBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistImageBlocState value)  $default,){
final _that = this;
switch (_that) {
case _WishlistImageBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistImageBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistImageBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WishlistImageStatus status,  ImageData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistImageBlocState() when $default != null:
return $default(_that.status,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WishlistImageStatus status,  ImageData? data)  $default,) {final _that = this;
switch (_that) {
case _WishlistImageBlocState():
return $default(_that.status,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WishlistImageStatus status,  ImageData? data)?  $default,) {final _that = this;
switch (_that) {
case _WishlistImageBlocState() when $default != null:
return $default(_that.status,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class _WishlistImageBlocState implements WishlistImageBlocState {
  const _WishlistImageBlocState({this.status = WishlistImageStatus.initial, this.data});
  

@override@JsonKey() final  WishlistImageStatus status;
@override final  ImageData? data;

/// Create a copy of WishlistImageBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistImageBlocStateCopyWith<_WishlistImageBlocState> get copyWith => __$WishlistImageBlocStateCopyWithImpl<_WishlistImageBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistImageBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,status,data);

@override
String toString() {
  return 'WishlistImageBlocState(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class _$WishlistImageBlocStateCopyWith<$Res> implements $WishlistImageBlocStateCopyWith<$Res> {
  factory _$WishlistImageBlocStateCopyWith(_WishlistImageBlocState value, $Res Function(_WishlistImageBlocState) _then) = __$WishlistImageBlocStateCopyWithImpl;
@override @useResult
$Res call({
 WishlistImageStatus status, ImageData? data
});




}
/// @nodoc
class __$WishlistImageBlocStateCopyWithImpl<$Res>
    implements _$WishlistImageBlocStateCopyWith<$Res> {
  __$WishlistImageBlocStateCopyWithImpl(this._self, this._then);

  final _WishlistImageBlocState _self;
  final $Res Function(_WishlistImageBlocState) _then;

/// Create a copy of WishlistImageBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? data = freezed,}) {
  return _then(_WishlistImageBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WishlistImageStatus,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ImageData?,
  ));
}


}

// dart format on
