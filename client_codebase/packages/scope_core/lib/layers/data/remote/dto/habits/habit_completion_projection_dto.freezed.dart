// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_completion_projection_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitCompletionProjectionDto {

 String get id; String get premadeHabitId; int get projectionValue; String get projectionDescription; ProjectionTimePeriod get timePeriod; ProjectionVariant get variant; String get unitId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of HabitCompletionProjectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCompletionProjectionDtoCopyWith<HabitCompletionProjectionDto> get copyWith => _$HabitCompletionProjectionDtoCopyWithImpl<HabitCompletionProjectionDto>(this as HabitCompletionProjectionDto, _$identity);

  /// Serializes this HabitCompletionProjectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCompletionProjectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.projectionValue, projectionValue) || other.projectionValue == projectionValue)&&(identical(other.projectionDescription, projectionDescription) || other.projectionDescription == projectionDescription)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeHabitId,projectionValue,projectionDescription,timePeriod,variant,unitId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'HabitCompletionProjectionDto(id: $id, premadeHabitId: $premadeHabitId, projectionValue: $projectionValue, projectionDescription: $projectionDescription, timePeriod: $timePeriod, variant: $variant, unitId: $unitId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $HabitCompletionProjectionDtoCopyWith<$Res>  {
  factory $HabitCompletionProjectionDtoCopyWith(HabitCompletionProjectionDto value, $Res Function(HabitCompletionProjectionDto) _then) = _$HabitCompletionProjectionDtoCopyWithImpl;
@useResult
$Res call({
 String id, String premadeHabitId, int projectionValue, String projectionDescription, ProjectionTimePeriod timePeriod, ProjectionVariant variant, String unitId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$HabitCompletionProjectionDtoCopyWithImpl<$Res>
    implements $HabitCompletionProjectionDtoCopyWith<$Res> {
  _$HabitCompletionProjectionDtoCopyWithImpl(this._self, this._then);

  final HabitCompletionProjectionDto _self;
  final $Res Function(HabitCompletionProjectionDto) _then;

/// Create a copy of HabitCompletionProjectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeHabitId = null,Object? projectionValue = null,Object? projectionDescription = null,Object? timePeriod = null,Object? variant = null,Object? unitId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,projectionValue: null == projectionValue ? _self.projectionValue : projectionValue // ignore: cast_nullable_to_non_nullable
as int,projectionDescription: null == projectionDescription ? _self.projectionDescription : projectionDescription // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as ProjectionTimePeriod,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as ProjectionVariant,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitCompletionProjectionDto].
extension HabitCompletionProjectionDtoPatterns on HabitCompletionProjectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitCompletionProjectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitCompletionProjectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitCompletionProjectionDto value)  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionProjectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitCompletionProjectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionProjectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeHabitId,  int projectionValue,  String projectionDescription,  ProjectionTimePeriod timePeriod,  ProjectionVariant variant,  String unitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitCompletionProjectionDto() when $default != null:
return $default(_that.id,_that.premadeHabitId,_that.projectionValue,_that.projectionDescription,_that.timePeriod,_that.variant,_that.unitId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeHabitId,  int projectionValue,  String projectionDescription,  ProjectionTimePeriod timePeriod,  ProjectionVariant variant,  String unitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionProjectionDto():
return $default(_that.id,_that.premadeHabitId,_that.projectionValue,_that.projectionDescription,_that.timePeriod,_that.variant,_that.unitId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeHabitId,  int projectionValue,  String projectionDescription,  ProjectionTimePeriod timePeriod,  ProjectionVariant variant,  String unitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionProjectionDto() when $default != null:
return $default(_that.id,_that.premadeHabitId,_that.projectionValue,_that.projectionDescription,_that.timePeriod,_that.variant,_that.unitId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitCompletionProjectionDto implements HabitCompletionProjectionDto {
  const _HabitCompletionProjectionDto({required this.id, required this.premadeHabitId, required this.projectionValue, required this.projectionDescription, required this.timePeriod, required this.variant, required this.unitId, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _HabitCompletionProjectionDto.fromJson(Map<String, dynamic> json) => _$HabitCompletionProjectionDtoFromJson(json);

@override final  String id;
@override final  String premadeHabitId;
@override final  int projectionValue;
@override final  String projectionDescription;
@override final  ProjectionTimePeriod timePeriod;
@override final  ProjectionVariant variant;
@override final  String unitId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of HabitCompletionProjectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCompletionProjectionDtoCopyWith<_HabitCompletionProjectionDto> get copyWith => __$HabitCompletionProjectionDtoCopyWithImpl<_HabitCompletionProjectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitCompletionProjectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitCompletionProjectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.projectionValue, projectionValue) || other.projectionValue == projectionValue)&&(identical(other.projectionDescription, projectionDescription) || other.projectionDescription == projectionDescription)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeHabitId,projectionValue,projectionDescription,timePeriod,variant,unitId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'HabitCompletionProjectionDto(id: $id, premadeHabitId: $premadeHabitId, projectionValue: $projectionValue, projectionDescription: $projectionDescription, timePeriod: $timePeriod, variant: $variant, unitId: $unitId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$HabitCompletionProjectionDtoCopyWith<$Res> implements $HabitCompletionProjectionDtoCopyWith<$Res> {
  factory _$HabitCompletionProjectionDtoCopyWith(_HabitCompletionProjectionDto value, $Res Function(_HabitCompletionProjectionDto) _then) = __$HabitCompletionProjectionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeHabitId, int projectionValue, String projectionDescription, ProjectionTimePeriod timePeriod, ProjectionVariant variant, String unitId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$HabitCompletionProjectionDtoCopyWithImpl<$Res>
    implements _$HabitCompletionProjectionDtoCopyWith<$Res> {
  __$HabitCompletionProjectionDtoCopyWithImpl(this._self, this._then);

  final _HabitCompletionProjectionDto _self;
  final $Res Function(_HabitCompletionProjectionDto) _then;

/// Create a copy of HabitCompletionProjectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeHabitId = null,Object? projectionValue = null,Object? projectionDescription = null,Object? timePeriod = null,Object? variant = null,Object? unitId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_HabitCompletionProjectionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,projectionValue: null == projectionValue ? _self.projectionValue : projectionValue // ignore: cast_nullable_to_non_nullable
as int,projectionDescription: null == projectionDescription ? _self.projectionDescription : projectionDescription // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as ProjectionTimePeriod,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as ProjectionVariant,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
