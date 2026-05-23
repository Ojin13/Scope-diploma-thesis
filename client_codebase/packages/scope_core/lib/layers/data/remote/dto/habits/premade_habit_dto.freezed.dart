// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_habit_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeHabitDto {

 String get id; String get name; String get description; bool get isBadHabit; UnitType get acceptedUnitType; String get unitId; String get intervalId; HabitCategoryType get categoryType; String get iconCode; int get numberOfUsers; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; bool get isArchived; bool get isGoalExclusive; String? get bannerImageLocalPath; String? get customBannerImageFilename; String? get authorId; int? get statStrength; int? get statIntelligence; int? get statSocial; int? get statVitality; int? get statClarity; int? get statCharisma; int? get statWillpower;
/// Create a copy of PremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeHabitDtoCopyWith<PremadeHabitDto> get copyWith => _$PremadeHabitDtoCopyWithImpl<PremadeHabitDto>(this as PremadeHabitDto, _$identity);

  /// Serializes this PremadeHabitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeHabitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.acceptedUnitType, acceptedUnitType) || other.acceptedUnitType == acceptedUnitType)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.intervalId, intervalId) || other.intervalId == intervalId)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isGoalExclusive, isGoalExclusive) || other.isGoalExclusive == isGoalExclusive)&&(identical(other.bannerImageLocalPath, bannerImageLocalPath) || other.bannerImageLocalPath == bannerImageLocalPath)&&(identical(other.customBannerImageFilename, customBannerImageFilename) || other.customBannerImageFilename == customBannerImageFilename)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,isBadHabit,acceptedUnitType,unitId,intervalId,categoryType,iconCode,numberOfUsers,createdAt,updatedAt,isDeleted,isArchived,isGoalExclusive,bannerImageLocalPath,customBannerImageFilename,authorId,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower]);

@override
String toString() {
  return 'PremadeHabitDto(id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, acceptedUnitType: $acceptedUnitType, unitId: $unitId, intervalId: $intervalId, categoryType: $categoryType, iconCode: $iconCode, numberOfUsers: $numberOfUsers, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isArchived: $isArchived, isGoalExclusive: $isGoalExclusive, bannerImageLocalPath: $bannerImageLocalPath, customBannerImageFilename: $customBannerImageFilename, authorId: $authorId, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class $PremadeHabitDtoCopyWith<$Res>  {
  factory $PremadeHabitDtoCopyWith(PremadeHabitDto value, $Res Function(PremadeHabitDto) _then) = _$PremadeHabitDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, bool isBadHabit, UnitType acceptedUnitType, String unitId, String intervalId, HabitCategoryType categoryType, String iconCode, int numberOfUsers, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isArchived, bool isGoalExclusive, String? bannerImageLocalPath, String? customBannerImageFilename, String? authorId, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower
});




}
/// @nodoc
class _$PremadeHabitDtoCopyWithImpl<$Res>
    implements $PremadeHabitDtoCopyWith<$Res> {
  _$PremadeHabitDtoCopyWithImpl(this._self, this._then);

  final PremadeHabitDto _self;
  final $Res Function(PremadeHabitDto) _then;

/// Create a copy of PremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? acceptedUnitType = null,Object? unitId = null,Object? intervalId = null,Object? categoryType = null,Object? iconCode = null,Object? numberOfUsers = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isArchived = null,Object? isGoalExclusive = null,Object? bannerImageLocalPath = freezed,Object? customBannerImageFilename = freezed,Object? authorId = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,acceptedUnitType: null == acceptedUnitType ? _self.acceptedUnitType : acceptedUnitType // ignore: cast_nullable_to_non_nullable
as UnitType,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,intervalId: null == intervalId ? _self.intervalId : intervalId // ignore: cast_nullable_to_non_nullable
as String,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,numberOfUsers: null == numberOfUsers ? _self.numberOfUsers : numberOfUsers // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isGoalExclusive: null == isGoalExclusive ? _self.isGoalExclusive : isGoalExclusive // ignore: cast_nullable_to_non_nullable
as bool,bannerImageLocalPath: freezed == bannerImageLocalPath ? _self.bannerImageLocalPath : bannerImageLocalPath // ignore: cast_nullable_to_non_nullable
as String?,customBannerImageFilename: freezed == customBannerImageFilename ? _self.customBannerImageFilename : customBannerImageFilename // ignore: cast_nullable_to_non_nullable
as String?,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeHabitDto].
extension PremadeHabitDtoPatterns on PremadeHabitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeHabitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeHabitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeHabitDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeHabitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeHabitDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeHabitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  String unitId,  String intervalId,  HabitCategoryType categoryType,  String iconCode,  int numberOfUsers,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isArchived,  bool isGoalExclusive,  String? bannerImageLocalPath,  String? customBannerImageFilename,  String? authorId,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeHabitDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.unitId,_that.intervalId,_that.categoryType,_that.iconCode,_that.numberOfUsers,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isArchived,_that.isGoalExclusive,_that.bannerImageLocalPath,_that.customBannerImageFilename,_that.authorId,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  String unitId,  String intervalId,  HabitCategoryType categoryType,  String iconCode,  int numberOfUsers,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isArchived,  bool isGoalExclusive,  String? bannerImageLocalPath,  String? customBannerImageFilename,  String? authorId,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)  $default,) {final _that = this;
switch (_that) {
case _PremadeHabitDto():
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.unitId,_that.intervalId,_that.categoryType,_that.iconCode,_that.numberOfUsers,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isArchived,_that.isGoalExclusive,_that.bannerImageLocalPath,_that.customBannerImageFilename,_that.authorId,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  String unitId,  String intervalId,  HabitCategoryType categoryType,  String iconCode,  int numberOfUsers,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isArchived,  bool isGoalExclusive,  String? bannerImageLocalPath,  String? customBannerImageFilename,  String? authorId,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)?  $default,) {final _that = this;
switch (_that) {
case _PremadeHabitDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.unitId,_that.intervalId,_that.categoryType,_that.iconCode,_that.numberOfUsers,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isArchived,_that.isGoalExclusive,_that.bannerImageLocalPath,_that.customBannerImageFilename,_that.authorId,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeHabitDto implements PremadeHabitDto {
  const _PremadeHabitDto({required this.id, required this.name, required this.description, required this.isBadHabit, required this.acceptedUnitType, required this.unitId, required this.intervalId, required this.categoryType, required this.iconCode, required this.numberOfUsers, required this.createdAt, required this.updatedAt, required this.isDeleted, this.isArchived = false, this.isGoalExclusive = false, this.bannerImageLocalPath, this.customBannerImageFilename, this.authorId, this.statStrength, this.statIntelligence, this.statSocial, this.statVitality, this.statClarity, this.statCharisma, this.statWillpower});
  factory _PremadeHabitDto.fromJson(Map<String, dynamic> json) => _$PremadeHabitDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  bool isBadHabit;
@override final  UnitType acceptedUnitType;
@override final  String unitId;
@override final  String intervalId;
@override final  HabitCategoryType categoryType;
@override final  String iconCode;
@override final  int numberOfUsers;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override@JsonKey() final  bool isArchived;
@override@JsonKey() final  bool isGoalExclusive;
@override final  String? bannerImageLocalPath;
@override final  String? customBannerImageFilename;
@override final  String? authorId;
@override final  int? statStrength;
@override final  int? statIntelligence;
@override final  int? statSocial;
@override final  int? statVitality;
@override final  int? statClarity;
@override final  int? statCharisma;
@override final  int? statWillpower;

/// Create a copy of PremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeHabitDtoCopyWith<_PremadeHabitDto> get copyWith => __$PremadeHabitDtoCopyWithImpl<_PremadeHabitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeHabitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeHabitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.acceptedUnitType, acceptedUnitType) || other.acceptedUnitType == acceptedUnitType)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.intervalId, intervalId) || other.intervalId == intervalId)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isGoalExclusive, isGoalExclusive) || other.isGoalExclusive == isGoalExclusive)&&(identical(other.bannerImageLocalPath, bannerImageLocalPath) || other.bannerImageLocalPath == bannerImageLocalPath)&&(identical(other.customBannerImageFilename, customBannerImageFilename) || other.customBannerImageFilename == customBannerImageFilename)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,isBadHabit,acceptedUnitType,unitId,intervalId,categoryType,iconCode,numberOfUsers,createdAt,updatedAt,isDeleted,isArchived,isGoalExclusive,bannerImageLocalPath,customBannerImageFilename,authorId,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower]);

@override
String toString() {
  return 'PremadeHabitDto(id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, acceptedUnitType: $acceptedUnitType, unitId: $unitId, intervalId: $intervalId, categoryType: $categoryType, iconCode: $iconCode, numberOfUsers: $numberOfUsers, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isArchived: $isArchived, isGoalExclusive: $isGoalExclusive, bannerImageLocalPath: $bannerImageLocalPath, customBannerImageFilename: $customBannerImageFilename, authorId: $authorId, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class _$PremadeHabitDtoCopyWith<$Res> implements $PremadeHabitDtoCopyWith<$Res> {
  factory _$PremadeHabitDtoCopyWith(_PremadeHabitDto value, $Res Function(_PremadeHabitDto) _then) = __$PremadeHabitDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, bool isBadHabit, UnitType acceptedUnitType, String unitId, String intervalId, HabitCategoryType categoryType, String iconCode, int numberOfUsers, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isArchived, bool isGoalExclusive, String? bannerImageLocalPath, String? customBannerImageFilename, String? authorId, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower
});




}
/// @nodoc
class __$PremadeHabitDtoCopyWithImpl<$Res>
    implements _$PremadeHabitDtoCopyWith<$Res> {
  __$PremadeHabitDtoCopyWithImpl(this._self, this._then);

  final _PremadeHabitDto _self;
  final $Res Function(_PremadeHabitDto) _then;

/// Create a copy of PremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? acceptedUnitType = null,Object? unitId = null,Object? intervalId = null,Object? categoryType = null,Object? iconCode = null,Object? numberOfUsers = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isArchived = null,Object? isGoalExclusive = null,Object? bannerImageLocalPath = freezed,Object? customBannerImageFilename = freezed,Object? authorId = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,}) {
  return _then(_PremadeHabitDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,acceptedUnitType: null == acceptedUnitType ? _self.acceptedUnitType : acceptedUnitType // ignore: cast_nullable_to_non_nullable
as UnitType,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,intervalId: null == intervalId ? _self.intervalId : intervalId // ignore: cast_nullable_to_non_nullable
as String,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,numberOfUsers: null == numberOfUsers ? _self.numberOfUsers : numberOfUsers // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isGoalExclusive: null == isGoalExclusive ? _self.isGoalExclusive : isGoalExclusive // ignore: cast_nullable_to_non_nullable
as bool,bannerImageLocalPath: freezed == bannerImageLocalPath ? _self.bannerImageLocalPath : bannerImageLocalPath // ignore: cast_nullable_to_non_nullable
as String?,customBannerImageFilename: freezed == customBannerImageFilename ? _self.customBannerImageFilename : customBannerImageFilename // ignore: cast_nullable_to_non_nullable
as String?,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
