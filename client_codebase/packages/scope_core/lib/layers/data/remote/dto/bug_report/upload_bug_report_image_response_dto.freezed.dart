// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_bug_report_image_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadBugReportImageResponseDto {

// Use HTTP PUT with the Content-Type header.
 String get signedUrl; String get filename; int get maxFileSizeBytes;
/// Create a copy of UploadBugReportImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadBugReportImageResponseDtoCopyWith<UploadBugReportImageResponseDto> get copyWith => _$UploadBugReportImageResponseDtoCopyWithImpl<UploadBugReportImageResponseDto>(this as UploadBugReportImageResponseDto, _$identity);

  /// Serializes this UploadBugReportImageResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadBugReportImageResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.maxFileSizeBytes, maxFileSizeBytes) || other.maxFileSizeBytes == maxFileSizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,filename,maxFileSizeBytes);

@override
String toString() {
  return 'UploadBugReportImageResponseDto(signedUrl: $signedUrl, filename: $filename, maxFileSizeBytes: $maxFileSizeBytes)';
}


}

/// @nodoc
abstract mixin class $UploadBugReportImageResponseDtoCopyWith<$Res>  {
  factory $UploadBugReportImageResponseDtoCopyWith(UploadBugReportImageResponseDto value, $Res Function(UploadBugReportImageResponseDto) _then) = _$UploadBugReportImageResponseDtoCopyWithImpl;
@useResult
$Res call({
 String signedUrl, String filename, int maxFileSizeBytes
});




}
/// @nodoc
class _$UploadBugReportImageResponseDtoCopyWithImpl<$Res>
    implements $UploadBugReportImageResponseDtoCopyWith<$Res> {
  _$UploadBugReportImageResponseDtoCopyWithImpl(this._self, this._then);

  final UploadBugReportImageResponseDto _self;
  final $Res Function(UploadBugReportImageResponseDto) _then;

/// Create a copy of UploadBugReportImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signedUrl = null,Object? filename = null,Object? maxFileSizeBytes = null,}) {
  return _then(_self.copyWith(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,maxFileSizeBytes: null == maxFileSizeBytes ? _self.maxFileSizeBytes : maxFileSizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadBugReportImageResponseDto].
extension UploadBugReportImageResponseDtoPatterns on UploadBugReportImageResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadBugReportImageResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadBugReportImageResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadBugReportImageResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadBugReportImageResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadBugReportImageResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadBugReportImageResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String signedUrl,  String filename,  int maxFileSizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadBugReportImageResponseDto() when $default != null:
return $default(_that.signedUrl,_that.filename,_that.maxFileSizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String signedUrl,  String filename,  int maxFileSizeBytes)  $default,) {final _that = this;
switch (_that) {
case _UploadBugReportImageResponseDto():
return $default(_that.signedUrl,_that.filename,_that.maxFileSizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String signedUrl,  String filename,  int maxFileSizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _UploadBugReportImageResponseDto() when $default != null:
return $default(_that.signedUrl,_that.filename,_that.maxFileSizeBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadBugReportImageResponseDto implements UploadBugReportImageResponseDto {
  const _UploadBugReportImageResponseDto({required this.signedUrl, required this.filename, required this.maxFileSizeBytes});
  factory _UploadBugReportImageResponseDto.fromJson(Map<String, dynamic> json) => _$UploadBugReportImageResponseDtoFromJson(json);

// Use HTTP PUT with the Content-Type header.
@override final  String signedUrl;
@override final  String filename;
@override final  int maxFileSizeBytes;

/// Create a copy of UploadBugReportImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadBugReportImageResponseDtoCopyWith<_UploadBugReportImageResponseDto> get copyWith => __$UploadBugReportImageResponseDtoCopyWithImpl<_UploadBugReportImageResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadBugReportImageResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadBugReportImageResponseDto&&(identical(other.signedUrl, signedUrl) || other.signedUrl == signedUrl)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.maxFileSizeBytes, maxFileSizeBytes) || other.maxFileSizeBytes == maxFileSizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,signedUrl,filename,maxFileSizeBytes);

@override
String toString() {
  return 'UploadBugReportImageResponseDto(signedUrl: $signedUrl, filename: $filename, maxFileSizeBytes: $maxFileSizeBytes)';
}


}

/// @nodoc
abstract mixin class _$UploadBugReportImageResponseDtoCopyWith<$Res> implements $UploadBugReportImageResponseDtoCopyWith<$Res> {
  factory _$UploadBugReportImageResponseDtoCopyWith(_UploadBugReportImageResponseDto value, $Res Function(_UploadBugReportImageResponseDto) _then) = __$UploadBugReportImageResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String signedUrl, String filename, int maxFileSizeBytes
});




}
/// @nodoc
class __$UploadBugReportImageResponseDtoCopyWithImpl<$Res>
    implements _$UploadBugReportImageResponseDtoCopyWith<$Res> {
  __$UploadBugReportImageResponseDtoCopyWithImpl(this._self, this._then);

  final _UploadBugReportImageResponseDto _self;
  final $Res Function(_UploadBugReportImageResponseDto) _then;

/// Create a copy of UploadBugReportImageResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signedUrl = null,Object? filename = null,Object? maxFileSizeBytes = null,}) {
  return _then(_UploadBugReportImageResponseDto(
signedUrl: null == signedUrl ? _self.signedUrl : signedUrl // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,maxFileSizeBytes: null == maxFileSizeBytes ? _self.maxFileSizeBytes : maxFileSizeBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
