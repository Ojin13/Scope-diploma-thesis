// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_key.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageKey {

 ImageType get type; String get id; String get filename;
/// Create a copy of ImageKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageKeyCopyWith<ImageKey> get copyWith => _$ImageKeyCopyWithImpl<ImageKey>(this as ImageKey, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageKey&&(identical(other.type, type) || other.type == type)&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename));
}


@override
int get hashCode => Object.hash(runtimeType,type,id,filename);

@override
String toString() {
  return 'ImageKey(type: $type, id: $id, filename: $filename)';
}


}

/// @nodoc
abstract mixin class $ImageKeyCopyWith<$Res>  {
  factory $ImageKeyCopyWith(ImageKey value, $Res Function(ImageKey) _then) = _$ImageKeyCopyWithImpl;
@useResult
$Res call({
 ImageType type, String id, String filename
});




}
/// @nodoc
class _$ImageKeyCopyWithImpl<$Res>
    implements $ImageKeyCopyWith<$Res> {
  _$ImageKeyCopyWithImpl(this._self, this._then);

  final ImageKey _self;
  final $Res Function(ImageKey) _then;

/// Create a copy of ImageKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? id = null,Object? filename = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ImageType,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageKey].
extension ImageKeyPatterns on ImageKey {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageKey value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageKey() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageKey value)  $default,){
final _that = this;
switch (_that) {
case _ImageKey():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageKey value)?  $default,){
final _that = this;
switch (_that) {
case _ImageKey() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ImageType type,  String id,  String filename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageKey() when $default != null:
return $default(_that.type,_that.id,_that.filename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ImageType type,  String id,  String filename)  $default,) {final _that = this;
switch (_that) {
case _ImageKey():
return $default(_that.type,_that.id,_that.filename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ImageType type,  String id,  String filename)?  $default,) {final _that = this;
switch (_that) {
case _ImageKey() when $default != null:
return $default(_that.type,_that.id,_that.filename);case _:
  return null;

}
}

}

/// @nodoc


class _ImageKey extends ImageKey {
  const _ImageKey({required this.type, required this.id, required this.filename}): super._();
  

@override final  ImageType type;
@override final  String id;
@override final  String filename;

/// Create a copy of ImageKey
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageKeyCopyWith<_ImageKey> get copyWith => __$ImageKeyCopyWithImpl<_ImageKey>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageKey&&(identical(other.type, type) || other.type == type)&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename));
}


@override
int get hashCode => Object.hash(runtimeType,type,id,filename);

@override
String toString() {
  return 'ImageKey(type: $type, id: $id, filename: $filename)';
}


}

/// @nodoc
abstract mixin class _$ImageKeyCopyWith<$Res> implements $ImageKeyCopyWith<$Res> {
  factory _$ImageKeyCopyWith(_ImageKey value, $Res Function(_ImageKey) _then) = __$ImageKeyCopyWithImpl;
@override @useResult
$Res call({
 ImageType type, String id, String filename
});




}
/// @nodoc
class __$ImageKeyCopyWithImpl<$Res>
    implements _$ImageKeyCopyWith<$Res> {
  __$ImageKeyCopyWithImpl(this._self, this._then);

  final _ImageKey _self;
  final $Res Function(_ImageKey) _then;

/// Create a copy of ImageKey
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? id = null,Object? filename = null,}) {
  return _then(_ImageKey(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ImageType,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
