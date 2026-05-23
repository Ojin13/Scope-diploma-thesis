// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeHabit {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; bool get isBadHabit; UnitType get acceptedUnitType; HabitUnit get habitUnit; HabitCategoryType get categoryType; List<HabitInterval> get habitIntervals; HabitIconKey get habitIcon; bool get isDeleted; bool get isArchived; bool get isGoalExclusive; String? get bannerImageLocalPath; String? get customBannerImageFilename; int get numberOfUsers; AppUser? get author; int? get statStrength; int? get statIntelligence; int? get statSocial; int? get statVitality; int? get statClarity; int? get statCharisma; int? get statWillpower;
/// Create a copy of PremadeHabit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeHabitCopyWith<PremadeHabit> get copyWith => _$PremadeHabitCopyWithImpl<PremadeHabit>(this as PremadeHabit, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeHabit&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.acceptedUnitType, acceptedUnitType) || other.acceptedUnitType == acceptedUnitType)&&(identical(other.habitUnit, habitUnit) || other.habitUnit == habitUnit)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&const DeepCollectionEquality().equals(other.habitIntervals, habitIntervals)&&(identical(other.habitIcon, habitIcon) || other.habitIcon == habitIcon)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isGoalExclusive, isGoalExclusive) || other.isGoalExclusive == isGoalExclusive)&&(identical(other.bannerImageLocalPath, bannerImageLocalPath) || other.bannerImageLocalPath == bannerImageLocalPath)&&(identical(other.customBannerImageFilename, customBannerImageFilename) || other.customBannerImageFilename == customBannerImageFilename)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.author, author) || other.author == author)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}


@override
int get hashCode => Object.hashAll([runtimeType,createdAt,updatedAtUtc,id,name,description,isBadHabit,acceptedUnitType,habitUnit,categoryType,const DeepCollectionEquality().hash(habitIntervals),habitIcon,isDeleted,isArchived,isGoalExclusive,bannerImageLocalPath,customBannerImageFilename,numberOfUsers,author,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower]);

@override
String toString() {
  return 'PremadeHabit(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, acceptedUnitType: $acceptedUnitType, habitUnit: $habitUnit, categoryType: $categoryType, habitIntervals: $habitIntervals, habitIcon: $habitIcon, isDeleted: $isDeleted, isArchived: $isArchived, isGoalExclusive: $isGoalExclusive, bannerImageLocalPath: $bannerImageLocalPath, customBannerImageFilename: $customBannerImageFilename, numberOfUsers: $numberOfUsers, author: $author, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class $PremadeHabitCopyWith<$Res>  {
  factory $PremadeHabitCopyWith(PremadeHabit value, $Res Function(PremadeHabit) _then) = _$PremadeHabitCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, bool isBadHabit, UnitType acceptedUnitType, HabitUnit habitUnit, HabitCategoryType categoryType, List<HabitInterval> habitIntervals, HabitIconKey habitIcon, bool isDeleted, bool isArchived, bool isGoalExclusive, String? bannerImageLocalPath, String? customBannerImageFilename, int numberOfUsers, AppUser? author, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower, DateTime? createdAt, DateTime? updatedAtUtc
});


$HabitUnitCopyWith<$Res> get habitUnit;$AppUserCopyWith<$Res>? get author;

}
/// @nodoc
class _$PremadeHabitCopyWithImpl<$Res>
    implements $PremadeHabitCopyWith<$Res> {
  _$PremadeHabitCopyWithImpl(this._self, this._then);

  final PremadeHabit _self;
  final $Res Function(PremadeHabit) _then;

/// Create a copy of PremadeHabit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? acceptedUnitType = null,Object? habitUnit = null,Object? categoryType = null,Object? habitIntervals = null,Object? habitIcon = null,Object? isDeleted = null,Object? isArchived = null,Object? isGoalExclusive = null,Object? bannerImageLocalPath = freezed,Object? customBannerImageFilename = freezed,Object? numberOfUsers = null,Object? author = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,acceptedUnitType: null == acceptedUnitType ? _self.acceptedUnitType : acceptedUnitType // ignore: cast_nullable_to_non_nullable
as UnitType,habitUnit: null == habitUnit ? _self.habitUnit : habitUnit // ignore: cast_nullable_to_non_nullable
as HabitUnit,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,habitIntervals: null == habitIntervals ? _self.habitIntervals : habitIntervals // ignore: cast_nullable_to_non_nullable
as List<HabitInterval>,habitIcon: null == habitIcon ? _self.habitIcon : habitIcon // ignore: cast_nullable_to_non_nullable
as HabitIconKey,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isGoalExclusive: null == isGoalExclusive ? _self.isGoalExclusive : isGoalExclusive // ignore: cast_nullable_to_non_nullable
as bool,bannerImageLocalPath: freezed == bannerImageLocalPath ? _self.bannerImageLocalPath : bannerImageLocalPath // ignore: cast_nullable_to_non_nullable
as String?,customBannerImageFilename: freezed == customBannerImageFilename ? _self.customBannerImageFilename : customBannerImageFilename // ignore: cast_nullable_to_non_nullable
as String?,numberOfUsers: null == numberOfUsers ? _self.numberOfUsers : numberOfUsers // ignore: cast_nullable_to_non_nullable
as int,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as AppUser?,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of PremadeHabit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<$Res> get habitUnit {
  
  return $HabitUnitCopyWith<$Res>(_self.habitUnit, (value) {
    return _then(_self.copyWith(habitUnit: value));
  });
}/// Create a copy of PremadeHabit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $AppUserCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// Adds pattern-matching-related methods to [PremadeHabit].
extension PremadeHabitPatterns on PremadeHabit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeHabit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeHabit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeHabit value)  $default,){
final _that = this;
switch (_that) {
case _PremadeHabit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeHabit value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeHabit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  HabitUnit habitUnit,  HabitCategoryType categoryType,  List<HabitInterval> habitIntervals,  HabitIconKey habitIcon,  bool isDeleted,  bool isArchived,  bool isGoalExclusive,  String? bannerImageLocalPath,  String? customBannerImageFilename,  int numberOfUsers,  AppUser? author,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeHabit() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.habitUnit,_that.categoryType,_that.habitIntervals,_that.habitIcon,_that.isDeleted,_that.isArchived,_that.isGoalExclusive,_that.bannerImageLocalPath,_that.customBannerImageFilename,_that.numberOfUsers,_that.author,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  HabitUnit habitUnit,  HabitCategoryType categoryType,  List<HabitInterval> habitIntervals,  HabitIconKey habitIcon,  bool isDeleted,  bool isArchived,  bool isGoalExclusive,  String? bannerImageLocalPath,  String? customBannerImageFilename,  int numberOfUsers,  AppUser? author,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeHabit():
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.habitUnit,_that.categoryType,_that.habitIntervals,_that.habitIcon,_that.isDeleted,_that.isArchived,_that.isGoalExclusive,_that.bannerImageLocalPath,_that.customBannerImageFilename,_that.numberOfUsers,_that.author,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  HabitUnit habitUnit,  HabitCategoryType categoryType,  List<HabitInterval> habitIntervals,  HabitIconKey habitIcon,  bool isDeleted,  bool isArchived,  bool isGoalExclusive,  String? bannerImageLocalPath,  String? customBannerImageFilename,  int numberOfUsers,  AppUser? author,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeHabit() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.habitUnit,_that.categoryType,_that.habitIntervals,_that.habitIcon,_that.isDeleted,_that.isArchived,_that.isGoalExclusive,_that.bannerImageLocalPath,_that.customBannerImageFilename,_that.numberOfUsers,_that.author,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeHabit extends PremadeHabit {
   _PremadeHabit({required this.id, required this.name, required this.description, required this.isBadHabit, required this.acceptedUnitType, required this.habitUnit, required this.categoryType, required final  List<HabitInterval> habitIntervals, required this.habitIcon, required this.isDeleted, this.isArchived = false, this.isGoalExclusive = false, this.bannerImageLocalPath, this.customBannerImageFilename, this.numberOfUsers = 0, this.author, this.statStrength, this.statIntelligence, this.statSocial, this.statVitality, this.statClarity, this.statCharisma, this.statWillpower, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _habitIntervals = habitIntervals,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  bool isBadHabit;
@override final  UnitType acceptedUnitType;
@override final  HabitUnit habitUnit;
@override final  HabitCategoryType categoryType;
 final  List<HabitInterval> _habitIntervals;
@override List<HabitInterval> get habitIntervals {
  if (_habitIntervals is EqualUnmodifiableListView) return _habitIntervals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitIntervals);
}

@override final  HabitIconKey habitIcon;
@override final  bool isDeleted;
@override@JsonKey() final  bool isArchived;
@override@JsonKey() final  bool isGoalExclusive;
@override final  String? bannerImageLocalPath;
@override final  String? customBannerImageFilename;
@override@JsonKey() final  int numberOfUsers;
@override final  AppUser? author;
@override final  int? statStrength;
@override final  int? statIntelligence;
@override final  int? statSocial;
@override final  int? statVitality;
@override final  int? statClarity;
@override final  int? statCharisma;
@override final  int? statWillpower;

/// Create a copy of PremadeHabit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeHabitCopyWith<_PremadeHabit> get copyWith => __$PremadeHabitCopyWithImpl<_PremadeHabit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeHabit&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.acceptedUnitType, acceptedUnitType) || other.acceptedUnitType == acceptedUnitType)&&(identical(other.habitUnit, habitUnit) || other.habitUnit == habitUnit)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&const DeepCollectionEquality().equals(other._habitIntervals, _habitIntervals)&&(identical(other.habitIcon, habitIcon) || other.habitIcon == habitIcon)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isGoalExclusive, isGoalExclusive) || other.isGoalExclusive == isGoalExclusive)&&(identical(other.bannerImageLocalPath, bannerImageLocalPath) || other.bannerImageLocalPath == bannerImageLocalPath)&&(identical(other.customBannerImageFilename, customBannerImageFilename) || other.customBannerImageFilename == customBannerImageFilename)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.author, author) || other.author == author)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,isBadHabit,acceptedUnitType,habitUnit,categoryType,const DeepCollectionEquality().hash(_habitIntervals),habitIcon,isDeleted,isArchived,isGoalExclusive,bannerImageLocalPath,customBannerImageFilename,numberOfUsers,author,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower,createdAt,updatedAtUtc]);

@override
String toString() {
  return 'PremadeHabit(id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, acceptedUnitType: $acceptedUnitType, habitUnit: $habitUnit, categoryType: $categoryType, habitIntervals: $habitIntervals, habitIcon: $habitIcon, isDeleted: $isDeleted, isArchived: $isArchived, isGoalExclusive: $isGoalExclusive, bannerImageLocalPath: $bannerImageLocalPath, customBannerImageFilename: $customBannerImageFilename, numberOfUsers: $numberOfUsers, author: $author, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeHabitCopyWith<$Res> implements $PremadeHabitCopyWith<$Res> {
  factory _$PremadeHabitCopyWith(_PremadeHabit value, $Res Function(_PremadeHabit) _then) = __$PremadeHabitCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, bool isBadHabit, UnitType acceptedUnitType, HabitUnit habitUnit, HabitCategoryType categoryType, List<HabitInterval> habitIntervals, HabitIconKey habitIcon, bool isDeleted, bool isArchived, bool isGoalExclusive, String? bannerImageLocalPath, String? customBannerImageFilename, int numberOfUsers, AppUser? author, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $HabitUnitCopyWith<$Res> get habitUnit;@override $AppUserCopyWith<$Res>? get author;

}
/// @nodoc
class __$PremadeHabitCopyWithImpl<$Res>
    implements _$PremadeHabitCopyWith<$Res> {
  __$PremadeHabitCopyWithImpl(this._self, this._then);

  final _PremadeHabit _self;
  final $Res Function(_PremadeHabit) _then;

/// Create a copy of PremadeHabit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? acceptedUnitType = null,Object? habitUnit = null,Object? categoryType = null,Object? habitIntervals = null,Object? habitIcon = null,Object? isDeleted = null,Object? isArchived = null,Object? isGoalExclusive = null,Object? bannerImageLocalPath = freezed,Object? customBannerImageFilename = freezed,Object? numberOfUsers = null,Object? author = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeHabit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,acceptedUnitType: null == acceptedUnitType ? _self.acceptedUnitType : acceptedUnitType // ignore: cast_nullable_to_non_nullable
as UnitType,habitUnit: null == habitUnit ? _self.habitUnit : habitUnit // ignore: cast_nullable_to_non_nullable
as HabitUnit,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,habitIntervals: null == habitIntervals ? _self._habitIntervals : habitIntervals // ignore: cast_nullable_to_non_nullable
as List<HabitInterval>,habitIcon: null == habitIcon ? _self.habitIcon : habitIcon // ignore: cast_nullable_to_non_nullable
as HabitIconKey,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isGoalExclusive: null == isGoalExclusive ? _self.isGoalExclusive : isGoalExclusive // ignore: cast_nullable_to_non_nullable
as bool,bannerImageLocalPath: freezed == bannerImageLocalPath ? _self.bannerImageLocalPath : bannerImageLocalPath // ignore: cast_nullable_to_non_nullable
as String?,customBannerImageFilename: freezed == customBannerImageFilename ? _self.customBannerImageFilename : customBannerImageFilename // ignore: cast_nullable_to_non_nullable
as String?,numberOfUsers: null == numberOfUsers ? _self.numberOfUsers : numberOfUsers // ignore: cast_nullable_to_non_nullable
as int,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as AppUser?,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of PremadeHabit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<$Res> get habitUnit {
  
  return $HabitUnitCopyWith<$Res>(_self.habitUnit, (value) {
    return _then(_self.copyWith(habitUnit: value));
  });
}/// Create a copy of PremadeHabit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $AppUserCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}

// dart format on
