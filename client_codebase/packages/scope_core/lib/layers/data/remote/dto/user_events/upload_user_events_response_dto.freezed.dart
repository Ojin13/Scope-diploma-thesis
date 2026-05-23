// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_user_events_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadUserEventsResponseDto {

 List<String> get confirmedIds;
/// Create a copy of UploadUserEventsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadUserEventsResponseDtoCopyWith<UploadUserEventsResponseDto> get copyWith => _$UploadUserEventsResponseDtoCopyWithImpl<UploadUserEventsResponseDto>(this as UploadUserEventsResponseDto, _$identity);

  /// Serializes this UploadUserEventsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadUserEventsResponseDto&&const DeepCollectionEquality().equals(other.confirmedIds, confirmedIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(confirmedIds));

@override
String toString() {
  return 'UploadUserEventsResponseDto(confirmedIds: $confirmedIds)';
}


}

/// @nodoc
abstract mixin class $UploadUserEventsResponseDtoCopyWith<$Res>  {
  factory $UploadUserEventsResponseDtoCopyWith(UploadUserEventsResponseDto value, $Res Function(UploadUserEventsResponseDto) _then) = _$UploadUserEventsResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<String> confirmedIds
});




}
/// @nodoc
class _$UploadUserEventsResponseDtoCopyWithImpl<$Res>
    implements $UploadUserEventsResponseDtoCopyWith<$Res> {
  _$UploadUserEventsResponseDtoCopyWithImpl(this._self, this._then);

  final UploadUserEventsResponseDto _self;
  final $Res Function(UploadUserEventsResponseDto) _then;

/// Create a copy of UploadUserEventsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? confirmedIds = null,}) {
  return _then(_self.copyWith(
confirmedIds: null == confirmedIds ? _self.confirmedIds : confirmedIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadUserEventsResponseDto].
extension UploadUserEventsResponseDtoPatterns on UploadUserEventsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadUserEventsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadUserEventsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadUserEventsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadUserEventsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadUserEventsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadUserEventsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> confirmedIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadUserEventsResponseDto() when $default != null:
return $default(_that.confirmedIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> confirmedIds)  $default,) {final _that = this;
switch (_that) {
case _UploadUserEventsResponseDto():
return $default(_that.confirmedIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> confirmedIds)?  $default,) {final _that = this;
switch (_that) {
case _UploadUserEventsResponseDto() when $default != null:
return $default(_that.confirmedIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadUserEventsResponseDto implements UploadUserEventsResponseDto {
  const _UploadUserEventsResponseDto({required final  List<String> confirmedIds}): _confirmedIds = confirmedIds;
  factory _UploadUserEventsResponseDto.fromJson(Map<String, dynamic> json) => _$UploadUserEventsResponseDtoFromJson(json);

 final  List<String> _confirmedIds;
@override List<String> get confirmedIds {
  if (_confirmedIds is EqualUnmodifiableListView) return _confirmedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_confirmedIds);
}


/// Create a copy of UploadUserEventsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadUserEventsResponseDtoCopyWith<_UploadUserEventsResponseDto> get copyWith => __$UploadUserEventsResponseDtoCopyWithImpl<_UploadUserEventsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadUserEventsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadUserEventsResponseDto&&const DeepCollectionEquality().equals(other._confirmedIds, _confirmedIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_confirmedIds));

@override
String toString() {
  return 'UploadUserEventsResponseDto(confirmedIds: $confirmedIds)';
}


}

/// @nodoc
abstract mixin class _$UploadUserEventsResponseDtoCopyWith<$Res> implements $UploadUserEventsResponseDtoCopyWith<$Res> {
  factory _$UploadUserEventsResponseDtoCopyWith(_UploadUserEventsResponseDto value, $Res Function(_UploadUserEventsResponseDto) _then) = __$UploadUserEventsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<String> confirmedIds
});




}
/// @nodoc
class __$UploadUserEventsResponseDtoCopyWithImpl<$Res>
    implements _$UploadUserEventsResponseDtoCopyWith<$Res> {
  __$UploadUserEventsResponseDtoCopyWithImpl(this._self, this._then);

  final _UploadUserEventsResponseDto _self;
  final $Res Function(_UploadUserEventsResponseDto) _then;

/// Create a copy of UploadUserEventsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? confirmedIds = null,}) {
  return _then(_UploadUserEventsResponseDto(
confirmedIds: null == confirmedIds ? _self._confirmedIds : confirmedIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
