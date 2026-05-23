// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'confirm_wishlist_item_image_upload_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfirmWishlistItemImageUploadResponseDto {

 bool get success; String get filename;
/// Create a copy of ConfirmWishlistItemImageUploadResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmWishlistItemImageUploadResponseDtoCopyWith<ConfirmWishlistItemImageUploadResponseDto> get copyWith => _$ConfirmWishlistItemImageUploadResponseDtoCopyWithImpl<ConfirmWishlistItemImageUploadResponseDto>(this as ConfirmWishlistItemImageUploadResponseDto, _$identity);

  /// Serializes this ConfirmWishlistItemImageUploadResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmWishlistItemImageUploadResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,filename);

@override
String toString() {
  return 'ConfirmWishlistItemImageUploadResponseDto(success: $success, filename: $filename)';
}


}

/// @nodoc
abstract mixin class $ConfirmWishlistItemImageUploadResponseDtoCopyWith<$Res>  {
  factory $ConfirmWishlistItemImageUploadResponseDtoCopyWith(ConfirmWishlistItemImageUploadResponseDto value, $Res Function(ConfirmWishlistItemImageUploadResponseDto) _then) = _$ConfirmWishlistItemImageUploadResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, String filename
});




}
/// @nodoc
class _$ConfirmWishlistItemImageUploadResponseDtoCopyWithImpl<$Res>
    implements $ConfirmWishlistItemImageUploadResponseDtoCopyWith<$Res> {
  _$ConfirmWishlistItemImageUploadResponseDtoCopyWithImpl(this._self, this._then);

  final ConfirmWishlistItemImageUploadResponseDto _self;
  final $Res Function(ConfirmWishlistItemImageUploadResponseDto) _then;

/// Create a copy of ConfirmWishlistItemImageUploadResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? filename = null,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfirmWishlistItemImageUploadResponseDto].
extension ConfirmWishlistItemImageUploadResponseDtoPatterns on ConfirmWishlistItemImageUploadResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfirmWishlistItemImageUploadResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfirmWishlistItemImageUploadResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfirmWishlistItemImageUploadResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  String filename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadResponseDto() when $default != null:
return $default(_that.success,_that.filename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  String filename)  $default,) {final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadResponseDto():
return $default(_that.success,_that.filename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  String filename)?  $default,) {final _that = this;
switch (_that) {
case _ConfirmWishlistItemImageUploadResponseDto() when $default != null:
return $default(_that.success,_that.filename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConfirmWishlistItemImageUploadResponseDto implements ConfirmWishlistItemImageUploadResponseDto {
  const _ConfirmWishlistItemImageUploadResponseDto({required this.success, required this.filename});
  factory _ConfirmWishlistItemImageUploadResponseDto.fromJson(Map<String, dynamic> json) => _$ConfirmWishlistItemImageUploadResponseDtoFromJson(json);

@override final  bool success;
@override final  String filename;

/// Create a copy of ConfirmWishlistItemImageUploadResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmWishlistItemImageUploadResponseDtoCopyWith<_ConfirmWishlistItemImageUploadResponseDto> get copyWith => __$ConfirmWishlistItemImageUploadResponseDtoCopyWithImpl<_ConfirmWishlistItemImageUploadResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfirmWishlistItemImageUploadResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmWishlistItemImageUploadResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,filename);

@override
String toString() {
  return 'ConfirmWishlistItemImageUploadResponseDto(success: $success, filename: $filename)';
}


}

/// @nodoc
abstract mixin class _$ConfirmWishlistItemImageUploadResponseDtoCopyWith<$Res> implements $ConfirmWishlistItemImageUploadResponseDtoCopyWith<$Res> {
  factory _$ConfirmWishlistItemImageUploadResponseDtoCopyWith(_ConfirmWishlistItemImageUploadResponseDto value, $Res Function(_ConfirmWishlistItemImageUploadResponseDto) _then) = __$ConfirmWishlistItemImageUploadResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, String filename
});




}
/// @nodoc
class __$ConfirmWishlistItemImageUploadResponseDtoCopyWithImpl<$Res>
    implements _$ConfirmWishlistItemImageUploadResponseDtoCopyWith<$Res> {
  __$ConfirmWishlistItemImageUploadResponseDtoCopyWithImpl(this._self, this._then);

  final _ConfirmWishlistItemImageUploadResponseDto _self;
  final $Res Function(_ConfirmWishlistItemImageUploadResponseDto) _then;

/// Create a copy of ConfirmWishlistItemImageUploadResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? filename = null,}) {
  return _then(_ConfirmWishlistItemImageUploadResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
