// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_user_events_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadUserEventsRequestDto {

 List<UserEventDto> get events;
/// Create a copy of UploadUserEventsRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadUserEventsRequestDtoCopyWith<UploadUserEventsRequestDto> get copyWith => _$UploadUserEventsRequestDtoCopyWithImpl<UploadUserEventsRequestDto>(this as UploadUserEventsRequestDto, _$identity);

  /// Serializes this UploadUserEventsRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadUserEventsRequestDto&&const DeepCollectionEquality().equals(other.events, events));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(events));

@override
String toString() {
  return 'UploadUserEventsRequestDto(events: $events)';
}


}

/// @nodoc
abstract mixin class $UploadUserEventsRequestDtoCopyWith<$Res>  {
  factory $UploadUserEventsRequestDtoCopyWith(UploadUserEventsRequestDto value, $Res Function(UploadUserEventsRequestDto) _then) = _$UploadUserEventsRequestDtoCopyWithImpl;
@useResult
$Res call({
 List<UserEventDto> events
});




}
/// @nodoc
class _$UploadUserEventsRequestDtoCopyWithImpl<$Res>
    implements $UploadUserEventsRequestDtoCopyWith<$Res> {
  _$UploadUserEventsRequestDtoCopyWithImpl(this._self, this._then);

  final UploadUserEventsRequestDto _self;
  final $Res Function(UploadUserEventsRequestDto) _then;

/// Create a copy of UploadUserEventsRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? events = null,}) {
  return _then(_self.copyWith(
events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<UserEventDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadUserEventsRequestDto].
extension UploadUserEventsRequestDtoPatterns on UploadUserEventsRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadUserEventsRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadUserEventsRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadUserEventsRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadUserEventsRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadUserEventsRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadUserEventsRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<UserEventDto> events)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadUserEventsRequestDto() when $default != null:
return $default(_that.events);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<UserEventDto> events)  $default,) {final _that = this;
switch (_that) {
case _UploadUserEventsRequestDto():
return $default(_that.events);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<UserEventDto> events)?  $default,) {final _that = this;
switch (_that) {
case _UploadUserEventsRequestDto() when $default != null:
return $default(_that.events);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadUserEventsRequestDto implements UploadUserEventsRequestDto {
  const _UploadUserEventsRequestDto({required final  List<UserEventDto> events}): _events = events;
  factory _UploadUserEventsRequestDto.fromJson(Map<String, dynamic> json) => _$UploadUserEventsRequestDtoFromJson(json);

 final  List<UserEventDto> _events;
@override List<UserEventDto> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}


/// Create a copy of UploadUserEventsRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadUserEventsRequestDtoCopyWith<_UploadUserEventsRequestDto> get copyWith => __$UploadUserEventsRequestDtoCopyWithImpl<_UploadUserEventsRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadUserEventsRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadUserEventsRequestDto&&const DeepCollectionEquality().equals(other._events, _events));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_events));

@override
String toString() {
  return 'UploadUserEventsRequestDto(events: $events)';
}


}

/// @nodoc
abstract mixin class _$UploadUserEventsRequestDtoCopyWith<$Res> implements $UploadUserEventsRequestDtoCopyWith<$Res> {
  factory _$UploadUserEventsRequestDtoCopyWith(_UploadUserEventsRequestDto value, $Res Function(_UploadUserEventsRequestDto) _then) = __$UploadUserEventsRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 List<UserEventDto> events
});




}
/// @nodoc
class __$UploadUserEventsRequestDtoCopyWithImpl<$Res>
    implements _$UploadUserEventsRequestDtoCopyWith<$Res> {
  __$UploadUserEventsRequestDtoCopyWithImpl(this._self, this._then);

  final _UploadUserEventsRequestDto _self;
  final $Res Function(_UploadUserEventsRequestDto) _then;

/// Create a copy of UploadUserEventsRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? events = null,}) {
  return _then(_UploadUserEventsRequestDto(
events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<UserEventDto>,
  ));
}


}

// dart format on
