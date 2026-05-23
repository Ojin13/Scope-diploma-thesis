// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_wishlist_item_image_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UploadWishlistItemImageDto {

 Uint8List get imageData; String get contentType; String get wishlistItemId;
/// Create a copy of UploadWishlistItemImageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadWishlistItemImageDtoCopyWith<UploadWishlistItemImageDto> get copyWith => _$UploadWishlistItemImageDtoCopyWithImpl<UploadWishlistItemImageDto>(this as UploadWishlistItemImageDto, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadWishlistItemImageDto&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.wishlistItemId, wishlistItemId) || other.wishlistItemId == wishlistItemId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData),contentType,wishlistItemId);

@override
String toString() {
  return 'UploadWishlistItemImageDto(imageData: $imageData, contentType: $contentType, wishlistItemId: $wishlistItemId)';
}


}

/// @nodoc
abstract mixin class $UploadWishlistItemImageDtoCopyWith<$Res>  {
  factory $UploadWishlistItemImageDtoCopyWith(UploadWishlistItemImageDto value, $Res Function(UploadWishlistItemImageDto) _then) = _$UploadWishlistItemImageDtoCopyWithImpl;
@useResult
$Res call({
 Uint8List imageData, String contentType, String wishlistItemId
});




}
/// @nodoc
class _$UploadWishlistItemImageDtoCopyWithImpl<$Res>
    implements $UploadWishlistItemImageDtoCopyWith<$Res> {
  _$UploadWishlistItemImageDtoCopyWithImpl(this._self, this._then);

  final UploadWishlistItemImageDto _self;
  final $Res Function(UploadWishlistItemImageDto) _then;

/// Create a copy of UploadWishlistItemImageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageData = null,Object? contentType = null,Object? wishlistItemId = null,}) {
  return _then(_self.copyWith(
imageData: null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,wishlistItemId: null == wishlistItemId ? _self.wishlistItemId : wishlistItemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadWishlistItemImageDto].
extension UploadWishlistItemImageDtoPatterns on UploadWishlistItemImageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadWishlistItemImageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadWishlistItemImageDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadWishlistItemImageDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uint8List imageData,  String contentType,  String wishlistItemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageDto() when $default != null:
return $default(_that.imageData,_that.contentType,_that.wishlistItemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uint8List imageData,  String contentType,  String wishlistItemId)  $default,) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageDto():
return $default(_that.imageData,_that.contentType,_that.wishlistItemId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uint8List imageData,  String contentType,  String wishlistItemId)?  $default,) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageDto() when $default != null:
return $default(_that.imageData,_that.contentType,_that.wishlistItemId);case _:
  return null;

}
}

}

/// @nodoc


class _UploadWishlistItemImageDto implements UploadWishlistItemImageDto {
  const _UploadWishlistItemImageDto({required this.imageData, required this.contentType, required this.wishlistItemId});
  

@override final  Uint8List imageData;
@override final  String contentType;
@override final  String wishlistItemId;

/// Create a copy of UploadWishlistItemImageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadWishlistItemImageDtoCopyWith<_UploadWishlistItemImageDto> get copyWith => __$UploadWishlistItemImageDtoCopyWithImpl<_UploadWishlistItemImageDto>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadWishlistItemImageDto&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.wishlistItemId, wishlistItemId) || other.wishlistItemId == wishlistItemId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData),contentType,wishlistItemId);

@override
String toString() {
  return 'UploadWishlistItemImageDto(imageData: $imageData, contentType: $contentType, wishlistItemId: $wishlistItemId)';
}


}

/// @nodoc
abstract mixin class _$UploadWishlistItemImageDtoCopyWith<$Res> implements $UploadWishlistItemImageDtoCopyWith<$Res> {
  factory _$UploadWishlistItemImageDtoCopyWith(_UploadWishlistItemImageDto value, $Res Function(_UploadWishlistItemImageDto) _then) = __$UploadWishlistItemImageDtoCopyWithImpl;
@override @useResult
$Res call({
 Uint8List imageData, String contentType, String wishlistItemId
});




}
/// @nodoc
class __$UploadWishlistItemImageDtoCopyWithImpl<$Res>
    implements _$UploadWishlistItemImageDtoCopyWith<$Res> {
  __$UploadWishlistItemImageDtoCopyWithImpl(this._self, this._then);

  final _UploadWishlistItemImageDto _self;
  final $Res Function(_UploadWishlistItemImageDto) _then;

/// Create a copy of UploadWishlistItemImageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageData = null,Object? contentType = null,Object? wishlistItemId = null,}) {
  return _then(_UploadWishlistItemImageDto(
imageData: null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,wishlistItemId: null == wishlistItemId ? _self.wishlistItemId : wishlistItemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
