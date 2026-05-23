// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'whats_new_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WhatsNewItemDto {

 String get id; String get title; String get body; DateTime get publishedAt; WhatsNewType get type;
/// Create a copy of WhatsNewItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WhatsNewItemDtoCopyWith<WhatsNewItemDto> get copyWith => _$WhatsNewItemDtoCopyWithImpl<WhatsNewItemDto>(this as WhatsNewItemDto, _$identity);

  /// Serializes this WhatsNewItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WhatsNewItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,body,publishedAt,type);

@override
String toString() {
  return 'WhatsNewItemDto(id: $id, title: $title, body: $body, publishedAt: $publishedAt, type: $type)';
}


}

/// @nodoc
abstract mixin class $WhatsNewItemDtoCopyWith<$Res>  {
  factory $WhatsNewItemDtoCopyWith(WhatsNewItemDto value, $Res Function(WhatsNewItemDto) _then) = _$WhatsNewItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String body, DateTime publishedAt, WhatsNewType type
});




}
/// @nodoc
class _$WhatsNewItemDtoCopyWithImpl<$Res>
    implements $WhatsNewItemDtoCopyWith<$Res> {
  _$WhatsNewItemDtoCopyWithImpl(this._self, this._then);

  final WhatsNewItemDto _self;
  final $Res Function(WhatsNewItemDto) _then;

/// Create a copy of WhatsNewItemDto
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


/// Adds pattern-matching-related methods to [WhatsNewItemDto].
extension WhatsNewItemDtoPatterns on WhatsNewItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WhatsNewItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WhatsNewItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WhatsNewItemDto value)  $default,){
final _that = this;
switch (_that) {
case _WhatsNewItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WhatsNewItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _WhatsNewItemDto() when $default != null:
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
case _WhatsNewItemDto() when $default != null:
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
case _WhatsNewItemDto():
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
case _WhatsNewItemDto() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.publishedAt,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WhatsNewItemDto implements WhatsNewItemDto {
  const _WhatsNewItemDto({required this.id, required this.title, required this.body, required this.publishedAt, required this.type});
  factory _WhatsNewItemDto.fromJson(Map<String, dynamic> json) => _$WhatsNewItemDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String body;
@override final  DateTime publishedAt;
@override final  WhatsNewType type;

/// Create a copy of WhatsNewItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WhatsNewItemDtoCopyWith<_WhatsNewItemDto> get copyWith => __$WhatsNewItemDtoCopyWithImpl<_WhatsNewItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WhatsNewItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WhatsNewItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,body,publishedAt,type);

@override
String toString() {
  return 'WhatsNewItemDto(id: $id, title: $title, body: $body, publishedAt: $publishedAt, type: $type)';
}


}

/// @nodoc
abstract mixin class _$WhatsNewItemDtoCopyWith<$Res> implements $WhatsNewItemDtoCopyWith<$Res> {
  factory _$WhatsNewItemDtoCopyWith(_WhatsNewItemDto value, $Res Function(_WhatsNewItemDto) _then) = __$WhatsNewItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String body, DateTime publishedAt, WhatsNewType type
});




}
/// @nodoc
class __$WhatsNewItemDtoCopyWithImpl<$Res>
    implements _$WhatsNewItemDtoCopyWith<$Res> {
  __$WhatsNewItemDtoCopyWithImpl(this._self, this._then);

  final _WhatsNewItemDto _self;
  final $Res Function(_WhatsNewItemDto) _then;

/// Create a copy of WhatsNewItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? publishedAt = null,Object? type = null,}) {
  return _then(_WhatsNewItemDto(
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
