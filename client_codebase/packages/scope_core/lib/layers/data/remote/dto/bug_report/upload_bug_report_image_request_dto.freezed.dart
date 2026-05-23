// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_bug_report_image_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadBugReportImageRequestDto {

 String get bugReportId;// MIME type of the image, e.g. image/jpeg or image/png.
 String get contentType;
/// Create a copy of UploadBugReportImageRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadBugReportImageRequestDtoCopyWith<UploadBugReportImageRequestDto> get copyWith => _$UploadBugReportImageRequestDtoCopyWithImpl<UploadBugReportImageRequestDto>(this as UploadBugReportImageRequestDto, _$identity);

  /// Serializes this UploadBugReportImageRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadBugReportImageRequestDto&&(identical(other.bugReportId, bugReportId) || other.bugReportId == bugReportId)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bugReportId,contentType);

@override
String toString() {
  return 'UploadBugReportImageRequestDto(bugReportId: $bugReportId, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class $UploadBugReportImageRequestDtoCopyWith<$Res>  {
  factory $UploadBugReportImageRequestDtoCopyWith(UploadBugReportImageRequestDto value, $Res Function(UploadBugReportImageRequestDto) _then) = _$UploadBugReportImageRequestDtoCopyWithImpl;
@useResult
$Res call({
 String bugReportId, String contentType
});




}
/// @nodoc
class _$UploadBugReportImageRequestDtoCopyWithImpl<$Res>
    implements $UploadBugReportImageRequestDtoCopyWith<$Res> {
  _$UploadBugReportImageRequestDtoCopyWithImpl(this._self, this._then);

  final UploadBugReportImageRequestDto _self;
  final $Res Function(UploadBugReportImageRequestDto) _then;

/// Create a copy of UploadBugReportImageRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bugReportId = null,Object? contentType = null,}) {
  return _then(_self.copyWith(
bugReportId: null == bugReportId ? _self.bugReportId : bugReportId // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadBugReportImageRequestDto].
extension UploadBugReportImageRequestDtoPatterns on UploadBugReportImageRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadBugReportImageRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadBugReportImageRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadBugReportImageRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadBugReportImageRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadBugReportImageRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadBugReportImageRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bugReportId,  String contentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadBugReportImageRequestDto() when $default != null:
return $default(_that.bugReportId,_that.contentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bugReportId,  String contentType)  $default,) {final _that = this;
switch (_that) {
case _UploadBugReportImageRequestDto():
return $default(_that.bugReportId,_that.contentType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bugReportId,  String contentType)?  $default,) {final _that = this;
switch (_that) {
case _UploadBugReportImageRequestDto() when $default != null:
return $default(_that.bugReportId,_that.contentType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadBugReportImageRequestDto implements UploadBugReportImageRequestDto {
  const _UploadBugReportImageRequestDto({required this.bugReportId, required this.contentType});
  factory _UploadBugReportImageRequestDto.fromJson(Map<String, dynamic> json) => _$UploadBugReportImageRequestDtoFromJson(json);

@override final  String bugReportId;
// MIME type of the image, e.g. image/jpeg or image/png.
@override final  String contentType;

/// Create a copy of UploadBugReportImageRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadBugReportImageRequestDtoCopyWith<_UploadBugReportImageRequestDto> get copyWith => __$UploadBugReportImageRequestDtoCopyWithImpl<_UploadBugReportImageRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadBugReportImageRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadBugReportImageRequestDto&&(identical(other.bugReportId, bugReportId) || other.bugReportId == bugReportId)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bugReportId,contentType);

@override
String toString() {
  return 'UploadBugReportImageRequestDto(bugReportId: $bugReportId, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$UploadBugReportImageRequestDtoCopyWith<$Res> implements $UploadBugReportImageRequestDtoCopyWith<$Res> {
  factory _$UploadBugReportImageRequestDtoCopyWith(_UploadBugReportImageRequestDto value, $Res Function(_UploadBugReportImageRequestDto) _then) = __$UploadBugReportImageRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String bugReportId, String contentType
});




}
/// @nodoc
class __$UploadBugReportImageRequestDtoCopyWithImpl<$Res>
    implements _$UploadBugReportImageRequestDtoCopyWith<$Res> {
  __$UploadBugReportImageRequestDtoCopyWithImpl(this._self, this._then);

  final _UploadBugReportImageRequestDto _self;
  final $Res Function(_UploadBugReportImageRequestDto) _then;

/// Create a copy of UploadBugReportImageRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bugReportId = null,Object? contentType = null,}) {
  return _then(_UploadBugReportImageRequestDto(
bugReportId: null == bugReportId ? _self.bugReportId : bugReportId // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
