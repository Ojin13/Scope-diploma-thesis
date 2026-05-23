// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_profile_image_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UploadProfileImageDto {

 Uint8List get imageData; String get contentType;
/// Create a copy of UploadProfileImageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadProfileImageDtoCopyWith<UploadProfileImageDto> get copyWith => _$UploadProfileImageDtoCopyWithImpl<UploadProfileImageDto>(this as UploadProfileImageDto, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadProfileImageDto&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData),contentType);

@override
String toString() {
  return 'UploadProfileImageDto(imageData: $imageData, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class $UploadProfileImageDtoCopyWith<$Res>  {
  factory $UploadProfileImageDtoCopyWith(UploadProfileImageDto value, $Res Function(UploadProfileImageDto) _then) = _$UploadProfileImageDtoCopyWithImpl;
@useResult
$Res call({
 Uint8List imageData, String contentType
});




}
/// @nodoc
class _$UploadProfileImageDtoCopyWithImpl<$Res>
    implements $UploadProfileImageDtoCopyWith<$Res> {
  _$UploadProfileImageDtoCopyWithImpl(this._self, this._then);

  final UploadProfileImageDto _self;
  final $Res Function(UploadProfileImageDto) _then;

/// Create a copy of UploadProfileImageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageData = null,Object? contentType = null,}) {
  return _then(_self.copyWith(
imageData: null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadProfileImageDto].
extension UploadProfileImageDtoPatterns on UploadProfileImageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadProfileImageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadProfileImageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadProfileImageDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadProfileImageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadProfileImageDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadProfileImageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uint8List imageData,  String contentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadProfileImageDto() when $default != null:
return $default(_that.imageData,_that.contentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uint8List imageData,  String contentType)  $default,) {final _that = this;
switch (_that) {
case _UploadProfileImageDto():
return $default(_that.imageData,_that.contentType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uint8List imageData,  String contentType)?  $default,) {final _that = this;
switch (_that) {
case _UploadProfileImageDto() when $default != null:
return $default(_that.imageData,_that.contentType);case _:
  return null;

}
}

}

/// @nodoc


class _UploadProfileImageDto implements UploadProfileImageDto {
  const _UploadProfileImageDto({required this.imageData, required this.contentType});
  

@override final  Uint8List imageData;
@override final  String contentType;

/// Create a copy of UploadProfileImageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadProfileImageDtoCopyWith<_UploadProfileImageDto> get copyWith => __$UploadProfileImageDtoCopyWithImpl<_UploadProfileImageDto>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadProfileImageDto&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData),contentType);

@override
String toString() {
  return 'UploadProfileImageDto(imageData: $imageData, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$UploadProfileImageDtoCopyWith<$Res> implements $UploadProfileImageDtoCopyWith<$Res> {
  factory _$UploadProfileImageDtoCopyWith(_UploadProfileImageDto value, $Res Function(_UploadProfileImageDto) _then) = __$UploadProfileImageDtoCopyWithImpl;
@override @useResult
$Res call({
 Uint8List imageData, String contentType
});




}
/// @nodoc
class __$UploadProfileImageDtoCopyWithImpl<$Res>
    implements _$UploadProfileImageDtoCopyWith<$Res> {
  __$UploadProfileImageDtoCopyWithImpl(this._self, this._then);

  final _UploadProfileImageDto _self;
  final $Res Function(_UploadProfileImageDto) _then;

/// Create a copy of UploadProfileImageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageData = null,Object? contentType = null,}) {
  return _then(_UploadProfileImageDto(
imageData: null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
