// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'confirm_habit_banner_upload_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfirmHabitBannerUploadResponseDto {

 bool get success; String get filename;
/// Create a copy of ConfirmHabitBannerUploadResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmHabitBannerUploadResponseDtoCopyWith<ConfirmHabitBannerUploadResponseDto> get copyWith => _$ConfirmHabitBannerUploadResponseDtoCopyWithImpl<ConfirmHabitBannerUploadResponseDto>(this as ConfirmHabitBannerUploadResponseDto, _$identity);

  /// Serializes this ConfirmHabitBannerUploadResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmHabitBannerUploadResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,filename);

@override
String toString() {
  return 'ConfirmHabitBannerUploadResponseDto(success: $success, filename: $filename)';
}


}

/// @nodoc
abstract mixin class $ConfirmHabitBannerUploadResponseDtoCopyWith<$Res>  {
  factory $ConfirmHabitBannerUploadResponseDtoCopyWith(ConfirmHabitBannerUploadResponseDto value, $Res Function(ConfirmHabitBannerUploadResponseDto) _then) = _$ConfirmHabitBannerUploadResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, String filename
});




}
/// @nodoc
class _$ConfirmHabitBannerUploadResponseDtoCopyWithImpl<$Res>
    implements $ConfirmHabitBannerUploadResponseDtoCopyWith<$Res> {
  _$ConfirmHabitBannerUploadResponseDtoCopyWithImpl(this._self, this._then);

  final ConfirmHabitBannerUploadResponseDto _self;
  final $Res Function(ConfirmHabitBannerUploadResponseDto) _then;

/// Create a copy of ConfirmHabitBannerUploadResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? filename = null,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfirmHabitBannerUploadResponseDto].
extension ConfirmHabitBannerUploadResponseDtoPatterns on ConfirmHabitBannerUploadResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfirmHabitBannerUploadResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfirmHabitBannerUploadResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfirmHabitBannerUploadResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadResponseDto() when $default != null:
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
case _ConfirmHabitBannerUploadResponseDto() when $default != null:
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
case _ConfirmHabitBannerUploadResponseDto():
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
case _ConfirmHabitBannerUploadResponseDto() when $default != null:
return $default(_that.success,_that.filename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConfirmHabitBannerUploadResponseDto implements ConfirmHabitBannerUploadResponseDto {
  const _ConfirmHabitBannerUploadResponseDto({required this.success, required this.filename});
  factory _ConfirmHabitBannerUploadResponseDto.fromJson(Map<String, dynamic> json) => _$ConfirmHabitBannerUploadResponseDtoFromJson(json);

@override final  bool success;
@override final  String filename;

/// Create a copy of ConfirmHabitBannerUploadResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmHabitBannerUploadResponseDtoCopyWith<_ConfirmHabitBannerUploadResponseDto> get copyWith => __$ConfirmHabitBannerUploadResponseDtoCopyWithImpl<_ConfirmHabitBannerUploadResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfirmHabitBannerUploadResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmHabitBannerUploadResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,filename);

@override
String toString() {
  return 'ConfirmHabitBannerUploadResponseDto(success: $success, filename: $filename)';
}


}

/// @nodoc
abstract mixin class _$ConfirmHabitBannerUploadResponseDtoCopyWith<$Res> implements $ConfirmHabitBannerUploadResponseDtoCopyWith<$Res> {
  factory _$ConfirmHabitBannerUploadResponseDtoCopyWith(_ConfirmHabitBannerUploadResponseDto value, $Res Function(_ConfirmHabitBannerUploadResponseDto) _then) = __$ConfirmHabitBannerUploadResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, String filename
});




}
/// @nodoc
class __$ConfirmHabitBannerUploadResponseDtoCopyWithImpl<$Res>
    implements _$ConfirmHabitBannerUploadResponseDtoCopyWith<$Res> {
  __$ConfirmHabitBannerUploadResponseDtoCopyWithImpl(this._self, this._then);

  final _ConfirmHabitBannerUploadResponseDto _self;
  final $Res Function(_ConfirmHabitBannerUploadResponseDto) _then;

/// Create a copy of ConfirmHabitBannerUploadResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? filename = null,}) {
  return _then(_ConfirmHabitBannerUploadResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
