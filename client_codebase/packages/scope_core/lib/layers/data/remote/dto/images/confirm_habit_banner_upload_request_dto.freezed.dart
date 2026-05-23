// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'confirm_habit_banner_upload_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfirmHabitBannerUploadRequestDto {

 String get premadeHabitId; String get filename;
/// Create a copy of ConfirmHabitBannerUploadRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmHabitBannerUploadRequestDtoCopyWith<ConfirmHabitBannerUploadRequestDto> get copyWith => _$ConfirmHabitBannerUploadRequestDtoCopyWithImpl<ConfirmHabitBannerUploadRequestDto>(this as ConfirmHabitBannerUploadRequestDto, _$identity);

  /// Serializes this ConfirmHabitBannerUploadRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmHabitBannerUploadRequestDto&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,premadeHabitId,filename);

@override
String toString() {
  return 'ConfirmHabitBannerUploadRequestDto(premadeHabitId: $premadeHabitId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class $ConfirmHabitBannerUploadRequestDtoCopyWith<$Res>  {
  factory $ConfirmHabitBannerUploadRequestDtoCopyWith(ConfirmHabitBannerUploadRequestDto value, $Res Function(ConfirmHabitBannerUploadRequestDto) _then) = _$ConfirmHabitBannerUploadRequestDtoCopyWithImpl;
@useResult
$Res call({
 String premadeHabitId, String filename
});




}
/// @nodoc
class _$ConfirmHabitBannerUploadRequestDtoCopyWithImpl<$Res>
    implements $ConfirmHabitBannerUploadRequestDtoCopyWith<$Res> {
  _$ConfirmHabitBannerUploadRequestDtoCopyWithImpl(this._self, this._then);

  final ConfirmHabitBannerUploadRequestDto _self;
  final $Res Function(ConfirmHabitBannerUploadRequestDto) _then;

/// Create a copy of ConfirmHabitBannerUploadRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? premadeHabitId = null,Object? filename = null,}) {
  return _then(_self.copyWith(
premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfirmHabitBannerUploadRequestDto].
extension ConfirmHabitBannerUploadRequestDtoPatterns on ConfirmHabitBannerUploadRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfirmHabitBannerUploadRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfirmHabitBannerUploadRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfirmHabitBannerUploadRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String premadeHabitId,  String filename)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadRequestDto() when $default != null:
return $default(_that.premadeHabitId,_that.filename);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String premadeHabitId,  String filename)  $default,) {final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadRequestDto():
return $default(_that.premadeHabitId,_that.filename);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String premadeHabitId,  String filename)?  $default,) {final _that = this;
switch (_that) {
case _ConfirmHabitBannerUploadRequestDto() when $default != null:
return $default(_that.premadeHabitId,_that.filename);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConfirmHabitBannerUploadRequestDto implements ConfirmHabitBannerUploadRequestDto {
  const _ConfirmHabitBannerUploadRequestDto({required this.premadeHabitId, required this.filename});
  factory _ConfirmHabitBannerUploadRequestDto.fromJson(Map<String, dynamic> json) => _$ConfirmHabitBannerUploadRequestDtoFromJson(json);

@override final  String premadeHabitId;
@override final  String filename;

/// Create a copy of ConfirmHabitBannerUploadRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmHabitBannerUploadRequestDtoCopyWith<_ConfirmHabitBannerUploadRequestDto> get copyWith => __$ConfirmHabitBannerUploadRequestDtoCopyWithImpl<_ConfirmHabitBannerUploadRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfirmHabitBannerUploadRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmHabitBannerUploadRequestDto&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.filename, filename) || other.filename == filename));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,premadeHabitId,filename);

@override
String toString() {
  return 'ConfirmHabitBannerUploadRequestDto(premadeHabitId: $premadeHabitId, filename: $filename)';
}


}

/// @nodoc
abstract mixin class _$ConfirmHabitBannerUploadRequestDtoCopyWith<$Res> implements $ConfirmHabitBannerUploadRequestDtoCopyWith<$Res> {
  factory _$ConfirmHabitBannerUploadRequestDtoCopyWith(_ConfirmHabitBannerUploadRequestDto value, $Res Function(_ConfirmHabitBannerUploadRequestDto) _then) = __$ConfirmHabitBannerUploadRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String premadeHabitId, String filename
});




}
/// @nodoc
class __$ConfirmHabitBannerUploadRequestDtoCopyWithImpl<$Res>
    implements _$ConfirmHabitBannerUploadRequestDtoCopyWith<$Res> {
  __$ConfirmHabitBannerUploadRequestDtoCopyWithImpl(this._self, this._then);

  final _ConfirmHabitBannerUploadRequestDto _self;
  final $Res Function(_ConfirmHabitBannerUploadRequestDto) _then;

/// Create a copy of ConfirmHabitBannerUploadRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? premadeHabitId = null,Object? filename = null,}) {
  return _then(_ConfirmHabitBannerUploadRequestDto(
premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
