// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_habit_banner_download_url_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetHabitBannerDownloadUrlRequestDto {

 String get habitId; String get filename;
/// Create a copy of GetHabitBannerDownloadUrlRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetHabitBannerDownloadUrlRequestDtoCopyWith<GetHabitBannerDownloadUrlRequestDto> get copyWith => _$GetHabitBannerDownloadUrlRequestDtoCopyWithImpl<GetHabitBannerDownloadUrlRequestDto>(this as GetHabitBannerDownloadUrlRequestDto, _$identity);

  /// Serializes this GetHabitBannerDownloadUrlRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetHabitBannerDownloadUrlRequestDto&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,habitId,filename);

@override
String toString() {
  return 'GetHabitBannerDownloadUrlRequestDto(habitId: $habitId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class $GetHabitBannerDownloadUrlRequestDtoCopyWith<$Res>  {
  factory $GetHabitBannerDownloadUrlRequestDtoCopyWith(GetHabitBannerDownloadUrlRequestDto value, $Res Function(GetHabitBannerDownloadUrlRequestDto) _then) = _$GetHabitBannerDownloadUrlRequestDtoCopyWithImpl;
@useResult
$Res call({
 String habitId, String filename
});




}
/// @nodoc
class _$GetHabitBannerDownloadUrlRequestDtoCopyWithImpl<$Res>
    implements $GetHabitBannerDownloadUrlRequestDtoCopyWith<$Res> {
  _$GetHabitBannerDownloadUrlRequestDtoCopyWithImpl(this._self, this._then);

  final GetHabitBannerDownloadUrlRequestDto _self;
  final $Res Function(GetHabitBannerDownloadUrlRequestDto) _then;

/// Create a copy of GetHabitBannerDownloadUrlRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitId = null,Object? filename = null,}) {
  return _then(_self.copyWith(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GetHabitBannerDownloadUrlRequestDto].
extension GetHabitBannerDownloadUrlRequestDtoPatterns on GetHabitBannerDownloadUrlRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetHabitBannerDownloadUrlRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetHabitBannerDownloadUrlRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetHabitBannerDownloadUrlRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _GetHabitBannerDownloadUrlRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetHabitBannerDownloadUrlRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _GetHabitBannerDownloadUrlRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String habitId,  String filename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetHabitBannerDownloadUrlRequestDto() when $default != null:
return $default(_that.habitId,_that.filename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String habitId,  String filename)  $default,) {final _that = this;
switch (_that) {
case _GetHabitBannerDownloadUrlRequestDto():
return $default(_that.habitId,_that.filename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String habitId,  String filename)?  $default,) {final _that = this;
switch (_that) {
case _GetHabitBannerDownloadUrlRequestDto() when $default != null:
return $default(_that.habitId,_that.filename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetHabitBannerDownloadUrlRequestDto implements GetHabitBannerDownloadUrlRequestDto {
  const _GetHabitBannerDownloadUrlRequestDto({required this.habitId, required this.filename});
  factory _GetHabitBannerDownloadUrlRequestDto.fromJson(Map<String, dynamic> json) => _$GetHabitBannerDownloadUrlRequestDtoFromJson(json);

@override final  String habitId;
@override final  String filename;

/// Create a copy of GetHabitBannerDownloadUrlRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetHabitBannerDownloadUrlRequestDtoCopyWith<_GetHabitBannerDownloadUrlRequestDto> get copyWith => __$GetHabitBannerDownloadUrlRequestDtoCopyWithImpl<_GetHabitBannerDownloadUrlRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetHabitBannerDownloadUrlRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetHabitBannerDownloadUrlRequestDto&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,habitId,filename);

@override
String toString() {
  return 'GetHabitBannerDownloadUrlRequestDto(habitId: $habitId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class _$GetHabitBannerDownloadUrlRequestDtoCopyWith<$Res> implements $GetHabitBannerDownloadUrlRequestDtoCopyWith<$Res> {
  factory _$GetHabitBannerDownloadUrlRequestDtoCopyWith(_GetHabitBannerDownloadUrlRequestDto value, $Res Function(_GetHabitBannerDownloadUrlRequestDto) _then) = __$GetHabitBannerDownloadUrlRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String habitId, String filename
});




}
/// @nodoc
class __$GetHabitBannerDownloadUrlRequestDtoCopyWithImpl<$Res>
    implements _$GetHabitBannerDownloadUrlRequestDtoCopyWith<$Res> {
  __$GetHabitBannerDownloadUrlRequestDtoCopyWithImpl(this._self, this._then);

  final _GetHabitBannerDownloadUrlRequestDto _self;
  final $Res Function(_GetHabitBannerDownloadUrlRequestDto) _then;

/// Create a copy of GetHabitBannerDownloadUrlRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitId = null,Object? filename = null,}) {
  return _then(_GetHabitBannerDownloadUrlRequestDto(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
