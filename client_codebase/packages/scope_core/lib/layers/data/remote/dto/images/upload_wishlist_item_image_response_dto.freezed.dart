// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_wishlist_item_image_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadWishlistItemImageResponseDto {

// Use HTTP PUT with the Content-Type header.
 String get signedUrl; String get filename; DateTime get expiresAt; int get maxFileSizeBytes;
/// Create a copy of UploadWishlistItemImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadWishlistItemImageResponseDtoCopyWith<UploadWishlistItemImageResponseDto> get copyWith => _$UploadWishlistItemImageResponseDtoCopyWithImpl<UploadWishlistItemImageResponseDto>(this as UploadWishlistItemImageResponseDto, _$identity);

  /// Serializes this UploadWishlistItemImageResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadWishlistItemImageResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.maxFileSizeBytes, maxFileSizeBytes) || other.maxFileSizeBytes == maxFileSizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,filename,expiresAt,maxFileSizeBytes);

@override
String toString() {
  return 'UploadWishlistItemImageResponseDto(signedUrl: $signedUrl, filename: $filename, expiresAt: $expiresAt, maxFileSizeBytes: $maxFileSizeBytes)';
}


}

/// @nodoc
abstract mixin class $UploadWishlistItemImageResponseDtoCopyWith<$Res>  {
  factory $UploadWishlistItemImageResponseDtoCopyWith(UploadWishlistItemImageResponseDto value, $Res Function(UploadWishlistItemImageResponseDto) _then) = _$UploadWishlistItemImageResponseDtoCopyWithImpl;
@useResult
$Res call({
 String signedUrl, String filename, DateTime expiresAt, int maxFileSizeBytes
});




}
/// @nodoc
class _$UploadWishlistItemImageResponseDtoCopyWithImpl<$Res>
    implements $UploadWishlistItemImageResponseDtoCopyWith<$Res> {
  _$UploadWishlistItemImageResponseDtoCopyWithImpl(this._self, this._then);

  final UploadWishlistItemImageResponseDto _self;
  final $Res Function(UploadWishlistItemImageResponseDto) _then;

/// Create a copy of UploadWishlistItemImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signedUrl = null,Object? filename = null,Object? expiresAt = null,Object? maxFileSizeBytes = null,}) {
  return _then(_self.copyWith(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,maxFileSizeBytes: null == maxFileSizeBytes ? _self.maxFileSizeBytes : maxFileSizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadWishlistItemImageResponseDto].
extension UploadWishlistItemImageResponseDtoPatterns on UploadWishlistItemImageResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadWishlistItemImageResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadWishlistItemImageResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadWishlistItemImageResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadWishlistItemImageResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String signedUrl,  String filename,  DateTime expiresAt,  int maxFileSizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageResponseDto() when $default != null:
return $default(_that.signedUrl,_that.filename,_that.expiresAt,_that.maxFileSizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String signedUrl,  String filename,  DateTime expiresAt,  int maxFileSizeBytes)  $default,) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageResponseDto():
return $default(_that.signedUrl,_that.filename,_that.expiresAt,_that.maxFileSizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String signedUrl,  String filename,  DateTime expiresAt,  int maxFileSizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _UploadWishlistItemImageResponseDto() when $default != null:
return $default(_that.signedUrl,_that.filename,_that.expiresAt,_that.maxFileSizeBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadWishlistItemImageResponseDto implements UploadWishlistItemImageResponseDto {
  const _UploadWishlistItemImageResponseDto({required this.signedUrl, required this.filename, required this.expiresAt, required this.maxFileSizeBytes});
  factory _UploadWishlistItemImageResponseDto.fromJson(Map<String, dynamic> json) => _$UploadWishlistItemImageResponseDtoFromJson(json);

// Use HTTP PUT with the Content-Type header.
@override final  String signedUrl;
@override final  String filename;
@override final  DateTime expiresAt;
@override final  int maxFileSizeBytes;

/// Create a copy of UploadWishlistItemImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadWishlistItemImageResponseDtoCopyWith<_UploadWishlistItemImageResponseDto> get copyWith => __$UploadWishlistItemImageResponseDtoCopyWithImpl<_UploadWishlistItemImageResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadWishlistItemImageResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadWishlistItemImageResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.maxFileSizeBytes, maxFileSizeBytes) || other.maxFileSizeBytes == maxFileSizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,filename,expiresAt,maxFileSizeBytes);

@override
String toString() {
  return 'UploadWishlistItemImageResponseDto(signedUrl: $signedUrl, filename: $filename, expiresAt: $expiresAt, maxFileSizeBytes: $maxFileSizeBytes)';
}


}

/// @nodoc
abstract mixin class _$UploadWishlistItemImageResponseDtoCopyWith<$Res> implements $UploadWishlistItemImageResponseDtoCopyWith<$Res> {
  factory _$UploadWishlistItemImageResponseDtoCopyWith(_UploadWishlistItemImageResponseDto value, $Res Function(_UploadWishlistItemImageResponseDto) _then) = __$UploadWishlistItemImageResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String signedUrl, String filename, DateTime expiresAt, int maxFileSizeBytes
});




}
/// @nodoc
class __$UploadWishlistItemImageResponseDtoCopyWithImpl<$Res>
    implements _$UploadWishlistItemImageResponseDtoCopyWith<$Res> {
  __$UploadWishlistItemImageResponseDtoCopyWithImpl(this._self, this._then);

  final _UploadWishlistItemImageResponseDto _self;
  final $Res Function(_UploadWishlistItemImageResponseDto) _then;

/// Create a copy of UploadWishlistItemImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signedUrl = null,Object? filename = null,Object? expiresAt = null,Object? maxFileSizeBytes = null,}) {
  return _then(_UploadWishlistItemImageResponseDto(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,maxFileSizeBytes: null == maxFileSizeBytes ? _self.maxFileSizeBytes : maxFileSizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
