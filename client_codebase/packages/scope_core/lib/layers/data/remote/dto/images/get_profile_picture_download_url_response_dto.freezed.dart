// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_profile_picture_download_url_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetProfilePictureDownloadUrlResponseDto {

 String get signedUrl; DateTime get expiresAt;
/// Create a copy of GetProfilePictureDownloadUrlResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetProfilePictureDownloadUrlResponseDtoCopyWith<GetProfilePictureDownloadUrlResponseDto> get copyWith => _$GetProfilePictureDownloadUrlResponseDtoCopyWithImpl<GetProfilePictureDownloadUrlResponseDto>(this as GetProfilePictureDownloadUrlResponseDto, _$identity);

  /// Serializes this GetProfilePictureDownloadUrlResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetProfilePictureDownloadUrlResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,expiresAt);

@override
String toString() {
  return 'GetProfilePictureDownloadUrlResponseDto(signedUrl: $signedUrl, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $GetProfilePictureDownloadUrlResponseDtoCopyWith<$Res>  {
  factory $GetProfilePictureDownloadUrlResponseDtoCopyWith(GetProfilePictureDownloadUrlResponseDto value, $Res Function(GetProfilePictureDownloadUrlResponseDto) _then) = _$GetProfilePictureDownloadUrlResponseDtoCopyWithImpl;
@useResult
$Res call({
 String signedUrl, DateTime expiresAt
});




}
/// @nodoc
class _$GetProfilePictureDownloadUrlResponseDtoCopyWithImpl<$Res>
    implements $GetProfilePictureDownloadUrlResponseDtoCopyWith<$Res> {
  _$GetProfilePictureDownloadUrlResponseDtoCopyWithImpl(this._self, this._then);

  final GetProfilePictureDownloadUrlResponseDto _self;
  final $Res Function(GetProfilePictureDownloadUrlResponseDto) _then;

/// Create a copy of GetProfilePictureDownloadUrlResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signedUrl = null,Object? expiresAt = null,}) {
  return _then(_self.copyWith(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [GetProfilePictureDownloadUrlResponseDto].
extension GetProfilePictureDownloadUrlResponseDtoPatterns on GetProfilePictureDownloadUrlResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetProfilePictureDownloadUrlResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetProfilePictureDownloadUrlResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetProfilePictureDownloadUrlResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _GetProfilePictureDownloadUrlResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetProfilePictureDownloadUrlResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _GetProfilePictureDownloadUrlResponseDto() when $default != null:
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
case _GetProfilePictureDownloadUrlResponseDto() when $default != null:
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
case _GetProfilePictureDownloadUrlResponseDto():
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
case _GetProfilePictureDownloadUrlResponseDto() when $default != null:
return $default(_that.signedUrl,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetProfilePictureDownloadUrlResponseDto implements GetProfilePictureDownloadUrlResponseDto {
  const _GetProfilePictureDownloadUrlResponseDto({required this.signedUrl, required this.expiresAt});
  factory _GetProfilePictureDownloadUrlResponseDto.fromJson(Map<String, dynamic> json) => _$GetProfilePictureDownloadUrlResponseDtoFromJson(json);

@override final  String signedUrl;
@override final  DateTime expiresAt;

/// Create a copy of GetProfilePictureDownloadUrlResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetProfilePictureDownloadUrlResponseDtoCopyWith<_GetProfilePictureDownloadUrlResponseDto> get copyWith => __$GetProfilePictureDownloadUrlResponseDtoCopyWithImpl<_GetProfilePictureDownloadUrlResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetProfilePictureDownloadUrlResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetProfilePictureDownloadUrlResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,expiresAt);

@override
String toString() {
  return 'GetProfilePictureDownloadUrlResponseDto(signedUrl: $signedUrl, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$GetProfilePictureDownloadUrlResponseDtoCopyWith<$Res> implements $GetProfilePictureDownloadUrlResponseDtoCopyWith<$Res> {
  factory _$GetProfilePictureDownloadUrlResponseDtoCopyWith(_GetProfilePictureDownloadUrlResponseDto value, $Res Function(_GetProfilePictureDownloadUrlResponseDto) _then) = __$GetProfilePictureDownloadUrlResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String signedUrl, DateTime expiresAt
});




}
/// @nodoc
class __$GetProfilePictureDownloadUrlResponseDtoCopyWithImpl<$Res>
    implements _$GetProfilePictureDownloadUrlResponseDtoCopyWith<$Res> {
  __$GetProfilePictureDownloadUrlResponseDtoCopyWithImpl(this._self, this._then);

  final _GetProfilePictureDownloadUrlResponseDto _self;
  final $Res Function(_GetProfilePictureDownloadUrlResponseDto) _then;

/// Create a copy of GetProfilePictureDownloadUrlResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signedUrl = null,Object? expiresAt = null,}) {
  return _then(_GetProfilePictureDownloadUrlResponseDto(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
