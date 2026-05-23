// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_wishlist_item_image_download_url_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetWishlistItemImageDownloadUrlResponseDto {

 String get signedUrl; DateTime get expiresAt;
/// Create a copy of GetWishlistItemImageDownloadUrlResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetWishlistItemImageDownloadUrlResponseDtoCopyWith<GetWishlistItemImageDownloadUrlResponseDto> get copyWith => _$GetWishlistItemImageDownloadUrlResponseDtoCopyWithImpl<GetWishlistItemImageDownloadUrlResponseDto>(this as GetWishlistItemImageDownloadUrlResponseDto, _$identity);

  /// Serializes this GetWishlistItemImageDownloadUrlResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetWishlistItemImageDownloadUrlResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,expiresAt);

@override
String toString() {
  return 'GetWishlistItemImageDownloadUrlResponseDto(signedUrl: $signedUrl, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $GetWishlistItemImageDownloadUrlResponseDtoCopyWith<$Res>  {
  factory $GetWishlistItemImageDownloadUrlResponseDtoCopyWith(GetWishlistItemImageDownloadUrlResponseDto value, $Res Function(GetWishlistItemImageDownloadUrlResponseDto) _then) = _$GetWishlistItemImageDownloadUrlResponseDtoCopyWithImpl;
@useResult
$Res call({
 String signedUrl, DateTime expiresAt
});




}
/// @nodoc
class _$GetWishlistItemImageDownloadUrlResponseDtoCopyWithImpl<$Res>
    implements $GetWishlistItemImageDownloadUrlResponseDtoCopyWith<$Res> {
  _$GetWishlistItemImageDownloadUrlResponseDtoCopyWithImpl(this._self, this._then);

  final GetWishlistItemImageDownloadUrlResponseDto _self;
  final $Res Function(GetWishlistItemImageDownloadUrlResponseDto) _then;

/// Create a copy of GetWishlistItemImageDownloadUrlResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signedUrl = null,Object? expiresAt = null,}) {
  return _then(_self.copyWith(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [GetWishlistItemImageDownloadUrlResponseDto].
extension GetWishlistItemImageDownloadUrlResponseDtoPatterns on GetWishlistItemImageDownloadUrlResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetWishlistItemImageDownloadUrlResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetWishlistItemImageDownloadUrlResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetWishlistItemImageDownloadUrlResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String signedUrl,  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlResponseDto() when $default != null:
return $default(_that.signedUrl,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String signedUrl,  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlResponseDto():
return $default(_that.signedUrl,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String signedUrl,  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlResponseDto() when $default != null:
return $default(_that.signedUrl,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetWishlistItemImageDownloadUrlResponseDto implements GetWishlistItemImageDownloadUrlResponseDto {
  const _GetWishlistItemImageDownloadUrlResponseDto({required this.signedUrl, required this.expiresAt});
  factory _GetWishlistItemImageDownloadUrlResponseDto.fromJson(Map<String, dynamic> json) => _$GetWishlistItemImageDownloadUrlResponseDtoFromJson(json);

@override final  String signedUrl;
@override final  DateTime expiresAt;

/// Create a copy of GetWishlistItemImageDownloadUrlResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetWishlistItemImageDownloadUrlResponseDtoCopyWith<_GetWishlistItemImageDownloadUrlResponseDto> get copyWith => __$GetWishlistItemImageDownloadUrlResponseDtoCopyWithImpl<_GetWishlistItemImageDownloadUrlResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetWishlistItemImageDownloadUrlResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetWishlistItemImageDownloadUrlResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,expiresAt);

@override
String toString() {
  return 'GetWishlistItemImageDownloadUrlResponseDto(signedUrl: $signedUrl, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$GetWishlistItemImageDownloadUrlResponseDtoCopyWith<$Res> implements $GetWishlistItemImageDownloadUrlResponseDtoCopyWith<$Res> {
  factory _$GetWishlistItemImageDownloadUrlResponseDtoCopyWith(_GetWishlistItemImageDownloadUrlResponseDto value, $Res Function(_GetWishlistItemImageDownloadUrlResponseDto) _then) = __$GetWishlistItemImageDownloadUrlResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String signedUrl, DateTime expiresAt
});




}
/// @nodoc
class __$GetWishlistItemImageDownloadUrlResponseDtoCopyWithImpl<$Res>
    implements _$GetWishlistItemImageDownloadUrlResponseDtoCopyWith<$Res> {
  __$GetWishlistItemImageDownloadUrlResponseDtoCopyWithImpl(this._self, this._then);

  final _GetWishlistItemImageDownloadUrlResponseDto _self;
  final $Res Function(_GetWishlistItemImageDownloadUrlResponseDto) _then;

/// Create a copy of GetWishlistItemImageDownloadUrlResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signedUrl = null,Object? expiresAt = null,}) {
  return _then(_GetWishlistItemImageDownloadUrlResponseDto(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
