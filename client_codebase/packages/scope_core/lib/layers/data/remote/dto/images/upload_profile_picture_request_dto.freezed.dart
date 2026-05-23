// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_profile_picture_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadProfilePictureRequestDto {

// MIME type of the image, e.g. image/jpeg or image/png.
 String get contentType;
/// Create a copy of UploadProfilePictureRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadProfilePictureRequestDtoCopyWith<UploadProfilePictureRequestDto> get copyWith => _$UploadProfilePictureRequestDtoCopyWithImpl<UploadProfilePictureRequestDto>(this as UploadProfilePictureRequestDto, _$identity);

  /// Serializes this UploadProfilePictureRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadProfilePictureRequestDto&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contentType);

@override
String toString() {
  return 'UploadProfilePictureRequestDto(contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class $UploadProfilePictureRequestDtoCopyWith<$Res>  {
  factory $UploadProfilePictureRequestDtoCopyWith(UploadProfilePictureRequestDto value, $Res Function(UploadProfilePictureRequestDto) _then) = _$UploadProfilePictureRequestDtoCopyWithImpl;
@useResult
$Res call({
 String contentType
});




}
/// @nodoc
class _$UploadProfilePictureRequestDtoCopyWithImpl<$Res>
    implements $UploadProfilePictureRequestDtoCopyWith<$Res> {
  _$UploadProfilePictureRequestDtoCopyWithImpl(this._self, this._then);

  final UploadProfilePictureRequestDto _self;
  final $Res Function(UploadProfilePictureRequestDto) _then;

/// Create a copy of UploadProfilePictureRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contentType = null,}) {
  return _then(_self.copyWith(
contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadProfilePictureRequestDto].
extension UploadProfilePictureRequestDtoPatterns on UploadProfilePictureRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadProfilePictureRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadProfilePictureRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadProfilePictureRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadProfilePictureRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadProfilePictureRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadProfilePictureRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String contentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadProfilePictureRequestDto() when $default != null:
return $default(_that.contentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String contentType)  $default,) {final _that = this;
switch (_that) {
case _UploadProfilePictureRequestDto():
return $default(_that.contentType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String contentType)?  $default,) {final _that = this;
switch (_that) {
case _UploadProfilePictureRequestDto() when $default != null:
return $default(_that.contentType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadProfilePictureRequestDto implements UploadProfilePictureRequestDto {
  const _UploadProfilePictureRequestDto({required this.contentType});
  factory _UploadProfilePictureRequestDto.fromJson(Map<String, dynamic> json) => _$UploadProfilePictureRequestDtoFromJson(json);

// MIME type of the image, e.g. image/jpeg or image/png.
@override final  String contentType;

/// Create a copy of UploadProfilePictureRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadProfilePictureRequestDtoCopyWith<_UploadProfilePictureRequestDto> get copyWith => __$UploadProfilePictureRequestDtoCopyWithImpl<_UploadProfilePictureRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadProfilePictureRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadProfilePictureRequestDto&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contentType);

@override
String toString() {
  return 'UploadProfilePictureRequestDto(contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$UploadProfilePictureRequestDtoCopyWith<$Res> implements $UploadProfilePictureRequestDtoCopyWith<$Res> {
  factory _$UploadProfilePictureRequestDtoCopyWith(_UploadProfilePictureRequestDto value, $Res Function(_UploadProfilePictureRequestDto) _then) = __$UploadProfilePictureRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String contentType
});




}
/// @nodoc
class __$UploadProfilePictureRequestDtoCopyWithImpl<$Res>
    implements _$UploadProfilePictureRequestDtoCopyWith<$Res> {
  __$UploadProfilePictureRequestDtoCopyWithImpl(this._self, this._then);

  final _UploadProfilePictureRequestDto _self;
  final $Res Function(_UploadProfilePictureRequestDto) _then;

/// Create a copy of UploadProfilePictureRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contentType = null,}) {
  return _then(_UploadProfilePictureRequestDto(
contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
