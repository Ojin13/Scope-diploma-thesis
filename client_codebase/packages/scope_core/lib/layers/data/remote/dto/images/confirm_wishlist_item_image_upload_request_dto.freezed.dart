// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'confirm_wishlist_item_image_upload_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfirmWishlistItemImageUploadRequestDto {

 String get wishlistItemId; String get filename;
/// Create a copy of ConfirmWishlistItemImageUploadRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmWishlistItemImageUploadRequestDtoCopyWith<ConfirmWishlistItemImageUploadRequestDto> get copyWith => _$ConfirmWishlistItemImageUploadRequestDtoCopyWithImpl<ConfirmWishlistItemImageUploadRequestDto>(this as ConfirmWishlistItemImageUploadRequestDto, _$identity);

  /// Serializes this ConfirmWishlistItemImageUploadRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmWishlistItemImageUploadRequestDto&&(identical(other.wishlistItemId, wishlistItemId) || other.wishlistItemId == wishlistItemId)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wishlistItemId,filename);

@override
String toString() {
  return 'ConfirmWishlistItemImageUploadRequestDto(wishlistItemId: $wishlistItemId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class $ConfirmWishlistItemImageUploadRequestDtoCopyWith<$Res>  {
  factory $ConfirmWishlistItemImageUploadRequestDtoCopyWith(ConfirmWishlistItemImageUploadRequestDto value, $Res Function(ConfirmWishlistItemImageUploadRequestDto) _then) = _$ConfirmWishlistItemImageUploadRequestDtoCopyWithImpl;
@useResult
$Res call({
 String wishlistItemId, String filename
});




}
/// @nodoc
class _$ConfirmWishlistItemImageUploadRequestDtoCopyWithImpl<$Res>
    implements $ConfirmWishlistItemImageUploadRequestDtoCopyWith<$Res> {
  _$ConfirmWishlistItemImageUploadRequestDtoCopyWithImpl(this._self, this._then);

  final ConfirmWishlistItemImageUploadRequestDto _self;
  final $Res Function(ConfirmWishlistItemImageUploadRequestDto) _then;

/// Create a copy of ConfirmWishlistItemImageUploadRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wishlistItemId = null,Object? filename = null,}) {
  return _then(_self.copyWith(
wishlistItemId: null == wishlistItemId ? _self.wishlistItemId : wishlistItemId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfirmWishlistItemImageUploadRequestDto].
extension ConfirmWishlistItemImageUploadRequestDtoPatterns on ConfirmWishlistItemImageUploadRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfirmWishlistItemImageUploadRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfirmWishlistItemImageUploadRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfirmWishlistItemImageUploadRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String wishlistItemId,  String filename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadRequestDto() when $default != null:
return $default(_that.wishlistItemId,_that.filename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String wishlistItemId,  String filename)  $default,) {final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadRequestDto():
return $default(_that.wishlistItemId,_that.filename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String wishlistItemId,  String filename)?  $default,) {final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadRequestDto() when $default != null:
return $default(_that.wishlistItemId,_that.filename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConfirmWishlistItemImageUploadRequestDto implements ConfirmWishlistItemImageUploadRequestDto {
  const _ConfirmWishlistItemImageUploadRequestDto({required this.wishlistItemId, required this.filename});
  factory _ConfirmWishlistItemImageUploadRequestDto.fromJson(Map<String, dynamic> json) => _$ConfirmWishlistItemImageUploadRequestDtoFromJson(json);

@override final  String wishlistItemId;
@override final  String filename;

/// Create a copy of ConfirmWishlistItemImageUploadRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmWishlistItemImageUploadRequestDtoCopyWith<_ConfirmWishlistItemImageUploadRequestDto> get copyWith => __$ConfirmWishlistItemImageUploadRequestDtoCopyWithImpl<_ConfirmWishlistItemImageUploadRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfirmWishlistItemImageUploadRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmWishlistItemImageUploadRequestDto&&(identical(other.wishlistItemId, wishlistItemId) || other.wishlistItemId == wishlistItemId)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wishlistItemId,filename);

@override
String toString() {
  return 'ConfirmWishlistItemImageUploadRequestDto(wishlistItemId: $wishlistItemId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class _$ConfirmWishlistItemImageUploadRequestDtoCopyWith<$Res> implements $ConfirmWishlistItemImageUploadRequestDtoCopyWith<$Res> {
  factory _$ConfirmWishlistItemImageUploadRequestDtoCopyWith(_ConfirmWishlistItemImageUploadRequestDto value, $Res Function(_ConfirmWishlistItemImageUploadRequestDto) _then) = __$ConfirmWishlistItemImageUploadRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String wishlistItemId, String filename
});




}
/// @nodoc
class __$ConfirmWishlistItemImageUploadRequestDtoCopyWithImpl<$Res>
    implements _$ConfirmWishlistItemImageUploadRequestDtoCopyWith<$Res> {
  __$ConfirmWishlistItemImageUploadRequestDtoCopyWithImpl(this._self, this._then);

  final _ConfirmWishlistItemImageUploadRequestDto _self;
  final $Res Function(_ConfirmWishlistItemImageUploadRequestDto) _then;

/// Create a copy of ConfirmWishlistItemImageUploadRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wishlistItemId = null,Object? filename = null,}) {
  return _then(_ConfirmWishlistItemImageUploadRequestDto(
wishlistItemId: null == wishlistItemId ? _self.wishlistItemId : wishlistItemId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
