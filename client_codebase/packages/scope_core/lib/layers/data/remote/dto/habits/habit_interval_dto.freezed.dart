// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_interval_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitIntervalDto {

 String get id; GoalIntervalType get goalIntervalType; ShowHabitIntervalType get showHabitIntervalType; String get showHabitOnDays; DateTime get startDate; double get completionGoal; bool get isGlobal; String get habitUnitId; String get goalUnitId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get habitId; DateTime? get endDate; bool get isTemplate;
/// Create a copy of HabitIntervalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitIntervalDtoCopyWith<HabitIntervalDto> get copyWith => _$HabitIntervalDtoCopyWithImpl<HabitIntervalDto>(this as HabitIntervalDto, _$identity);

  /// Serializes this HabitIntervalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitIntervalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.habitUnitId, habitUnitId) || other.habitUnitId == habitUnitId)&&(identical(other.goalUnitId, goalUnitId) || other.goalUnitId == goalUnitId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,goalIntervalType,showHabitIntervalType,showHabitOnDays,startDate,completionGoal,isGlobal,habitUnitId,goalUnitId,createdAt,updatedAt,isDeleted,habitId,endDate,isTemplate);

@override
String toString() {
  return 'HabitIntervalDto(id: $id, goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, startDate: $startDate, completionGoal: $completionGoal, isGlobal: $isGlobal, habitUnitId: $habitUnitId, goalUnitId: $goalUnitId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, habitId: $habitId, endDate: $endDate, isTemplate: $isTemplate)';
}


}

/// @nodoc
abstract mixin class $HabitIntervalDtoCopyWith<$Res>  {
  factory $HabitIntervalDtoCopyWith(HabitIntervalDto value, $Res Function(HabitIntervalDto) _then) = _$HabitIntervalDtoCopyWithImpl;
@useResult
$Res call({
 String id, GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, DateTime startDate, double completionGoal, bool isGlobal, String habitUnitId, String goalUnitId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? habitId, DateTime? endDate, bool isTemplate
});




}
/// @nodoc
class _$HabitIntervalDtoCopyWithImpl<$Res>
    implements $HabitIntervalDtoCopyWith<$Res> {
  _$HabitIntervalDtoCopyWithImpl(this._self, this._then);

  final HabitIntervalDto _self;
  final $Res Function(HabitIntervalDto) _then;

/// Create a copy of HabitIntervalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? startDate = null,Object? completionGoal = null,Object? isGlobal = null,Object? habitUnitId = null,Object? goalUnitId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? habitId = freezed,Object? endDate = freezed,Object? isTemplate = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,showHabitIntervalType: null == showHabitIntervalType ? _self.showHabitIntervalType : showHabitIntervalType // ignore: cast_nullable_to_non_nullable
as ShowHabitIntervalType,showHabitOnDays: null == showHabitOnDays ? _self.showHabitOnDays : showHabitOnDays // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,completionGoal: null == completionGoal ? _self.completionGoal : completionGoal // ignore: cast_nullable_to_non_nullable
as double,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,habitUnitId: null == habitUnitId ? _self.habitUnitId : habitUnitId // ignore: cast_nullable_to_non_nullable
as String,goalUnitId: null == goalUnitId ? _self.goalUnitId : goalUnitId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitIntervalDto].
extension HabitIntervalDtoPatterns on HabitIntervalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitIntervalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitIntervalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitIntervalDto value)  $default,){
final _that = this;
switch (_that) {
case _HabitIntervalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitIntervalDto value)?  $default,){
final _that = this;
switch (_that) {
case _HabitIntervalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  DateTime startDate,  double completionGoal,  bool isGlobal,  String habitUnitId,  String goalUnitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? habitId,  DateTime? endDate,  bool isTemplate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitIntervalDto() when $default != null:
return $default(_that.id,_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.startDate,_that.completionGoal,_that.isGlobal,_that.habitUnitId,_that.goalUnitId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.habitId,_that.endDate,_that.isTemplate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  DateTime startDate,  double completionGoal,  bool isGlobal,  String habitUnitId,  String goalUnitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? habitId,  DateTime? endDate,  bool isTemplate)  $default,) {final _that = this;
switch (_that) {
case _HabitIntervalDto():
return $default(_that.id,_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.startDate,_that.completionGoal,_that.isGlobal,_that.habitUnitId,_that.goalUnitId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.habitId,_that.endDate,_that.isTemplate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  DateTime startDate,  double completionGoal,  bool isGlobal,  String habitUnitId,  String goalUnitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? habitId,  DateTime? endDate,  bool isTemplate)?  $default,) {final _that = this;
switch (_that) {
case _HabitIntervalDto() when $default != null:
return $default(_that.id,_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.startDate,_that.completionGoal,_that.isGlobal,_that.habitUnitId,_that.goalUnitId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.habitId,_that.endDate,_that.isTemplate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitIntervalDto implements HabitIntervalDto {
  const _HabitIntervalDto({required this.id, required this.goalIntervalType, required this.showHabitIntervalType, required this.showHabitOnDays, required this.startDate, required this.completionGoal, required this.isGlobal, required this.habitUnitId, required this.goalUnitId, required this.createdAt, required this.updatedAt, required this.isDeleted, this.habitId, this.endDate, this.isTemplate = false});
  factory _HabitIntervalDto.fromJson(Map<String, dynamic> json) => _$HabitIntervalDtoFromJson(json);

@override final  String id;
@override final  GoalIntervalType goalIntervalType;
@override final  ShowHabitIntervalType showHabitIntervalType;
@override final  String showHabitOnDays;
@override final  DateTime startDate;
@override final  double completionGoal;
@override final  bool isGlobal;
@override final  String habitUnitId;
@override final  String goalUnitId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? habitId;
@override final  DateTime? endDate;
@override@JsonKey() final  bool isTemplate;

/// Create a copy of HabitIntervalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitIntervalDtoCopyWith<_HabitIntervalDto> get copyWith => __$HabitIntervalDtoCopyWithImpl<_HabitIntervalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitIntervalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitIntervalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.habitUnitId, habitUnitId) || other.habitUnitId == habitUnitId)&&(identical(other.goalUnitId, goalUnitId) || other.goalUnitId == goalUnitId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,goalIntervalType,showHabitIntervalType,showHabitOnDays,startDate,completionGoal,isGlobal,habitUnitId,goalUnitId,createdAt,updatedAt,isDeleted,habitId,endDate,isTemplate);

@override
String toString() {
  return 'HabitIntervalDto(id: $id, goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, startDate: $startDate, completionGoal: $completionGoal, isGlobal: $isGlobal, habitUnitId: $habitUnitId, goalUnitId: $goalUnitId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, habitId: $habitId, endDate: $endDate, isTemplate: $isTemplate)';
}


}

/// @nodoc
abstract mixin class _$HabitIntervalDtoCopyWith<$Res> implements $HabitIntervalDtoCopyWith<$Res> {
  factory _$HabitIntervalDtoCopyWith(_HabitIntervalDto value, $Res Function(_HabitIntervalDto) _then) = __$HabitIntervalDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, DateTime startDate, double completionGoal, bool isGlobal, String habitUnitId, String goalUnitId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? habitId, DateTime? endDate, bool isTemplate
});




}
/// @nodoc
class __$HabitIntervalDtoCopyWithImpl<$Res>
    implements _$HabitIntervalDtoCopyWith<$Res> {
  __$HabitIntervalDtoCopyWithImpl(this._self, this._then);

  final _HabitIntervalDto _self;
  final $Res Function(_HabitIntervalDto) _then;

/// Create a copy of HabitIntervalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? startDate = null,Object? completionGoal = null,Object? isGlobal = null,Object? habitUnitId = null,Object? goalUnitId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? habitId = freezed,Object? endDate = freezed,Object? isTemplate = null,}) {
  return _then(_HabitIntervalDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,showHabitIntervalType: null == showHabitIntervalType ? _self.showHabitIntervalType : showHabitIntervalType // ignore: cast_nullable_to_non_nullable
as ShowHabitIntervalType,showHabitOnDays: null == showHabitOnDays ? _self.showHabitOnDays : showHabitOnDays // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,completionGoal: null == completionGoal ? _self.completionGoal : completionGoal // ignore: cast_nullable_to_non_nullable
as double,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,habitUnitId: null == habitUnitId ? _self.habitUnitId : habitUnitId // ignore: cast_nullable_to_non_nullable
as String,goalUnitId: null == goalUnitId ? _self.goalUnitId : goalUnitId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
