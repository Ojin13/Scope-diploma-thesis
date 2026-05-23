// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_interval.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitInterval {

 DateTime get createdAt; DateTime get updatedAtUtc; DateTime get startDate; String get id; GoalIntervalType get goalIntervalType; ShowHabitIntervalType get showHabitIntervalType; String get showHabitOnDays; double get completionGoal; String get habitUnitId; String get goalUnitId; bool get isDeleted; String? get habitId;// Reserved for default habit intervals common for all users (eg daily, weekly, monthly...)
 bool get isGlobal;// Template intervals belong to custom premade habits (habitId=null, userId=null).
// They are fetched on-demand via Step 4 sync, never via the regular sync query.
 bool get isTemplate; DateTime? get endDate;
/// Create a copy of HabitInterval
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitIntervalCopyWith<HabitInterval> get copyWith => _$HabitIntervalCopyWithImpl<HabitInterval>(this as HabitInterval, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitInterval&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.id, id) || other.id == id)&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal)&&(identical(other.habitUnitId, habitUnitId) || other.habitUnitId == habitUnitId)&&(identical(other.goalUnitId, goalUnitId) || other.goalUnitId == goalUnitId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.endDate, endDate) || other.endDate == endDate));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,startDate,id,goalIntervalType,showHabitIntervalType,showHabitOnDays,completionGoal,habitUnitId,goalUnitId,isDeleted,habitId,isGlobal,isTemplate,endDate);

@override
String toString() {
  return 'HabitInterval(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, startDate: $startDate, id: $id, goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, completionGoal: $completionGoal, habitUnitId: $habitUnitId, goalUnitId: $goalUnitId, isDeleted: $isDeleted, habitId: $habitId, isGlobal: $isGlobal, isTemplate: $isTemplate, endDate: $endDate)';
}


}

/// @nodoc
abstract mixin class $HabitIntervalCopyWith<$Res>  {
  factory $HabitIntervalCopyWith(HabitInterval value, $Res Function(HabitInterval) _then) = _$HabitIntervalCopyWithImpl;
@useResult
$Res call({
 String id, GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, double completionGoal, String habitUnitId, String goalUnitId, bool isDeleted, String? habitId, bool isGlobal, bool isTemplate, DateTime? startDate, DateTime? endDate, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$HabitIntervalCopyWithImpl<$Res>
    implements $HabitIntervalCopyWith<$Res> {
  _$HabitIntervalCopyWithImpl(this._self, this._then);

  final HabitInterval _self;
  final $Res Function(HabitInterval) _then;

/// Create a copy of HabitInterval
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? completionGoal = null,Object? habitUnitId = null,Object? goalUnitId = null,Object? isDeleted = null,Object? habitId = freezed,Object? isGlobal = null,Object? isTemplate = null,Object? startDate = freezed,Object? endDate = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,showHabitIntervalType: null == showHabitIntervalType ? _self.showHabitIntervalType : showHabitIntervalType // ignore: cast_nullable_to_non_nullable
as ShowHabitIntervalType,showHabitOnDays: null == showHabitOnDays ? _self.showHabitOnDays : showHabitOnDays // ignore: cast_nullable_to_non_nullable
as String,completionGoal: null == completionGoal ? _self.completionGoal : completionGoal // ignore: cast_nullable_to_non_nullable
as double,habitUnitId: null == habitUnitId ? _self.habitUnitId : habitUnitId // ignore: cast_nullable_to_non_nullable
as String,goalUnitId: null == goalUnitId ? _self.goalUnitId : goalUnitId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,startDate: freezed == startDate ? _self.startDate! : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitInterval].
extension HabitIntervalPatterns on HabitInterval {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitInterval value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitInterval() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitInterval value)  $default,){
final _that = this;
switch (_that) {
case _HabitInterval():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitInterval value)?  $default,){
final _that = this;
switch (_that) {
case _HabitInterval() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal,  String habitUnitId,  String goalUnitId,  bool isDeleted,  String? habitId,  bool isGlobal,  bool isTemplate,  DateTime? startDate,  DateTime? endDate,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitInterval() when $default != null:
return $default(_that.id,_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal,_that.habitUnitId,_that.goalUnitId,_that.isDeleted,_that.habitId,_that.isGlobal,_that.isTemplate,_that.startDate,_that.endDate,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal,  String habitUnitId,  String goalUnitId,  bool isDeleted,  String? habitId,  bool isGlobal,  bool isTemplate,  DateTime? startDate,  DateTime? endDate,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _HabitInterval():
return $default(_that.id,_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal,_that.habitUnitId,_that.goalUnitId,_that.isDeleted,_that.habitId,_that.isGlobal,_that.isTemplate,_that.startDate,_that.endDate,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal,  String habitUnitId,  String goalUnitId,  bool isDeleted,  String? habitId,  bool isGlobal,  bool isTemplate,  DateTime? startDate,  DateTime? endDate,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _HabitInterval() when $default != null:
return $default(_that.id,_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal,_that.habitUnitId,_that.goalUnitId,_that.isDeleted,_that.habitId,_that.isGlobal,_that.isTemplate,_that.startDate,_that.endDate,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _HabitInterval extends HabitInterval {
   _HabitInterval({required this.id, required this.goalIntervalType, required this.showHabitIntervalType, required this.showHabitOnDays, required this.completionGoal, required this.habitUnitId, required this.goalUnitId, required this.isDeleted, this.habitId, this.isGlobal = false, this.isTemplate = false, final  DateTime? startDate, this.endDate, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc, startDate: startDate);
  

@override final  String id;
@override final  GoalIntervalType goalIntervalType;
@override final  ShowHabitIntervalType showHabitIntervalType;
@override final  String showHabitOnDays;
@override final  double completionGoal;
@override final  String habitUnitId;
@override final  String goalUnitId;
@override final  bool isDeleted;
@override final  String? habitId;
// Reserved for default habit intervals common for all users (eg daily, weekly, monthly...)
@override@JsonKey() final  bool isGlobal;
// Template intervals belong to custom premade habits (habitId=null, userId=null).
// They are fetched on-demand via Step 4 sync, never via the regular sync query.
@override@JsonKey() final  bool isTemplate;
@override final  DateTime? endDate;

/// Create a copy of HabitInterval
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitIntervalCopyWith<_HabitInterval> get copyWith => __$HabitIntervalCopyWithImpl<_HabitInterval>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitInterval&&(identical(other.id, id) || other.id == id)&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal)&&(identical(other.habitUnitId, habitUnitId) || other.habitUnitId == habitUnitId)&&(identical(other.goalUnitId, goalUnitId) || other.goalUnitId == goalUnitId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,goalIntervalType,showHabitIntervalType,showHabitOnDays,completionGoal,habitUnitId,goalUnitId,isDeleted,habitId,isGlobal,isTemplate,startDate,endDate,createdAt,updatedAtUtc);

@override
String toString() {
  return 'HabitInterval(id: $id, goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, completionGoal: $completionGoal, habitUnitId: $habitUnitId, goalUnitId: $goalUnitId, isDeleted: $isDeleted, habitId: $habitId, isGlobal: $isGlobal, isTemplate: $isTemplate, startDate: $startDate, endDate: $endDate, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$HabitIntervalCopyWith<$Res> implements $HabitIntervalCopyWith<$Res> {
  factory _$HabitIntervalCopyWith(_HabitInterval value, $Res Function(_HabitInterval) _then) = __$HabitIntervalCopyWithImpl;
@override @useResult
$Res call({
 String id, GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, double completionGoal, String habitUnitId, String goalUnitId, bool isDeleted, String? habitId, bool isGlobal, bool isTemplate, DateTime? startDate, DateTime? endDate, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$HabitIntervalCopyWithImpl<$Res>
    implements _$HabitIntervalCopyWith<$Res> {
  __$HabitIntervalCopyWithImpl(this._self, this._then);

  final _HabitInterval _self;
  final $Res Function(_HabitInterval) _then;

/// Create a copy of HabitInterval
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? completionGoal = null,Object? habitUnitId = null,Object? goalUnitId = null,Object? isDeleted = null,Object? habitId = freezed,Object? isGlobal = null,Object? isTemplate = null,Object? startDate = freezed,Object? endDate = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_HabitInterval(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,showHabitIntervalType: null == showHabitIntervalType ? _self.showHabitIntervalType : showHabitIntervalType // ignore: cast_nullable_to_non_nullable
as ShowHabitIntervalType,showHabitOnDays: null == showHabitOnDays ? _self.showHabitOnDays : showHabitOnDays // ignore: cast_nullable_to_non_nullable
as String,completionGoal: null == completionGoal ? _self.completionGoal : completionGoal // ignore: cast_nullable_to_non_nullable
as double,habitUnitId: null == habitUnitId ? _self.habitUnitId : habitUnitId // ignore: cast_nullable_to_non_nullable
as String,goalUnitId: null == goalUnitId ? _self.goalUnitId : goalUnitId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,habitId: freezed == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String?,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
