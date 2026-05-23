// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_event_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserEventDto {

 String get id; UserEventType get eventType; String get eventData; DateTime get createdAt;
/// Create a copy of UserEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEventDtoCopyWith<UserEventDto> get copyWith => _$UserEventDtoCopyWithImpl<UserEventDto>(this as UserEventDto, _$identity);

  /// Serializes this UserEventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.eventData, eventData) || other.eventData == eventData)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,eventType,eventData,createdAt);

@override
String toString() {
  return 'UserEventDto(id: $id, eventType: $eventType, eventData: $eventData, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $UserEventDtoCopyWith<$Res>  {
  factory $UserEventDtoCopyWith(UserEventDto value, $Res Function(UserEventDto) _then) = _$UserEventDtoCopyWithImpl;
@useResult
$Res call({
 String id, UserEventType eventType, String eventData, DateTime createdAt
});




}
/// @nodoc
class _$UserEventDtoCopyWithImpl<$Res>
    implements $UserEventDtoCopyWith<$Res> {
  _$UserEventDtoCopyWithImpl(this._self, this._then);

  final UserEventDto _self;
  final $Res Function(UserEventDto) _then;

/// Create a copy of UserEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? eventType = null,Object? eventData = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as UserEventType,eventData: null == eventData ? _self.eventData : eventData // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [UserEventDto].
extension UserEventDtoPatterns on UserEventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEventDto value)  $default,){
final _that = this;
switch (_that) {
case _UserEventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEventDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserEventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  UserEventType eventType,  String eventData,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEventDto() when $default != null:
return $default(_that.id,_that.eventType,_that.eventData,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  UserEventType eventType,  String eventData,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _UserEventDto():
return $default(_that.id,_that.eventType,_that.eventData,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  UserEventType eventType,  String eventData,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _UserEventDto() when $default != null:
return $default(_that.id,_that.eventType,_that.eventData,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserEventDto implements UserEventDto {
  const _UserEventDto({required this.id, required this.eventType, required this.eventData, required this.createdAt});
  factory _UserEventDto.fromJson(Map<String, dynamic> json) => _$UserEventDtoFromJson(json);

@override final  String id;
@override final  UserEventType eventType;
@override final  String eventData;
@override final  DateTime createdAt;

/// Create a copy of UserEventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEventDtoCopyWith<_UserEventDto> get copyWith => __$UserEventDtoCopyWithImpl<_UserEventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserEventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.eventData, eventData) || other.eventData == eventData)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,eventType,eventData,createdAt);

@override
String toString() {
  return 'UserEventDto(id: $id, eventType: $eventType, eventData: $eventData, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$UserEventDtoCopyWith<$Res> implements $UserEventDtoCopyWith<$Res> {
  factory _$UserEventDtoCopyWith(_UserEventDto value, $Res Function(_UserEventDto) _then) = __$UserEventDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, UserEventType eventType, String eventData, DateTime createdAt
});




}
/// @nodoc
class __$UserEventDtoCopyWithImpl<$Res>
    implements _$UserEventDtoCopyWith<$Res> {
  __$UserEventDtoCopyWithImpl(this._self, this._then);

  final _UserEventDto _self;
  final $Res Function(_UserEventDto) _then;

/// Create a copy of UserEventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? eventType = null,Object? eventData = null,Object? createdAt = null,}) {
  return _then(_UserEventDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as UserEventType,eventData: null == eventData ? _self.eventData : eventData // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
