// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'time_period_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimePeriodDto {

 String get id; DateTime get timeValue; TimePeriodType get timePeriodType; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of TimePeriodDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimePeriodDtoCopyWith<TimePeriodDto> get copyWith => _$TimePeriodDtoCopyWithImpl<TimePeriodDto>(this as TimePeriodDto, _$identity);

  /// Serializes this TimePeriodDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimePeriodDto&&(identical(other.id, id) || other.id == id)&&(identical(other.timeValue, timeValue) || other.timeValue == timeValue)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,timeValue,timePeriodType,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'TimePeriodDto(id: $id, timeValue: $timeValue, timePeriodType: $timePeriodType, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $TimePeriodDtoCopyWith<$Res>  {
  factory $TimePeriodDtoCopyWith(TimePeriodDto value, $Res Function(TimePeriodDto) _then) = _$TimePeriodDtoCopyWithImpl;
@useResult
$Res call({
 String id, DateTime timeValue, TimePeriodType timePeriodType, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$TimePeriodDtoCopyWithImpl<$Res>
    implements $TimePeriodDtoCopyWith<$Res> {
  _$TimePeriodDtoCopyWithImpl(this._self, this._then);

  final TimePeriodDto _self;
  final $Res Function(TimePeriodDto) _then;

/// Create a copy of TimePeriodDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? timeValue = null,Object? timePeriodType = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timeValue: null == timeValue ? _self.timeValue : timeValue // ignore: cast_nullable_to_non_nullable
as DateTime,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TimePeriodDto].
extension TimePeriodDtoPatterns on TimePeriodDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimePeriodDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimePeriodDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimePeriodDto value)  $default,){
final _that = this;
switch (_that) {
case _TimePeriodDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimePeriodDto value)?  $default,){
final _that = this;
switch (_that) {
case _TimePeriodDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime timeValue,  TimePeriodType timePeriodType,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimePeriodDto() when $default != null:
return $default(_that.id,_that.timeValue,_that.timePeriodType,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime timeValue,  TimePeriodType timePeriodType,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _TimePeriodDto():
return $default(_that.id,_that.timeValue,_that.timePeriodType,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime timeValue,  TimePeriodType timePeriodType,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _TimePeriodDto() when $default != null:
return $default(_that.id,_that.timeValue,_that.timePeriodType,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimePeriodDto implements TimePeriodDto {
  const _TimePeriodDto({required this.id, required this.timeValue, required this.timePeriodType, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _TimePeriodDto.fromJson(Map<String, dynamic> json) => _$TimePeriodDtoFromJson(json);

@override final  String id;
@override final  DateTime timeValue;
@override final  TimePeriodType timePeriodType;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of TimePeriodDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimePeriodDtoCopyWith<_TimePeriodDto> get copyWith => __$TimePeriodDtoCopyWithImpl<_TimePeriodDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimePeriodDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimePeriodDto&&(identical(other.id, id) || other.id == id)&&(identical(other.timeValue, timeValue) || other.timeValue == timeValue)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,timeValue,timePeriodType,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'TimePeriodDto(id: $id, timeValue: $timeValue, timePeriodType: $timePeriodType, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$TimePeriodDtoCopyWith<$Res> implements $TimePeriodDtoCopyWith<$Res> {
  factory _$TimePeriodDtoCopyWith(_TimePeriodDto value, $Res Function(_TimePeriodDto) _then) = __$TimePeriodDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime timeValue, TimePeriodType timePeriodType, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$TimePeriodDtoCopyWithImpl<$Res>
    implements _$TimePeriodDtoCopyWith<$Res> {
  __$TimePeriodDtoCopyWithImpl(this._self, this._then);

  final _TimePeriodDto _self;
  final $Res Function(_TimePeriodDto) _then;

/// Create a copy of TimePeriodDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? timeValue = null,Object? timePeriodType = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_TimePeriodDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timeValue: null == timeValue ? _self.timeValue : timeValue // ignore: cast_nullable_to_non_nullable
as DateTime,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
