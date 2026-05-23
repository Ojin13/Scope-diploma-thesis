// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_wishlist_item_image_download_url_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetWishlistItemImageDownloadUrlRequestDto {

 String get userId; String get filename;
/// Create a copy of GetWishlistItemImageDownloadUrlRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetWishlistItemImageDownloadUrlRequestDtoCopyWith<GetWishlistItemImageDownloadUrlRequestDto> get copyWith => _$GetWishlistItemImageDownloadUrlRequestDtoCopyWithImpl<GetWishlistItemImageDownloadUrlRequestDto>(this as GetWishlistItemImageDownloadUrlRequestDto, _$identity);

  /// Serializes this GetWishlistItemImageDownloadUrlRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetWishlistItemImageDownloadUrlRequestDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,filename);

@override
String toString() {
  return 'GetWishlistItemImageDownloadUrlRequestDto(userId: $userId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class $GetWishlistItemImageDownloadUrlRequestDtoCopyWith<$Res>  {
  factory $GetWishlistItemImageDownloadUrlRequestDtoCopyWith(GetWishlistItemImageDownloadUrlRequestDto value, $Res Function(GetWishlistItemImageDownloadUrlRequestDto) _then) = _$GetWishlistItemImageDownloadUrlRequestDtoCopyWithImpl;
@useResult
$Res call({
 String userId, String filename
});




}
/// @nodoc
class _$GetWishlistItemImageDownloadUrlRequestDtoCopyWithImpl<$Res>
    implements $GetWishlistItemImageDownloadUrlRequestDtoCopyWith<$Res> {
  _$GetWishlistItemImageDownloadUrlRequestDtoCopyWithImpl(this._self, this._then);

  final GetWishlistItemImageDownloadUrlRequestDto _self;
  final $Res Function(GetWishlistItemImageDownloadUrlRequestDto) _then;

/// Create a copy of GetWishlistItemImageDownloadUrlRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? filename = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GetWishlistItemImageDownloadUrlRequestDto].
extension GetWishlistItemImageDownloadUrlRequestDtoPatterns on GetWishlistItemImageDownloadUrlRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetWishlistItemImageDownloadUrlRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetWishlistItemImageDownloadUrlRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetWishlistItemImageDownloadUrlRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String filename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlRequestDto() when $default != null:
return $default(_that.userId,_that.filename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String filename)  $default,) {final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlRequestDto():
return $default(_that.userId,_that.filename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String filename)?  $default,) {final _that = this;
switch (_that) {
case _GetWishlistItemImageDownloadUrlRequestDto() when $default != null:
return $default(_that.userId,_that.filename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetWishlistItemImageDownloadUrlRequestDto implements GetWishlistItemImageDownloadUrlRequestDto {
  const _GetWishlistItemImageDownloadUrlRequestDto({required this.userId, required this.filename});
  factory _GetWishlistItemImageDownloadUrlRequestDto.fromJson(Map<String, dynamic> json) => _$GetWishlistItemImageDownloadUrlRequestDtoFromJson(json);

@override final  String userId;
@override final  String filename;

/// Create a copy of GetWishlistItemImageDownloadUrlRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetWishlistItemImageDownloadUrlRequestDtoCopyWith<_GetWishlistItemImageDownloadUrlRequestDto> get copyWith => __$GetWishlistItemImageDownloadUrlRequestDtoCopyWithImpl<_GetWishlistItemImageDownloadUrlRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetWishlistItemImageDownloadUrlRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetWishlistItemImageDownloadUrlRequestDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,filename);

@override
String toString() {
  return 'GetWishlistItemImageDownloadUrlRequestDto(userId: $userId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class _$GetWishlistItemImageDownloadUrlRequestDtoCopyWith<$Res> implements $GetWishlistItemImageDownloadUrlRequestDtoCopyWith<$Res> {
  factory _$GetWishlistItemImageDownloadUrlRequestDtoCopyWith(_GetWishlistItemImageDownloadUrlRequestDto value, $Res Function(_GetWishlistItemImageDownloadUrlRequestDto) _then) = __$GetWishlistItemImageDownloadUrlRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String userId, String filename
});




}
/// @nodoc
class __$GetWishlistItemImageDownloadUrlRequestDtoCopyWithImpl<$Res>
    implements _$GetWishlistItemImageDownloadUrlRequestDtoCopyWith<$Res> {
  __$GetWishlistItemImageDownloadUrlRequestDtoCopyWithImpl(this._self, this._then);

  final _GetWishlistItemImageDownloadUrlRequestDto _self;
  final $Res Function(_GetWishlistItemImageDownloadUrlRequestDto) _then;

/// Create a copy of GetWishlistItemImageDownloadUrlRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? filename = null,}) {
  return _then(_GetWishlistItemImageDownloadUrlRequestDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
