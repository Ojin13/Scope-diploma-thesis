// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_habit_banner_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadHabitBannerResponseDto {

// Use HTTP PUT with the Content-Type header.
 String get signedUrl; String get filename; DateTime get expiresAt; int get maxFileSizeBytes;
/// Create a copy of UploadHabitBannerResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadHabitBannerResponseDtoCopyWith<UploadHabitBannerResponseDto> get copyWith => _$UploadHabitBannerResponseDtoCopyWithImpl<UploadHabitBannerResponseDto>(this as UploadHabitBannerResponseDto, _$identity);

  /// Serializes this UploadHabitBannerResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadHabitBannerResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.maxFileSizeBytes, maxFileSizeBytes) || other.maxFileSizeBytes == maxFileSizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,filename,expiresAt,maxFileSizeBytes);

@override
String toString() {
  return 'UploadHabitBannerResponseDto(signedUrl: $signedUrl, filename: $filename, expiresAt: $expiresAt, maxFileSizeBytes: $maxFileSizeBytes)';
}


}

/// @nodoc
abstract mixin class $UploadHabitBannerResponseDtoCopyWith<$Res>  {
  factory $UploadHabitBannerResponseDtoCopyWith(UploadHabitBannerResponseDto value, $Res Function(UploadHabitBannerResponseDto) _then) = _$UploadHabitBannerResponseDtoCopyWithImpl;
@useResult
$Res call({
 String signedUrl, String filename, DateTime expiresAt, int maxFileSizeBytes
});




}
/// @nodoc
class _$UploadHabitBannerResponseDtoCopyWithImpl<$Res>
    implements $UploadHabitBannerResponseDtoCopyWith<$Res> {
  _$UploadHabitBannerResponseDtoCopyWithImpl(this._self, this._then);

  final UploadHabitBannerResponseDto _self;
  final $Res Function(UploadHabitBannerResponseDto) _then;

/// Create a copy of UploadHabitBannerResponseDto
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


/// Adds pattern-matching-related methods to [UploadHabitBannerResponseDto].
extension UploadHabitBannerResponseDtoPatterns on UploadHabitBannerResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadHabitBannerResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadHabitBannerResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadHabitBannerResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadHabitBannerResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadHabitBannerResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadHabitBannerResponseDto() when $default != null:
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
case _UploadHabitBannerResponseDto() when $default != null:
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
case _UploadHabitBannerResponseDto():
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
case _UploadHabitBannerResponseDto() when $default != null:
return $default(_that.signedUrl,_that.filename,_that.expiresAt,_that.maxFileSizeBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadHabitBannerResponseDto implements UploadHabitBannerResponseDto {
  const _UploadHabitBannerResponseDto({required this.signedUrl, required this.filename, required this.expiresAt, required this.maxFileSizeBytes});
  factory _UploadHabitBannerResponseDto.fromJson(Map<String, dynamic> json) => _$UploadHabitBannerResponseDtoFromJson(json);

// Use HTTP PUT with the Content-Type header.
@override final  String signedUrl;
@override final  String filename;
@override final  DateTime expiresAt;
@override final  int maxFileSizeBytes;

/// Create a copy of UploadHabitBannerResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadHabitBannerResponseDtoCopyWith<_UploadHabitBannerResponseDto> get copyWith => __$UploadHabitBannerResponseDtoCopyWithImpl<_UploadHabitBannerResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadHabitBannerResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadHabitBannerResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.maxFileSizeBytes, maxFileSizeBytes) || other.maxFileSizeBytes == maxFileSizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,filename,expiresAt,maxFileSizeBytes);

@override
String toString() {
  return 'UploadHabitBannerResponseDto(signedUrl: $signedUrl, filename: $filename, expiresAt: $expiresAt, maxFileSizeBytes: $maxFileSizeBytes)';
}


}

/// @nodoc
abstract mixin class _$UploadHabitBannerResponseDtoCopyWith<$Res> implements $UploadHabitBannerResponseDtoCopyWith<$Res> {
  factory _$UploadHabitBannerResponseDtoCopyWith(_UploadHabitBannerResponseDto value, $Res Function(_UploadHabitBannerResponseDto) _then) = __$UploadHabitBannerResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String signedUrl, String filename, DateTime expiresAt, int maxFileSizeBytes
});




}
/// @nodoc
class __$UploadHabitBannerResponseDtoCopyWithImpl<$Res>
    implements _$UploadHabitBannerResponseDtoCopyWith<$Res> {
  __$UploadHabitBannerResponseDtoCopyWithImpl(this._self, this._then);

  final _UploadHabitBannerResponseDto _self;
  final $Res Function(_UploadHabitBannerResponseDto) _then;

/// Create a copy of UploadHabitBannerResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signedUrl = null,Object? filename = null,Object? expiresAt = null,Object? maxFileSizeBytes = null,}) {
  return _then(_UploadHabitBannerResponseDto(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,maxFileSizeBytes: null == maxFileSizeBytes ? _self.maxFileSizeBytes : maxFileSizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
