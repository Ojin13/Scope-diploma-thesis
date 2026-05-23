// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'whats_new_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WhatsNewItem {

 String get id; String get title; String get body; DateTime get publishedAt; WhatsNewType get type;
/// Create a copy of WhatsNewItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WhatsNewItemCopyWith<WhatsNewItem> get copyWith => _$WhatsNewItemCopyWithImpl<WhatsNewItem>(this as WhatsNewItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WhatsNewItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,body,publishedAt,type);

@override
String toString() {
  return 'WhatsNewItem(id: $id, title: $title, body: $body, publishedAt: $publishedAt, type: $type)';
}


}

/// @nodoc
abstract mixin class $WhatsNewItemCopyWith<$Res>  {
  factory $WhatsNewItemCopyWith(WhatsNewItem value, $Res Function(WhatsNewItem) _then) = _$WhatsNewItemCopyWithImpl;
@useResult
$Res call({
 String id, String title, String body, DateTime publishedAt, WhatsNewType type
});




}
/// @nodoc
class _$WhatsNewItemCopyWithImpl<$Res>
    implements $WhatsNewItemCopyWith<$Res> {
  _$WhatsNewItemCopyWithImpl(this._self, this._then);

  final WhatsNewItem _self;
  final $Res Function(WhatsNewItem) _then;

/// Create a copy of WhatsNewItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? publishedAt = null,Object? type = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as WhatsNewType,
  ));
}

}


/// Adds pattern-matching-related methods to [WhatsNewItem].
extension WhatsNewItemPatterns on WhatsNewItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WhatsNewItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WhatsNewItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WhatsNewItem value)  $default,){
final _that = this;
switch (_that) {
case _WhatsNewItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WhatsNewItem value)?  $default,){
final _that = this;
switch (_that) {
case _WhatsNewItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String body,  DateTime publishedAt,  WhatsNewType type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WhatsNewItem() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.publishedAt,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String body,  DateTime publishedAt,  WhatsNewType type)  $default,) {final _that = this;
switch (_that) {
case _WhatsNewItem():
return $default(_that.id,_that.title,_that.body,_that.publishedAt,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String body,  DateTime publishedAt,  WhatsNewType type)?  $default,) {final _that = this;
switch (_that) {
case _WhatsNewItem() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.publishedAt,_that.type);case _:
  return null;

}
}

}

/// @nodoc


class _WhatsNewItem implements WhatsNewItem {
  const _WhatsNewItem({required this.id, required this.title, required this.body, required this.publishedAt, required this.type});
  

@override final  String id;
@override final  String title;
@override final  String body;
@override final  DateTime publishedAt;
@override final  WhatsNewType type;

/// Create a copy of WhatsNewItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WhatsNewItemCopyWith<_WhatsNewItem> get copyWith => __$WhatsNewItemCopyWithImpl<_WhatsNewItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WhatsNewItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,body,publishedAt,type);

@override
String toString() {
  return 'WhatsNewItem(id: $id, title: $title, body: $body, publishedAt: $publishedAt, type: $type)';
}


}

/// @nodoc
abstract mixin class _$WhatsNewItemCopyWith<$Res> implements $WhatsNewItemCopyWith<$Res> {
  factory _$WhatsNewItemCopyWith(_WhatsNewItem value, $Res Function(_WhatsNewItem) _then) = __$WhatsNewItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String body, DateTime publishedAt, WhatsNewType type
});




}
/// @nodoc
class __$WhatsNewItemCopyWithImpl<$Res>
    implements _$WhatsNewItemCopyWith<$Res> {
  __$WhatsNewItemCopyWithImpl(this._self, this._then);

  final _WhatsNewItem _self;
  final $Res Function(_WhatsNewItem) _then;

/// Create a copy of WhatsNewItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? publishedAt = null,Object? type = null,}) {
  return _then(_WhatsNewItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as WhatsNewType,
  ));
}


}

// dart format on
