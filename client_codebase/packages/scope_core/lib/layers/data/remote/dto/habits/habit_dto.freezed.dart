// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitDto {

 String get id; String get name; String get description; bool get isBadHabit; String get unitId; HabitCategoryType get categoryType; String get iconCode; DateTime get startDate; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; bool get isPublished; String? get premadeHabitId; DateTime? get endDate; int? get statStrength; int? get statIntelligence; int? get statSocial; int? get statVitality; int? get statClarity; int? get statCharisma; int? get statWillpower; int? get reminderMinuteOfDay;
/// Create a copy of HabitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitDtoCopyWith<HabitDto> get copyWith => _$HabitDtoCopyWithImpl<HabitDto>(this as HabitDto, _$identity);

  /// Serializes this HabitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower)&&(identical(other.reminderMinuteOfDay, reminderMinuteOfDay) || other.reminderMinuteOfDay == reminderMinuteOfDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,isBadHabit,unitId,categoryType,iconCode,startDate,createdAt,updatedAt,isDeleted,isPublished,premadeHabitId,endDate,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower,reminderMinuteOfDay]);

@override
String toString() {
  return 'HabitDto(id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, unitId: $unitId, categoryType: $categoryType, iconCode: $iconCode, startDate: $startDate, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isPublished: $isPublished, premadeHabitId: $premadeHabitId, endDate: $endDate, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower, reminderMinuteOfDay: $reminderMinuteOfDay)';
}


}

/// @nodoc
abstract mixin class $HabitDtoCopyWith<$Res>  {
  factory $HabitDtoCopyWith(HabitDto value, $Res Function(HabitDto) _then) = _$HabitDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, bool isBadHabit, String unitId, HabitCategoryType categoryType, String iconCode, DateTime startDate, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isPublished, String? premadeHabitId, DateTime? endDate, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower, int? reminderMinuteOfDay
});




}
/// @nodoc
class _$HabitDtoCopyWithImpl<$Res>
    implements $HabitDtoCopyWith<$Res> {
  _$HabitDtoCopyWithImpl(this._self, this._then);

  final HabitDto _self;
  final $Res Function(HabitDto) _then;

/// Create a copy of HabitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? unitId = null,Object? categoryType = null,Object? iconCode = null,Object? startDate = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isPublished = null,Object? premadeHabitId = freezed,Object? endDate = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,Object? reminderMinuteOfDay = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,premadeHabitId: freezed == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,reminderMinuteOfDay: freezed == reminderMinuteOfDay ? _self.reminderMinuteOfDay : reminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitDto].
extension HabitDtoPatterns on HabitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitDto value)  $default,){
final _that = this;
switch (_that) {
case _HabitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitDto value)?  $default,){
final _that = this;
switch (_that) {
case _HabitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  String unitId,  HabitCategoryType categoryType,  String iconCode,  DateTime startDate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isPublished,  String? premadeHabitId,  DateTime? endDate,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  int? reminderMinuteOfDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.unitId,_that.categoryType,_that.iconCode,_that.startDate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isPublished,_that.premadeHabitId,_that.endDate,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.reminderMinuteOfDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  String unitId,  HabitCategoryType categoryType,  String iconCode,  DateTime startDate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isPublished,  String? premadeHabitId,  DateTime? endDate,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  int? reminderMinuteOfDay)  $default,) {final _that = this;
switch (_that) {
case _HabitDto():
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.unitId,_that.categoryType,_that.iconCode,_that.startDate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isPublished,_that.premadeHabitId,_that.endDate,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.reminderMinuteOfDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  bool isBadHabit,  String unitId,  HabitCategoryType categoryType,  String iconCode,  DateTime startDate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isPublished,  String? premadeHabitId,  DateTime? endDate,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  int? reminderMinuteOfDay)?  $default,) {final _that = this;
switch (_that) {
case _HabitDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.unitId,_that.categoryType,_that.iconCode,_that.startDate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isPublished,_that.premadeHabitId,_that.endDate,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.reminderMinuteOfDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitDto implements HabitDto {
  const _HabitDto({required this.id, required this.name, required this.description, required this.isBadHabit, required this.unitId, required this.categoryType, required this.iconCode, required this.startDate, required this.createdAt, required this.updatedAt, required this.isDeleted, required this.isPublished, this.premadeHabitId, this.endDate, this.statStrength, this.statIntelligence, this.statSocial, this.statVitality, this.statClarity, this.statCharisma, this.statWillpower, this.reminderMinuteOfDay});
  factory _HabitDto.fromJson(Map<String, dynamic> json) => _$HabitDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  bool isBadHabit;
@override final  String unitId;
@override final  HabitCategoryType categoryType;
@override final  String iconCode;
@override final  DateTime startDate;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  bool isPublished;
@override final  String? premadeHabitId;
@override final  DateTime? endDate;
@override final  int? statStrength;
@override final  int? statIntelligence;
@override final  int? statSocial;
@override final  int? statVitality;
@override final  int? statClarity;
@override final  int? statCharisma;
@override final  int? statWillpower;
@override final  int? reminderMinuteOfDay;

/// Create a copy of HabitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitDtoCopyWith<_HabitDto> get copyWith => __$HabitDtoCopyWithImpl<_HabitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower)&&(identical(other.reminderMinuteOfDay, reminderMinuteOfDay) || other.reminderMinuteOfDay == reminderMinuteOfDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,isBadHabit,unitId,categoryType,iconCode,startDate,createdAt,updatedAt,isDeleted,isPublished,premadeHabitId,endDate,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower,reminderMinuteOfDay]);

@override
String toString() {
  return 'HabitDto(id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, unitId: $unitId, categoryType: $categoryType, iconCode: $iconCode, startDate: $startDate, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isPublished: $isPublished, premadeHabitId: $premadeHabitId, endDate: $endDate, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower, reminderMinuteOfDay: $reminderMinuteOfDay)';
}


}

/// @nodoc
abstract mixin class _$HabitDtoCopyWith<$Res> implements $HabitDtoCopyWith<$Res> {
  factory _$HabitDtoCopyWith(_HabitDto value, $Res Function(_HabitDto) _then) = __$HabitDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, bool isBadHabit, String unitId, HabitCategoryType categoryType, String iconCode, DateTime startDate, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isPublished, String? premadeHabitId, DateTime? endDate, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower, int? reminderMinuteOfDay
});




}
/// @nodoc
class __$HabitDtoCopyWithImpl<$Res>
    implements _$HabitDtoCopyWith<$Res> {
  __$HabitDtoCopyWithImpl(this._self, this._then);

  final _HabitDto _self;
  final $Res Function(_HabitDto) _then;

/// Create a copy of HabitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? unitId = null,Object? categoryType = null,Object? iconCode = null,Object? startDate = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isPublished = null,Object? premadeHabitId = freezed,Object? endDate = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,Object? reminderMinuteOfDay = freezed,}) {
  return _then(_HabitDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,premadeHabitId: freezed == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,reminderMinuteOfDay: freezed == reminderMinuteOfDay ? _self.reminderMinuteOfDay : reminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
