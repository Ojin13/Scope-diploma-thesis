// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Habit {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; bool get isBadHabit; String? get premadeHabitId; bool get isPublished; HabitUnit get habitUnit; HabitCategoryType get categoryType; List<HabitInterval> get habitIntervals; List<HabitCompletionLog> get completionLogs; HabitIconKey get habitIcon; DateTime get startDate; bool get isDeleted; DateTime? get endDate; int? get statStrength; int? get statIntelligence; int? get statSocial; int? get statVitality; int? get statClarity; int? get statCharisma; int? get statWillpower; int? get reminderMinuteOfDay; int get hpPercentage;// This is domain-model only, not stored in the database
 Soldier? get soldier;
/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCopyWith<Habit> get copyWith => _$HabitCopyWithImpl<Habit>(this as Habit, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Habit&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.habitUnit, habitUnit) || other.habitUnit == habitUnit)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&const DeepCollectionEquality().equals(other.habitIntervals, habitIntervals)&&const DeepCollectionEquality().equals(other.completionLogs, completionLogs)&&(identical(other.habitIcon, habitIcon) || other.habitIcon == habitIcon)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower)&&(identical(other.reminderMinuteOfDay, reminderMinuteOfDay) || other.reminderMinuteOfDay == reminderMinuteOfDay)&&(identical(other.hpPercentage, hpPercentage) || other.hpPercentage == hpPercentage)&&(identical(other.soldier, soldier) || other.soldier == soldier));
}


@override
int get hashCode => Object.hashAll([runtimeType,createdAt,updatedAtUtc,id,name,description,isBadHabit,premadeHabitId,isPublished,habitUnit,categoryType,const DeepCollectionEquality().hash(habitIntervals),const DeepCollectionEquality().hash(completionLogs),habitIcon,startDate,isDeleted,endDate,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower,reminderMinuteOfDay,hpPercentage,soldier]);

@override
String toString() {
  return 'Habit(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, premadeHabitId: $premadeHabitId, isPublished: $isPublished, habitUnit: $habitUnit, categoryType: $categoryType, habitIntervals: $habitIntervals, completionLogs: $completionLogs, habitIcon: $habitIcon, startDate: $startDate, isDeleted: $isDeleted, endDate: $endDate, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower, reminderMinuteOfDay: $reminderMinuteOfDay, hpPercentage: $hpPercentage, soldier: $soldier)';
}


}

/// @nodoc
abstract mixin class $HabitCopyWith<$Res>  {
  factory $HabitCopyWith(Habit value, $Res Function(Habit) _then) = _$HabitCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, bool isBadHabit, String? premadeHabitId, bool isPublished, HabitUnit habitUnit, HabitCategoryType categoryType, List<HabitInterval> habitIntervals, List<HabitCompletionLog> completionLogs, HabitIconKey habitIcon, DateTime startDate, bool isDeleted, DateTime? endDate, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower, int? reminderMinuteOfDay, int hpPercentage, Soldier? soldier, DateTime? createdAt, DateTime? updatedAtUtc
});


$HabitUnitCopyWith<$Res> get habitUnit;$SoldierCopyWith<$Res>? get soldier;

}
/// @nodoc
class _$HabitCopyWithImpl<$Res>
    implements $HabitCopyWith<$Res> {
  _$HabitCopyWithImpl(this._self, this._then);

  final Habit _self;
  final $Res Function(Habit) _then;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? premadeHabitId = freezed,Object? isPublished = null,Object? habitUnit = null,Object? categoryType = null,Object? habitIntervals = null,Object? completionLogs = null,Object? habitIcon = null,Object? startDate = null,Object? isDeleted = null,Object? endDate = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,Object? reminderMinuteOfDay = freezed,Object? hpPercentage = null,Object? soldier = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,premadeHabitId: freezed == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String?,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,habitUnit: null == habitUnit ? _self.habitUnit : habitUnit // ignore: cast_nullable_to_non_nullable
as HabitUnit,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,habitIntervals: null == habitIntervals ? _self.habitIntervals : habitIntervals // ignore: cast_nullable_to_non_nullable
as List<HabitInterval>,completionLogs: null == completionLogs ? _self.completionLogs : completionLogs // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionLog>,habitIcon: null == habitIcon ? _self.habitIcon : habitIcon // ignore: cast_nullable_to_non_nullable
as HabitIconKey,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,reminderMinuteOfDay: freezed == reminderMinuteOfDay ? _self.reminderMinuteOfDay : reminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,hpPercentage: null == hpPercentage ? _self.hpPercentage : hpPercentage // ignore: cast_nullable_to_non_nullable
as int,soldier: freezed == soldier ? _self.soldier : soldier // ignore: cast_nullable_to_non_nullable
as Soldier?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<$Res> get habitUnit {
  
  return $HabitUnitCopyWith<$Res>(_self.habitUnit, (value) {
    return _then(_self.copyWith(habitUnit: value));
  });
}/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SoldierCopyWith<$Res>? get soldier {
    if (_self.soldier == null) {
    return null;
  }

  return $SoldierCopyWith<$Res>(_self.soldier!, (value) {
    return _then(_self.copyWith(soldier: value));
  });
}
}


/// Adds pattern-matching-related methods to [Habit].
extension HabitPatterns on Habit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Habit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Habit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Habit value)  $default,){
final _that = this;
switch (_that) {
case _Habit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Habit value)?  $default,){
final _that = this;
switch (_that) {
case _Habit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  String? premadeHabitId,  bool isPublished,  HabitUnit habitUnit,  HabitCategoryType categoryType,  List<HabitInterval> habitIntervals,  List<HabitCompletionLog> completionLogs,  HabitIconKey habitIcon,  DateTime startDate,  bool isDeleted,  DateTime? endDate,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  int? reminderMinuteOfDay,  int hpPercentage,  Soldier? soldier,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Habit() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.premadeHabitId,_that.isPublished,_that.habitUnit,_that.categoryType,_that.habitIntervals,_that.completionLogs,_that.habitIcon,_that.startDate,_that.isDeleted,_that.endDate,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.reminderMinuteOfDay,_that.hpPercentage,_that.soldier,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  String? premadeHabitId,  bool isPublished,  HabitUnit habitUnit,  HabitCategoryType categoryType,  List<HabitInterval> habitIntervals,  List<HabitCompletionLog> completionLogs,  HabitIconKey habitIcon,  DateTime startDate,  bool isDeleted,  DateTime? endDate,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  int? reminderMinuteOfDay,  int hpPercentage,  Soldier? soldier,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _Habit():
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.premadeHabitId,_that.isPublished,_that.habitUnit,_that.categoryType,_that.habitIntervals,_that.completionLogs,_that.habitIcon,_that.startDate,_that.isDeleted,_that.endDate,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.reminderMinuteOfDay,_that.hpPercentage,_that.soldier,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  bool isBadHabit,  String? premadeHabitId,  bool isPublished,  HabitUnit habitUnit,  HabitCategoryType categoryType,  List<HabitInterval> habitIntervals,  List<HabitCompletionLog> completionLogs,  HabitIconKey habitIcon,  DateTime startDate,  bool isDeleted,  DateTime? endDate,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  int? reminderMinuteOfDay,  int hpPercentage,  Soldier? soldier,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _Habit() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.premadeHabitId,_that.isPublished,_that.habitUnit,_that.categoryType,_that.habitIntervals,_that.completionLogs,_that.habitIcon,_that.startDate,_that.isDeleted,_that.endDate,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.reminderMinuteOfDay,_that.hpPercentage,_that.soldier,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _Habit extends Habit {
   _Habit({required this.id, required this.name, required this.description, required this.isBadHabit, required this.premadeHabitId, required this.isPublished, required this.habitUnit, required this.categoryType, required final  List<HabitInterval> habitIntervals, required final  List<HabitCompletionLog> completionLogs, required this.habitIcon, required this.startDate, required this.isDeleted, this.endDate, this.statStrength, this.statIntelligence, this.statSocial, this.statVitality, this.statClarity, this.statCharisma, this.statWillpower, this.reminderMinuteOfDay, this.hpPercentage = 0, this.soldier, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _habitIntervals = habitIntervals,_completionLogs = completionLogs,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  bool isBadHabit;
@override final  String? premadeHabitId;
@override final  bool isPublished;
@override final  HabitUnit habitUnit;
@override final  HabitCategoryType categoryType;
 final  List<HabitInterval> _habitIntervals;
@override List<HabitInterval> get habitIntervals {
  if (_habitIntervals is EqualUnmodifiableListView) return _habitIntervals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitIntervals);
}

 final  List<HabitCompletionLog> _completionLogs;
@override List<HabitCompletionLog> get completionLogs {
  if (_completionLogs is EqualUnmodifiableListView) return _completionLogs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completionLogs);
}

@override final  HabitIconKey habitIcon;
@override final  DateTime startDate;
@override final  bool isDeleted;
@override final  DateTime? endDate;
@override final  int? statStrength;
@override final  int? statIntelligence;
@override final  int? statSocial;
@override final  int? statVitality;
@override final  int? statClarity;
@override final  int? statCharisma;
@override final  int? statWillpower;
@override final  int? reminderMinuteOfDay;
@override@JsonKey() final  int hpPercentage;
// This is domain-model only, not stored in the database
@override final  Soldier? soldier;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCopyWith<_Habit> get copyWith => __$HabitCopyWithImpl<_Habit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Habit&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.habitUnit, habitUnit) || other.habitUnit == habitUnit)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&const DeepCollectionEquality().equals(other._habitIntervals, _habitIntervals)&&const DeepCollectionEquality().equals(other._completionLogs, _completionLogs)&&(identical(other.habitIcon, habitIcon) || other.habitIcon == habitIcon)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower)&&(identical(other.reminderMinuteOfDay, reminderMinuteOfDay) || other.reminderMinuteOfDay == reminderMinuteOfDay)&&(identical(other.hpPercentage, hpPercentage) || other.hpPercentage == hpPercentage)&&(identical(other.soldier, soldier) || other.soldier == soldier)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,isBadHabit,premadeHabitId,isPublished,habitUnit,categoryType,const DeepCollectionEquality().hash(_habitIntervals),const DeepCollectionEquality().hash(_completionLogs),habitIcon,startDate,isDeleted,endDate,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower,reminderMinuteOfDay,hpPercentage,soldier,createdAt,updatedAtUtc]);

@override
String toString() {
  return 'Habit(id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, premadeHabitId: $premadeHabitId, isPublished: $isPublished, habitUnit: $habitUnit, categoryType: $categoryType, habitIntervals: $habitIntervals, completionLogs: $completionLogs, habitIcon: $habitIcon, startDate: $startDate, isDeleted: $isDeleted, endDate: $endDate, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower, reminderMinuteOfDay: $reminderMinuteOfDay, hpPercentage: $hpPercentage, soldier: $soldier, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$HabitCopyWith<$Res> implements $HabitCopyWith<$Res> {
  factory _$HabitCopyWith(_Habit value, $Res Function(_Habit) _then) = __$HabitCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, bool isBadHabit, String? premadeHabitId, bool isPublished, HabitUnit habitUnit, HabitCategoryType categoryType, List<HabitInterval> habitIntervals, List<HabitCompletionLog> completionLogs, HabitIconKey habitIcon, DateTime startDate, bool isDeleted, DateTime? endDate, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower, int? reminderMinuteOfDay, int hpPercentage, Soldier? soldier, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $HabitUnitCopyWith<$Res> get habitUnit;@override $SoldierCopyWith<$Res>? get soldier;

}
/// @nodoc
class __$HabitCopyWithImpl<$Res>
    implements _$HabitCopyWith<$Res> {
  __$HabitCopyWithImpl(this._self, this._then);

  final _Habit _self;
  final $Res Function(_Habit) _then;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? premadeHabitId = freezed,Object? isPublished = null,Object? habitUnit = null,Object? categoryType = null,Object? habitIntervals = null,Object? completionLogs = null,Object? habitIcon = null,Object? startDate = null,Object? isDeleted = null,Object? endDate = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,Object? reminderMinuteOfDay = freezed,Object? hpPercentage = null,Object? soldier = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_Habit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,premadeHabitId: freezed == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String?,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,habitUnit: null == habitUnit ? _self.habitUnit : habitUnit // ignore: cast_nullable_to_non_nullable
as HabitUnit,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,habitIntervals: null == habitIntervals ? _self._habitIntervals : habitIntervals // ignore: cast_nullable_to_non_nullable
as List<HabitInterval>,completionLogs: null == completionLogs ? _self._completionLogs : completionLogs // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionLog>,habitIcon: null == habitIcon ? _self.habitIcon : habitIcon // ignore: cast_nullable_to_non_nullable
as HabitIconKey,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,reminderMinuteOfDay: freezed == reminderMinuteOfDay ? _self.reminderMinuteOfDay : reminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,hpPercentage: null == hpPercentage ? _self.hpPercentage : hpPercentage // ignore: cast_nullable_to_non_nullable
as int,soldier: freezed == soldier ? _self.soldier : soldier // ignore: cast_nullable_to_non_nullable
as Soldier?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<$Res> get habitUnit {
  
  return $HabitUnitCopyWith<$Res>(_self.habitUnit, (value) {
    return _then(_self.copyWith(habitUnit: value));
  });
}/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SoldierCopyWith<$Res>? get soldier {
    if (_self.soldier == null) {
    return null;
  }

  return $SoldierCopyWith<$Res>(_self.soldier!, (value) {
    return _then(_self.copyWith(soldier: value));
  });
}
}

// dart format on
