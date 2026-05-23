// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_all_custom_premade_habits_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetAllCustomPremadeHabitsResponseDto {

 List<CustomPremadeHabitDto> get habits;
/// Create a copy of GetAllCustomPremadeHabitsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetAllCustomPremadeHabitsResponseDtoCopyWith<GetAllCustomPremadeHabitsResponseDto> get copyWith => _$GetAllCustomPremadeHabitsResponseDtoCopyWithImpl<GetAllCustomPremadeHabitsResponseDto>(this as GetAllCustomPremadeHabitsResponseDto, _$identity);

  /// Serializes this GetAllCustomPremadeHabitsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetAllCustomPremadeHabitsResponseDto&&const DeepCollectionEquality().equals(other.habits, habits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(habits));

@override
String toString() {
  return 'GetAllCustomPremadeHabitsResponseDto(habits: $habits)';
}


}

/// @nodoc
abstract mixin class $GetAllCustomPremadeHabitsResponseDtoCopyWith<$Res>  {
  factory $GetAllCustomPremadeHabitsResponseDtoCopyWith(GetAllCustomPremadeHabitsResponseDto value, $Res Function(GetAllCustomPremadeHabitsResponseDto) _then) = _$GetAllCustomPremadeHabitsResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<CustomPremadeHabitDto> habits
});




}
/// @nodoc
class _$GetAllCustomPremadeHabitsResponseDtoCopyWithImpl<$Res>
    implements $GetAllCustomPremadeHabitsResponseDtoCopyWith<$Res> {
  _$GetAllCustomPremadeHabitsResponseDtoCopyWithImpl(this._self, this._then);

  final GetAllCustomPremadeHabitsResponseDto _self;
  final $Res Function(GetAllCustomPremadeHabitsResponseDto) _then;

/// Create a copy of GetAllCustomPremadeHabitsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habits = null,}) {
  return _then(_self.copyWith(
habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as List<CustomPremadeHabitDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [GetAllCustomPremadeHabitsResponseDto].
extension GetAllCustomPremadeHabitsResponseDtoPatterns on GetAllCustomPremadeHabitsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetAllCustomPremadeHabitsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetAllCustomPremadeHabitsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetAllCustomPremadeHabitsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _GetAllCustomPremadeHabitsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetAllCustomPremadeHabitsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _GetAllCustomPremadeHabitsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CustomPremadeHabitDto> habits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetAllCustomPremadeHabitsResponseDto() when $default != null:
return $default(_that.habits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CustomPremadeHabitDto> habits)  $default,) {final _that = this;
switch (_that) {
case _GetAllCustomPremadeHabitsResponseDto():
return $default(_that.habits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CustomPremadeHabitDto> habits)?  $default,) {final _that = this;
switch (_that) {
case _GetAllCustomPremadeHabitsResponseDto() when $default != null:
return $default(_that.habits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetAllCustomPremadeHabitsResponseDto implements GetAllCustomPremadeHabitsResponseDto {
  const _GetAllCustomPremadeHabitsResponseDto({required final  List<CustomPremadeHabitDto> habits}): _habits = habits;
  factory _GetAllCustomPremadeHabitsResponseDto.fromJson(Map<String, dynamic> json) => _$GetAllCustomPremadeHabitsResponseDtoFromJson(json);

 final  List<CustomPremadeHabitDto> _habits;
@override List<CustomPremadeHabitDto> get habits {
  if (_habits is EqualUnmodifiableListView) return _habits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habits);
}


/// Create a copy of GetAllCustomPremadeHabitsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetAllCustomPremadeHabitsResponseDtoCopyWith<_GetAllCustomPremadeHabitsResponseDto> get copyWith => __$GetAllCustomPremadeHabitsResponseDtoCopyWithImpl<_GetAllCustomPremadeHabitsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetAllCustomPremadeHabitsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetAllCustomPremadeHabitsResponseDto&&const DeepCollectionEquality().equals(other._habits, _habits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_habits));

@override
String toString() {
  return 'GetAllCustomPremadeHabitsResponseDto(habits: $habits)';
}


}

/// @nodoc
abstract mixin class _$GetAllCustomPremadeHabitsResponseDtoCopyWith<$Res> implements $GetAllCustomPremadeHabitsResponseDtoCopyWith<$Res> {
  factory _$GetAllCustomPremadeHabitsResponseDtoCopyWith(_GetAllCustomPremadeHabitsResponseDto value, $Res Function(_GetAllCustomPremadeHabitsResponseDto) _then) = __$GetAllCustomPremadeHabitsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<CustomPremadeHabitDto> habits
});




}
/// @nodoc
class __$GetAllCustomPremadeHabitsResponseDtoCopyWithImpl<$Res>
    implements _$GetAllCustomPremadeHabitsResponseDtoCopyWith<$Res> {
  __$GetAllCustomPremadeHabitsResponseDtoCopyWithImpl(this._self, this._then);

  final _GetAllCustomPremadeHabitsResponseDto _self;
  final $Res Function(_GetAllCustomPremadeHabitsResponseDto) _then;

/// Create a copy of GetAllCustomPremadeHabitsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habits = null,}) {
  return _then(_GetAllCustomPremadeHabitsResponseDto(
habits: null == habits ? _self._habits : habits // ignore: cast_nullable_to_non_nullable
as List<CustomPremadeHabitDto>,
  ));
}


}


/// @nodoc
mixin _$CustomPremadeHabitDto {

 String get id; String get name; String get description; bool get isBadHabit; UnitType get acceptedUnitType; String get unitId; String get intervalId; HabitCategoryType get categoryType; String get iconCode; int get numberOfUsers; String get authorId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; CustomPremadeHabitUnitDto get unit; CustomPremadeHabitIntervalDto get interval; String? get customBannerImageFilename; int? get statStrength; int? get statIntelligence; int? get statSocial; int? get statVitality; int? get statClarity; int? get statCharisma; int? get statWillpower;
/// Create a copy of CustomPremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomPremadeHabitDtoCopyWith<CustomPremadeHabitDto> get copyWith => _$CustomPremadeHabitDtoCopyWithImpl<CustomPremadeHabitDto>(this as CustomPremadeHabitDto, _$identity);

  /// Serializes this CustomPremadeHabitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomPremadeHabitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.acceptedUnitType, acceptedUnitType) || other.acceptedUnitType == acceptedUnitType)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.intervalId, intervalId) || other.intervalId == intervalId)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.interval, interval) || other.interval == interval)&&(identical(other.customBannerImageFilename, customBannerImageFilename) || other.customBannerImageFilename == customBannerImageFilename)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,isBadHabit,acceptedUnitType,unitId,intervalId,categoryType,iconCode,numberOfUsers,authorId,createdAt,updatedAt,isDeleted,unit,interval,customBannerImageFilename,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower]);

@override
String toString() {
  return 'CustomPremadeHabitDto(id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, acceptedUnitType: $acceptedUnitType, unitId: $unitId, intervalId: $intervalId, categoryType: $categoryType, iconCode: $iconCode, numberOfUsers: $numberOfUsers, authorId: $authorId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, unit: $unit, interval: $interval, customBannerImageFilename: $customBannerImageFilename, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class $CustomPremadeHabitDtoCopyWith<$Res>  {
  factory $CustomPremadeHabitDtoCopyWith(CustomPremadeHabitDto value, $Res Function(CustomPremadeHabitDto) _then) = _$CustomPremadeHabitDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, bool isBadHabit, UnitType acceptedUnitType, String unitId, String intervalId, HabitCategoryType categoryType, String iconCode, int numberOfUsers, String authorId, DateTime createdAt, DateTime updatedAt, bool isDeleted, CustomPremadeHabitUnitDto unit, CustomPremadeHabitIntervalDto interval, String? customBannerImageFilename, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower
});


$CustomPremadeHabitUnitDtoCopyWith<$Res> get unit;$CustomPremadeHabitIntervalDtoCopyWith<$Res> get interval;

}
/// @nodoc
class _$CustomPremadeHabitDtoCopyWithImpl<$Res>
    implements $CustomPremadeHabitDtoCopyWith<$Res> {
  _$CustomPremadeHabitDtoCopyWithImpl(this._self, this._then);

  final CustomPremadeHabitDto _self;
  final $Res Function(CustomPremadeHabitDto) _then;

/// Create a copy of CustomPremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? acceptedUnitType = null,Object? unitId = null,Object? intervalId = null,Object? categoryType = null,Object? iconCode = null,Object? numberOfUsers = null,Object? authorId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? unit = null,Object? interval = null,Object? customBannerImageFilename = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,}) {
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
as int,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as CustomPremadeHabitUnitDto,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as CustomPremadeHabitIntervalDto,customBannerImageFilename: freezed == customBannerImageFilename ? _self.customBannerImageFilename : customBannerImageFilename // ignore: cast_nullable_to_non_nullable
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
/// Create a copy of CustomPremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomPremadeHabitUnitDtoCopyWith<$Res> get unit {
  
  return $CustomPremadeHabitUnitDtoCopyWith<$Res>(_self.unit, (value) {
    return _then(_self.copyWith(unit: value));
  });
}/// Create a copy of CustomPremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomPremadeHabitIntervalDtoCopyWith<$Res> get interval {
  
  return $CustomPremadeHabitIntervalDtoCopyWith<$Res>(_self.interval, (value) {
    return _then(_self.copyWith(interval: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomPremadeHabitDto].
extension CustomPremadeHabitDtoPatterns on CustomPremadeHabitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomPremadeHabitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomPremadeHabitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomPremadeHabitDto value)  $default,){
final _that = this;
switch (_that) {
case _CustomPremadeHabitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomPremadeHabitDto value)?  $default,){
final _that = this;
switch (_that) {
case _CustomPremadeHabitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  String unitId,  String intervalId,  HabitCategoryType categoryType,  String iconCode,  int numberOfUsers,  String authorId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  CustomPremadeHabitUnitDto unit,  CustomPremadeHabitIntervalDto interval,  String? customBannerImageFilename,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomPremadeHabitDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.unitId,_that.intervalId,_that.categoryType,_that.iconCode,_that.numberOfUsers,_that.authorId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.unit,_that.interval,_that.customBannerImageFilename,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  String unitId,  String intervalId,  HabitCategoryType categoryType,  String iconCode,  int numberOfUsers,  String authorId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  CustomPremadeHabitUnitDto unit,  CustomPremadeHabitIntervalDto interval,  String? customBannerImageFilename,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)  $default,) {final _that = this;
switch (_that) {
case _CustomPremadeHabitDto():
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.unitId,_that.intervalId,_that.categoryType,_that.iconCode,_that.numberOfUsers,_that.authorId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.unit,_that.interval,_that.customBannerImageFilename,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  bool isBadHabit,  UnitType acceptedUnitType,  String unitId,  String intervalId,  HabitCategoryType categoryType,  String iconCode,  int numberOfUsers,  String authorId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  CustomPremadeHabitUnitDto unit,  CustomPremadeHabitIntervalDto interval,  String? customBannerImageFilename,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)?  $default,) {final _that = this;
switch (_that) {
case _CustomPremadeHabitDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isBadHabit,_that.acceptedUnitType,_that.unitId,_that.intervalId,_that.categoryType,_that.iconCode,_that.numberOfUsers,_that.authorId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.unit,_that.interval,_that.customBannerImageFilename,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomPremadeHabitDto implements CustomPremadeHabitDto {
  const _CustomPremadeHabitDto({required this.id, required this.name, required this.description, required this.isBadHabit, required this.acceptedUnitType, required this.unitId, required this.intervalId, required this.categoryType, required this.iconCode, required this.numberOfUsers, required this.authorId, required this.createdAt, required this.updatedAt, required this.isDeleted, required this.unit, required this.interval, this.customBannerImageFilename, this.statStrength, this.statIntelligence, this.statSocial, this.statVitality, this.statClarity, this.statCharisma, this.statWillpower});
  factory _CustomPremadeHabitDto.fromJson(Map<String, dynamic> json) => _$CustomPremadeHabitDtoFromJson(json);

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
@override final  String authorId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  CustomPremadeHabitUnitDto unit;
@override final  CustomPremadeHabitIntervalDto interval;
@override final  String? customBannerImageFilename;
@override final  int? statStrength;
@override final  int? statIntelligence;
@override final  int? statSocial;
@override final  int? statVitality;
@override final  int? statClarity;
@override final  int? statCharisma;
@override final  int? statWillpower;

/// Create a copy of CustomPremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomPremadeHabitDtoCopyWith<_CustomPremadeHabitDto> get copyWith => __$CustomPremadeHabitDtoCopyWithImpl<_CustomPremadeHabitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomPremadeHabitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomPremadeHabitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.acceptedUnitType, acceptedUnitType) || other.acceptedUnitType == acceptedUnitType)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.intervalId, intervalId) || other.intervalId == intervalId)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.interval, interval) || other.interval == interval)&&(identical(other.customBannerImageFilename, customBannerImageFilename) || other.customBannerImageFilename == customBannerImageFilename)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,isBadHabit,acceptedUnitType,unitId,intervalId,categoryType,iconCode,numberOfUsers,authorId,createdAt,updatedAt,isDeleted,unit,interval,customBannerImageFilename,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower]);

@override
String toString() {
  return 'CustomPremadeHabitDto(id: $id, name: $name, description: $description, isBadHabit: $isBadHabit, acceptedUnitType: $acceptedUnitType, unitId: $unitId, intervalId: $intervalId, categoryType: $categoryType, iconCode: $iconCode, numberOfUsers: $numberOfUsers, authorId: $authorId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, unit: $unit, interval: $interval, customBannerImageFilename: $customBannerImageFilename, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class _$CustomPremadeHabitDtoCopyWith<$Res> implements $CustomPremadeHabitDtoCopyWith<$Res> {
  factory _$CustomPremadeHabitDtoCopyWith(_CustomPremadeHabitDto value, $Res Function(_CustomPremadeHabitDto) _then) = __$CustomPremadeHabitDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, bool isBadHabit, UnitType acceptedUnitType, String unitId, String intervalId, HabitCategoryType categoryType, String iconCode, int numberOfUsers, String authorId, DateTime createdAt, DateTime updatedAt, bool isDeleted, CustomPremadeHabitUnitDto unit, CustomPremadeHabitIntervalDto interval, String? customBannerImageFilename, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower
});


@override $CustomPremadeHabitUnitDtoCopyWith<$Res> get unit;@override $CustomPremadeHabitIntervalDtoCopyWith<$Res> get interval;

}
/// @nodoc
class __$CustomPremadeHabitDtoCopyWithImpl<$Res>
    implements _$CustomPremadeHabitDtoCopyWith<$Res> {
  __$CustomPremadeHabitDtoCopyWithImpl(this._self, this._then);

  final _CustomPremadeHabitDto _self;
  final $Res Function(_CustomPremadeHabitDto) _then;

/// Create a copy of CustomPremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isBadHabit = null,Object? acceptedUnitType = null,Object? unitId = null,Object? intervalId = null,Object? categoryType = null,Object? iconCode = null,Object? numberOfUsers = null,Object? authorId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? unit = null,Object? interval = null,Object? customBannerImageFilename = freezed,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,}) {
  return _then(_CustomPremadeHabitDto(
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
as int,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as CustomPremadeHabitUnitDto,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as CustomPremadeHabitIntervalDto,customBannerImageFilename: freezed == customBannerImageFilename ? _self.customBannerImageFilename : customBannerImageFilename // ignore: cast_nullable_to_non_nullable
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

/// Create a copy of CustomPremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomPremadeHabitUnitDtoCopyWith<$Res> get unit {
  
  return $CustomPremadeHabitUnitDtoCopyWith<$Res>(_self.unit, (value) {
    return _then(_self.copyWith(unit: value));
  });
}/// Create a copy of CustomPremadeHabitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomPremadeHabitIntervalDtoCopyWith<$Res> get interval {
  
  return $CustomPremadeHabitIntervalDtoCopyWith<$Res>(_self.interval, (value) {
    return _then(_self.copyWith(interval: value));
  });
}
}


/// @nodoc
mixin _$CustomPremadeHabitUnitDto {

 String get id; String get name; UnitType get unitType; bool get isGlobal; bool get isArchived; bool get isTemplate; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; bool get isClonedFromPremade;
/// Create a copy of CustomPremadeHabitUnitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomPremadeHabitUnitDtoCopyWith<CustomPremadeHabitUnitDto> get copyWith => _$CustomPremadeHabitUnitDtoCopyWithImpl<CustomPremadeHabitUnitDto>(this as CustomPremadeHabitUnitDto, _$identity);

  /// Serializes this CustomPremadeHabitUnitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomPremadeHabitUnitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitType, unitType) || other.unitType == unitType)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isClonedFromPremade, isClonedFromPremade) || other.isClonedFromPremade == isClonedFromPremade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitType,isGlobal,isArchived,isTemplate,createdAt,updatedAt,isDeleted,isClonedFromPremade);

@override
String toString() {
  return 'CustomPremadeHabitUnitDto(id: $id, name: $name, unitType: $unitType, isGlobal: $isGlobal, isArchived: $isArchived, isTemplate: $isTemplate, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isClonedFromPremade: $isClonedFromPremade)';
}


}

/// @nodoc
abstract mixin class $CustomPremadeHabitUnitDtoCopyWith<$Res>  {
  factory $CustomPremadeHabitUnitDtoCopyWith(CustomPremadeHabitUnitDto value, $Res Function(CustomPremadeHabitUnitDto) _then) = _$CustomPremadeHabitUnitDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, UnitType unitType, bool isGlobal, bool isArchived, bool isTemplate, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isClonedFromPremade
});




}
/// @nodoc
class _$CustomPremadeHabitUnitDtoCopyWithImpl<$Res>
    implements $CustomPremadeHabitUnitDtoCopyWith<$Res> {
  _$CustomPremadeHabitUnitDtoCopyWithImpl(this._self, this._then);

  final CustomPremadeHabitUnitDto _self;
  final $Res Function(CustomPremadeHabitUnitDto) _then;

/// Create a copy of CustomPremadeHabitUnitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unitType = null,Object? isGlobal = null,Object? isArchived = null,Object? isTemplate = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isClonedFromPremade = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitType: null == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as UnitType,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isClonedFromPremade: null == isClonedFromPremade ? _self.isClonedFromPremade : isClonedFromPremade // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomPremadeHabitUnitDto].
extension CustomPremadeHabitUnitDtoPatterns on CustomPremadeHabitUnitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomPremadeHabitUnitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomPremadeHabitUnitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomPremadeHabitUnitDto value)  $default,){
final _that = this;
switch (_that) {
case _CustomPremadeHabitUnitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomPremadeHabitUnitDto value)?  $default,){
final _that = this;
switch (_that) {
case _CustomPremadeHabitUnitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  UnitType unitType,  bool isGlobal,  bool isArchived,  bool isTemplate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isClonedFromPremade)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomPremadeHabitUnitDto() when $default != null:
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal,_that.isArchived,_that.isTemplate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isClonedFromPremade);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  UnitType unitType,  bool isGlobal,  bool isArchived,  bool isTemplate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isClonedFromPremade)  $default,) {final _that = this;
switch (_that) {
case _CustomPremadeHabitUnitDto():
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal,_that.isArchived,_that.isTemplate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isClonedFromPremade);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  UnitType unitType,  bool isGlobal,  bool isArchived,  bool isTemplate,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isClonedFromPremade)?  $default,) {final _that = this;
switch (_that) {
case _CustomPremadeHabitUnitDto() when $default != null:
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal,_that.isArchived,_that.isTemplate,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isClonedFromPremade);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomPremadeHabitUnitDto implements CustomPremadeHabitUnitDto {
  const _CustomPremadeHabitUnitDto({required this.id, required this.name, required this.unitType, required this.isGlobal, required this.isArchived, required this.isTemplate, required this.createdAt, required this.updatedAt, required this.isDeleted, this.isClonedFromPremade = false});
  factory _CustomPremadeHabitUnitDto.fromJson(Map<String, dynamic> json) => _$CustomPremadeHabitUnitDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  UnitType unitType;
@override final  bool isGlobal;
@override final  bool isArchived;
@override final  bool isTemplate;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override@JsonKey() final  bool isClonedFromPremade;

/// Create a copy of CustomPremadeHabitUnitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomPremadeHabitUnitDtoCopyWith<_CustomPremadeHabitUnitDto> get copyWith => __$CustomPremadeHabitUnitDtoCopyWithImpl<_CustomPremadeHabitUnitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomPremadeHabitUnitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomPremadeHabitUnitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitType, unitType) || other.unitType == unitType)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isClonedFromPremade, isClonedFromPremade) || other.isClonedFromPremade == isClonedFromPremade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitType,isGlobal,isArchived,isTemplate,createdAt,updatedAt,isDeleted,isClonedFromPremade);

@override
String toString() {
  return 'CustomPremadeHabitUnitDto(id: $id, name: $name, unitType: $unitType, isGlobal: $isGlobal, isArchived: $isArchived, isTemplate: $isTemplate, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isClonedFromPremade: $isClonedFromPremade)';
}


}

/// @nodoc
abstract mixin class _$CustomPremadeHabitUnitDtoCopyWith<$Res> implements $CustomPremadeHabitUnitDtoCopyWith<$Res> {
  factory _$CustomPremadeHabitUnitDtoCopyWith(_CustomPremadeHabitUnitDto value, $Res Function(_CustomPremadeHabitUnitDto) _then) = __$CustomPremadeHabitUnitDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, UnitType unitType, bool isGlobal, bool isArchived, bool isTemplate, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isClonedFromPremade
});




}
/// @nodoc
class __$CustomPremadeHabitUnitDtoCopyWithImpl<$Res>
    implements _$CustomPremadeHabitUnitDtoCopyWith<$Res> {
  __$CustomPremadeHabitUnitDtoCopyWithImpl(this._self, this._then);

  final _CustomPremadeHabitUnitDto _self;
  final $Res Function(_CustomPremadeHabitUnitDto) _then;

/// Create a copy of CustomPremadeHabitUnitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unitType = null,Object? isGlobal = null,Object? isArchived = null,Object? isTemplate = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isClonedFromPremade = null,}) {
  return _then(_CustomPremadeHabitUnitDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitType: null == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as UnitType,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isClonedFromPremade: null == isClonedFromPremade ? _self.isClonedFromPremade : isClonedFromPremade // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CustomPremadeHabitIntervalDto {

 String get id; GoalIntervalType get goalIntervalType; ShowHabitIntervalType get showHabitIntervalType; String get showHabitOnDays; DateTime get startDate; double get completionGoal; bool get isGlobal; String get habitUnitId; String get goalUnitId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get habitId; DateTime? get endDate; bool get isTemplate;
/// Create a copy of CustomPremadeHabitIntervalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomPremadeHabitIntervalDtoCopyWith<CustomPremadeHabitIntervalDto> get copyWith => _$CustomPremadeHabitIntervalDtoCopyWithImpl<CustomPremadeHabitIntervalDto>(this as CustomPremadeHabitIntervalDto, _$identity);

  /// Serializes this CustomPremadeHabitIntervalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomPremadeHabitIntervalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.habitUnitId, habitUnitId) || other.habitUnitId == habitUnitId)&&(identical(other.goalUnitId, goalUnitId) || other.goalUnitId == goalUnitId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,goalIntervalType,showHabitIntervalType,showHabitOnDays,startDate,completionGoal,isGlobal,habitUnitId,goalUnitId,createdAt,updatedAt,isDeleted,habitId,endDate,isTemplate);

@override
String toString() {
  return 'CustomPremadeHabitIntervalDto(id: $id, goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, startDate: $startDate, completionGoal: $completionGoal, isGlobal: $isGlobal, habitUnitId: $habitUnitId, goalUnitId: $goalUnitId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, habitId: $habitId, endDate: $endDate, isTemplate: $isTemplate)';
}


}

/// @nodoc
abstract mixin class $CustomPremadeHabitIntervalDtoCopyWith<$Res>  {
  factory $CustomPremadeHabitIntervalDtoCopyWith(CustomPremadeHabitIntervalDto value, $Res Function(CustomPremadeHabitIntervalDto) _then) = _$CustomPremadeHabitIntervalDtoCopyWithImpl;
@useResult
$Res call({
 String id, GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, DateTime startDate, double completionGoal, bool isGlobal, String habitUnitId, String goalUnitId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? habitId, DateTime? endDate, bool isTemplate
});




}
/// @nodoc
class _$CustomPremadeHabitIntervalDtoCopyWithImpl<$Res>
    implements $CustomPremadeHabitIntervalDtoCopyWith<$Res> {
  _$CustomPremadeHabitIntervalDtoCopyWithImpl(this._self, this._then);

  final CustomPremadeHabitIntervalDto _self;
  final $Res Function(CustomPremadeHabitIntervalDto) _then;

/// Create a copy of CustomPremadeHabitIntervalDto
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


/// Adds pattern-matching-related methods to [CustomPremadeHabitIntervalDto].
extension CustomPremadeHabitIntervalDtoPatterns on CustomPremadeHabitIntervalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomPremadeHabitIntervalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomPremadeHabitIntervalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomPremadeHabitIntervalDto value)  $default,){
final _that = this;
switch (_that) {
case _CustomPremadeHabitIntervalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomPremadeHabitIntervalDto value)?  $default,){
final _that = this;
switch (_that) {
case _CustomPremadeHabitIntervalDto() when $default != null:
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
case _CustomPremadeHabitIntervalDto() when $default != null:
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
case _CustomPremadeHabitIntervalDto():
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
case _CustomPremadeHabitIntervalDto() when $default != null:
return $default(_that.id,_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.startDate,_that.completionGoal,_that.isGlobal,_that.habitUnitId,_that.goalUnitId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.habitId,_that.endDate,_that.isTemplate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomPremadeHabitIntervalDto implements CustomPremadeHabitIntervalDto {
  const _CustomPremadeHabitIntervalDto({required this.id, required this.goalIntervalType, required this.showHabitIntervalType, required this.showHabitOnDays, required this.startDate, required this.completionGoal, required this.isGlobal, required this.habitUnitId, required this.goalUnitId, required this.createdAt, required this.updatedAt, required this.isDeleted, this.habitId, this.endDate, this.isTemplate = false});
  factory _CustomPremadeHabitIntervalDto.fromJson(Map<String, dynamic> json) => _$CustomPremadeHabitIntervalDtoFromJson(json);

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

/// Create a copy of CustomPremadeHabitIntervalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomPremadeHabitIntervalDtoCopyWith<_CustomPremadeHabitIntervalDto> get copyWith => __$CustomPremadeHabitIntervalDtoCopyWithImpl<_CustomPremadeHabitIntervalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomPremadeHabitIntervalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomPremadeHabitIntervalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal)&&(identical(other.habitUnitId, habitUnitId) || other.habitUnitId == habitUnitId)&&(identical(other.goalUnitId, goalUnitId) || other.goalUnitId == goalUnitId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,goalIntervalType,showHabitIntervalType,showHabitOnDays,startDate,completionGoal,isGlobal,habitUnitId,goalUnitId,createdAt,updatedAt,isDeleted,habitId,endDate,isTemplate);

@override
String toString() {
  return 'CustomPremadeHabitIntervalDto(id: $id, goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, startDate: $startDate, completionGoal: $completionGoal, isGlobal: $isGlobal, habitUnitId: $habitUnitId, goalUnitId: $goalUnitId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, habitId: $habitId, endDate: $endDate, isTemplate: $isTemplate)';
}


}

/// @nodoc
abstract mixin class _$CustomPremadeHabitIntervalDtoCopyWith<$Res> implements $CustomPremadeHabitIntervalDtoCopyWith<$Res> {
  factory _$CustomPremadeHabitIntervalDtoCopyWith(_CustomPremadeHabitIntervalDto value, $Res Function(_CustomPremadeHabitIntervalDto) _then) = __$CustomPremadeHabitIntervalDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, DateTime startDate, double completionGoal, bool isGlobal, String habitUnitId, String goalUnitId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? habitId, DateTime? endDate, bool isTemplate
});




}
/// @nodoc
class __$CustomPremadeHabitIntervalDtoCopyWithImpl<$Res>
    implements _$CustomPremadeHabitIntervalDtoCopyWith<$Res> {
  __$CustomPremadeHabitIntervalDtoCopyWithImpl(this._self, this._then);

  final _CustomPremadeHabitIntervalDto _self;
  final $Res Function(_CustomPremadeHabitIntervalDto) _then;

/// Create a copy of CustomPremadeHabitIntervalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? startDate = null,Object? completionGoal = null,Object? isGlobal = null,Object? habitUnitId = null,Object? goalUnitId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? habitId = freezed,Object? endDate = freezed,Object? isTemplate = null,}) {
  return _then(_CustomPremadeHabitIntervalDto(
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
