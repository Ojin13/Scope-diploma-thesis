// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_wishlist_item_image_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadWishlistItemImageRequestDto {

 String get wishlistItemId;// MIME type of the image, e.g. image/jpeg or image/png.
 String get contentType;
/// Create a copy of UploadWishlistItemImageRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadWishlistItemImageRequestDtoCopyWith<UploadWishlistItemImageRequestDto> get copyWith => _$UploadWishlistItemImageRequestDtoCopyWithImpl<UploadWishlistItemImageRequestDto>(this as UploadWishlistItemImageRequestDto, _$identity);

  /// Serializes this UploadWishlistItemImageRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadWishlistItemImageRequestDto&&(identical(other.wishlistItemId, wishlistItemId) || other.wishlistItemId == wishlistItemId)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wishlistItemId,contentType);

@override
String toString() {
  return 'UploadWishlistItemImageRequestDto(wishlistItemId: $wishlistItemId, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class $UploadWishlistItemImageRequestDtoCopyWith<$Res>  {
  factory $UploadWishlistItemImageRequestDtoCopyWith(UploadWishlistItemImageRequestDto value, $Res Function(UploadWishlistItemImageRequestDto) _then) = _$UploadWishlistItemImageRequestDtoCopyWithImpl;
@useResult
$Res call({
 String wishlistItemId, String contentType
});




}
/// @nodoc
class _$UploadWishlistItemImageRequestDtoCopyWithImpl<$Res>
    implements $UploadWishlistItemImageRequestDtoCopyWith<$Res> {
  _$UploadWishlistItemImageRequestDtoCopyWithImpl(this._self, this._then);

  final UploadWishlistItemImageRequestDto _self;
  final $Res Function(UploadWishlistItemImageRequestDto) _then;

/// Create a copy of UploadWishlistItemImageRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wishlistItemId = null,Object? contentType = null,}) {
  return _then(_self.copyWith(
wishlistItemId: null == wishlistItemId ? _self.wishlistItemId : wishlistItemId // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadWishlistItemImageRequestDto].
extension UploadWishlistItemImageRequestDtoPatterns on UploadWishlistItemImageRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadWishlistItemImageRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadWishlistItemImageRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadWishlistItemImageRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String wishlistItemId,  String contentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageRequestDto() when $default != null:
return $default(_that.wishlistItemId,_that.contentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String wishlistItemId,  String contentType)  $default,) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageRequestDto():
return $default(_that.wishlistItemId,_that.contentType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String wishlistItemId,  String contentType)?  $default,) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageRequestDto() when $default != null:
return $default(_that.wishlistItemId,_that.contentType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadWishlistItemImageRequestDto implements UploadWishlistItemImageRequestDto {
  const _UploadWishlistItemImageRequestDto({required this.wishlistItemId, required this.contentType});
  factory _UploadWishlistItemImageRequestDto.fromJson(Map<String, dynamic> json) => _$UploadWishlistItemImageRequestDtoFromJson(json);

@override final  String wishlistItemId;
// MIME type of the image, e.g. image/jpeg or image/png.
@override final  String contentType;

/// Create a copy of UploadWishlistItemImageRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadWishlistItemImageRequestDtoCopyWith<_UploadWishlistItemImageRequestDto> get copyWith => __$UploadWishlistItemImageRequestDtoCopyWithImpl<_UploadWishlistItemImageRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadWishlistItemImageRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadWishlistItemImageRequestDto&&(identical(other.wishlistItemId, wishlistItemId) || other.wishlistItemId == wishlistItemId)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wishlistItemId,contentType);

@override
String toString() {
  return 'UploadWishlistItemImageRequestDto(wishlistItemId: $wishlistItemId, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$UploadWishlistItemImageRequestDtoCopyWith<$Res> implements $UploadWishlistItemImageRequestDtoCopyWith<$Res> {
  factory _$UploadWishlistItemImageRequestDtoCopyWith(_UploadWishlistItemImageRequestDto value, $Res Function(_UploadWishlistItemImageRequestDto) _then) = __$UploadWishlistItemImageRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String wishlistItemId, String contentType
});




}
/// @nodoc
class __$UploadWishlistItemImageRequestDtoCopyWithImpl<$Res>
    implements _$UploadWishlistItemImageRequestDtoCopyWith<$Res> {
  __$UploadWishlistItemImageRequestDtoCopyWithImpl(this._self, this._then);

  final _UploadWishlistItemImageRequestDto _self;
  final $Res Function(_UploadWishlistItemImageRequestDto) _then;

/// Create a copy of UploadWishlistItemImageRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wishlistItemId = null,Object? contentType = null,}) {
  return _then(_UploadWishlistItemImageRequestDto(
wishlistItemId: null == wishlistItemId ? _self.wishlistItemId : wishlistItemId // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
