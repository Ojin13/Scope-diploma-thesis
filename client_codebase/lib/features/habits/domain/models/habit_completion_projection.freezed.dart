// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_completion_projection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitCompletionProjection {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; int get projectionValue; String get projectionDescription; ProjectionTimePeriod get timePeriod; ProjectionVariant get variant; HabitUnit get habitUnit; String get premadeHabitId; bool get isDeleted;
/// Create a copy of HabitCompletionProjection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCompletionProjectionCopyWith<HabitCompletionProjection> get copyWith => _$HabitCompletionProjectionCopyWithImpl<HabitCompletionProjection>(this as HabitCompletionProjection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCompletionProjection&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.projectionValue, projectionValue) || other.projectionValue == projectionValue)&&(identical(other.projectionDescription, projectionDescription) || other.projectionDescription == projectionDescription)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.habitUnit, habitUnit) || other.habitUnit == habitUnit)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,projectionValue,projectionDescription,timePeriod,variant,habitUnit,premadeHabitId,isDeleted);

@override
String toString() {
  return 'HabitCompletionProjection(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, projectionValue: $projectionValue, projectionDescription: $projectionDescription, timePeriod: $timePeriod, variant: $variant, habitUnit: $habitUnit, premadeHabitId: $premadeHabitId, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $HabitCompletionProjectionCopyWith<$Res>  {
  factory $HabitCompletionProjectionCopyWith(HabitCompletionProjection value, $Res Function(HabitCompletionProjection) _then) = _$HabitCompletionProjectionCopyWithImpl;
@useResult
$Res call({
 String id, int projectionValue, String projectionDescription, ProjectionTimePeriod timePeriod, ProjectionVariant variant, HabitUnit habitUnit, String premadeHabitId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});


$HabitUnitCopyWith<$Res> get habitUnit;

}
/// @nodoc
class _$HabitCompletionProjectionCopyWithImpl<$Res>
    implements $HabitCompletionProjectionCopyWith<$Res> {
  _$HabitCompletionProjectionCopyWithImpl(this._self, this._then);

  final HabitCompletionProjection _self;
  final $Res Function(HabitCompletionProjection) _then;

/// Create a copy of HabitCompletionProjection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? projectionValue = null,Object? projectionDescription = null,Object? timePeriod = null,Object? variant = null,Object? habitUnit = null,Object? premadeHabitId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,projectionValue: null == projectionValue ? _self.projectionValue : projectionValue // ignore: cast_nullable_to_non_nullable
as int,projectionDescription: null == projectionDescription ? _self.projectionDescription : projectionDescription // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as ProjectionTimePeriod,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as ProjectionVariant,habitUnit: null == habitUnit ? _self.habitUnit : habitUnit // ignore: cast_nullable_to_non_nullable
as HabitUnit,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of HabitCompletionProjection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<$Res> get habitUnit {
  
  return $HabitUnitCopyWith<$Res>(_self.habitUnit, (value) {
    return _then(_self.copyWith(habitUnit: value));
  });
}
}


/// Adds pattern-matching-related methods to [HabitCompletionProjection].
extension HabitCompletionProjectionPatterns on HabitCompletionProjection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitCompletionProjection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitCompletionProjection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitCompletionProjection value)  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionProjection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitCompletionProjection value)?  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionProjection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int projectionValue,  String projectionDescription,  ProjectionTimePeriod timePeriod,  ProjectionVariant variant,  HabitUnit habitUnit,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitCompletionProjection() when $default != null:
return $default(_that.id,_that.projectionValue,_that.projectionDescription,_that.timePeriod,_that.variant,_that.habitUnit,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int projectionValue,  String projectionDescription,  ProjectionTimePeriod timePeriod,  ProjectionVariant variant,  HabitUnit habitUnit,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionProjection():
return $default(_that.id,_that.projectionValue,_that.projectionDescription,_that.timePeriod,_that.variant,_that.habitUnit,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int projectionValue,  String projectionDescription,  ProjectionTimePeriod timePeriod,  ProjectionVariant variant,  HabitUnit habitUnit,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionProjection() when $default != null:
return $default(_that.id,_that.projectionValue,_that.projectionDescription,_that.timePeriod,_that.variant,_that.habitUnit,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _HabitCompletionProjection extends HabitCompletionProjection {
   _HabitCompletionProjection({required this.id, required this.projectionValue, required this.projectionDescription, required this.timePeriod, required this.variant, required this.habitUnit, required this.premadeHabitId, required this.isDeleted, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  int projectionValue;
@override final  String projectionDescription;
@override final  ProjectionTimePeriod timePeriod;
@override final  ProjectionVariant variant;
@override final  HabitUnit habitUnit;
@override final  String premadeHabitId;
@override final  bool isDeleted;

/// Create a copy of HabitCompletionProjection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCompletionProjectionCopyWith<_HabitCompletionProjection> get copyWith => __$HabitCompletionProjectionCopyWithImpl<_HabitCompletionProjection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitCompletionProjection&&(identical(other.id, id) || other.id == id)&&(identical(other.projectionValue, projectionValue) || other.projectionValue == projectionValue)&&(identical(other.projectionDescription, projectionDescription) || other.projectionDescription == projectionDescription)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.habitUnit, habitUnit) || other.habitUnit == habitUnit)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,projectionValue,projectionDescription,timePeriod,variant,habitUnit,premadeHabitId,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'HabitCompletionProjection(id: $id, projectionValue: $projectionValue, projectionDescription: $projectionDescription, timePeriod: $timePeriod, variant: $variant, habitUnit: $habitUnit, premadeHabitId: $premadeHabitId, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$HabitCompletionProjectionCopyWith<$Res> implements $HabitCompletionProjectionCopyWith<$Res> {
  factory _$HabitCompletionProjectionCopyWith(_HabitCompletionProjection value, $Res Function(_HabitCompletionProjection) _then) = __$HabitCompletionProjectionCopyWithImpl;
@override @useResult
$Res call({
 String id, int projectionValue, String projectionDescription, ProjectionTimePeriod timePeriod, ProjectionVariant variant, HabitUnit habitUnit, String premadeHabitId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $HabitUnitCopyWith<$Res> get habitUnit;

}
/// @nodoc
class __$HabitCompletionProjectionCopyWithImpl<$Res>
    implements _$HabitCompletionProjectionCopyWith<$Res> {
  __$HabitCompletionProjectionCopyWithImpl(this._self, this._then);

  final _HabitCompletionProjection _self;
  final $Res Function(_HabitCompletionProjection) _then;

/// Create a copy of HabitCompletionProjection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? projectionValue = null,Object? projectionDescription = null,Object? timePeriod = null,Object? variant = null,Object? habitUnit = null,Object? premadeHabitId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_HabitCompletionProjection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,projectionValue: null == projectionValue ? _self.projectionValue : projectionValue // ignore: cast_nullable_to_non_nullable
as int,projectionDescription: null == projectionDescription ? _self.projectionDescription : projectionDescription // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as ProjectionTimePeriod,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as ProjectionVariant,habitUnit: null == habitUnit ? _self.habitUnit : habitUnit // ignore: cast_nullable_to_non_nullable
as HabitUnit,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of HabitCompletionProjection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<$Res> get habitUnit {
  
  return $HabitUnitCopyWith<$Res>(_self.habitUnit, (value) {
    return _then(_self.copyWith(habitUnit: value));
  });
}
}

// dart format on
