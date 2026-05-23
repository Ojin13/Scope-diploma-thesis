// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_published_habit_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdatePublishedHabitRequestDto {

 String get premadeHabitId; String get habitName; String get description; bool get isBadHabit; String get iconCode; HabitCategoryType get categoryType; UpdatePublishedHabitIntervalDataDto get habitInterval; int? get statStrength; int? get statIntelligence; int? get statSocial; int? get statVitality; int? get statClarity; int? get statCharisma; int? get statWillpower;
/// Create a copy of UpdatePublishedHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePublishedHabitRequestDtoCopyWith<UpdatePublishedHabitRequestDto> get copyWith => _$UpdatePublishedHabitRequestDtoCopyWithImpl<UpdatePublishedHabitRequestDto>(this as UpdatePublishedHabitRequestDto, _$identity);

  /// Serializes this UpdatePublishedHabitRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePublishedHabitRequestDto&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.habitName, habitName) || other.habitName == habitName)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.habitInterval, habitInterval) || other.habitInterval == habitInterval)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,premadeHabitId,habitName,description,isBadHabit,iconCode,categoryType,habitInterval,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower);

@override
String toString() {
  return 'UpdatePublishedHabitRequestDto(premadeHabitId: $premadeHabitId, habitName: $habitName, description: $description, isBadHabit: $isBadHabit, iconCode: $iconCode, categoryType: $categoryType, habitInterval: $habitInterval, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class $UpdatePublishedHabitRequestDtoCopyWith<$Res>  {
  factory $UpdatePublishedHabitRequestDtoCopyWith(UpdatePublishedHabitRequestDto value, $Res Function(UpdatePublishedHabitRequestDto) _then) = _$UpdatePublishedHabitRequestDtoCopyWithImpl;
@useResult
$Res call({
 String premadeHabitId, String habitName, String description, bool isBadHabit, String iconCode, HabitCategoryType categoryType, UpdatePublishedHabitIntervalDataDto habitInterval, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower
});


$UpdatePublishedHabitIntervalDataDtoCopyWith<$Res> get habitInterval;

}
/// @nodoc
class _$UpdatePublishedHabitRequestDtoCopyWithImpl<$Res>
    implements $UpdatePublishedHabitRequestDtoCopyWith<$Res> {
  _$UpdatePublishedHabitRequestDtoCopyWithImpl(this._self, this._then);

  final UpdatePublishedHabitRequestDto _self;
  final $Res Function(UpdatePublishedHabitRequestDto) _then;

/// Create a copy of UpdatePublishedHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? premadeHabitId = null,Object? habitName = null,Object? description = null,Object? isBadHabit = null,Object? iconCode = null,Object? categoryType = null,Object? habitInterval = null,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,}) {
  return _then(_self.copyWith(
premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,habitName: null == habitName ? _self.habitName : habitName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,habitInterval: null == habitInterval ? _self.habitInterval : habitInterval // ignore: cast_nullable_to_non_nullable
as UpdatePublishedHabitIntervalDataDto,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of UpdatePublishedHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdatePublishedHabitIntervalDataDtoCopyWith<$Res> get habitInterval {
  
  return $UpdatePublishedHabitIntervalDataDtoCopyWith<$Res>(_self.habitInterval, (value) {
    return _then(_self.copyWith(habitInterval: value));
  });
}
}


/// Adds pattern-matching-related methods to [UpdatePublishedHabitRequestDto].
extension UpdatePublishedHabitRequestDtoPatterns on UpdatePublishedHabitRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdatePublishedHabitRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdatePublishedHabitRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdatePublishedHabitRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _UpdatePublishedHabitRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdatePublishedHabitRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _UpdatePublishedHabitRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String premadeHabitId,  String habitName,  String description,  bool isBadHabit,  String iconCode,  HabitCategoryType categoryType,  UpdatePublishedHabitIntervalDataDto habitInterval,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdatePublishedHabitRequestDto() when $default != null:
return $default(_that.premadeHabitId,_that.habitName,_that.description,_that.isBadHabit,_that.iconCode,_that.categoryType,_that.habitInterval,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String premadeHabitId,  String habitName,  String description,  bool isBadHabit,  String iconCode,  HabitCategoryType categoryType,  UpdatePublishedHabitIntervalDataDto habitInterval,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)  $default,) {final _that = this;
switch (_that) {
case _UpdatePublishedHabitRequestDto():
return $default(_that.premadeHabitId,_that.habitName,_that.description,_that.isBadHabit,_that.iconCode,_that.categoryType,_that.habitInterval,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String premadeHabitId,  String habitName,  String description,  bool isBadHabit,  String iconCode,  HabitCategoryType categoryType,  UpdatePublishedHabitIntervalDataDto habitInterval,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)?  $default,) {final _that = this;
switch (_that) {
case _UpdatePublishedHabitRequestDto() when $default != null:
return $default(_that.premadeHabitId,_that.habitName,_that.description,_that.isBadHabit,_that.iconCode,_that.categoryType,_that.habitInterval,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdatePublishedHabitRequestDto implements UpdatePublishedHabitRequestDto {
  const _UpdatePublishedHabitRequestDto({required this.premadeHabitId, required this.habitName, required this.description, required this.isBadHabit, required this.iconCode, required this.categoryType, required this.habitInterval, this.statStrength, this.statIntelligence, this.statSocial, this.statVitality, this.statClarity, this.statCharisma, this.statWillpower});
  factory _UpdatePublishedHabitRequestDto.fromJson(Map<String, dynamic> json) => _$UpdatePublishedHabitRequestDtoFromJson(json);

@override final  String premadeHabitId;
@override final  String habitName;
@override final  String description;
@override final  bool isBadHabit;
@override final  String iconCode;
@override final  HabitCategoryType categoryType;
@override final  UpdatePublishedHabitIntervalDataDto habitInterval;
@override final  int? statStrength;
@override final  int? statIntelligence;
@override final  int? statSocial;
@override final  int? statVitality;
@override final  int? statClarity;
@override final  int? statCharisma;
@override final  int? statWillpower;

/// Create a copy of UpdatePublishedHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePublishedHabitRequestDtoCopyWith<_UpdatePublishedHabitRequestDto> get copyWith => __$UpdatePublishedHabitRequestDtoCopyWithImpl<_UpdatePublishedHabitRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatePublishedHabitRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePublishedHabitRequestDto&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.habitName, habitName) || other.habitName == habitName)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.habitInterval, habitInterval) || other.habitInterval == habitInterval)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,premadeHabitId,habitName,description,isBadHabit,iconCode,categoryType,habitInterval,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower);

@override
String toString() {
  return 'UpdatePublishedHabitRequestDto(premadeHabitId: $premadeHabitId, habitName: $habitName, description: $description, isBadHabit: $isBadHabit, iconCode: $iconCode, categoryType: $categoryType, habitInterval: $habitInterval, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class _$UpdatePublishedHabitRequestDtoCopyWith<$Res> implements $UpdatePublishedHabitRequestDtoCopyWith<$Res> {
  factory _$UpdatePublishedHabitRequestDtoCopyWith(_UpdatePublishedHabitRequestDto value, $Res Function(_UpdatePublishedHabitRequestDto) _then) = __$UpdatePublishedHabitRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String premadeHabitId, String habitName, String description, bool isBadHabit, String iconCode, HabitCategoryType categoryType, UpdatePublishedHabitIntervalDataDto habitInterval, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower
});


@override $UpdatePublishedHabitIntervalDataDtoCopyWith<$Res> get habitInterval;

}
/// @nodoc
class __$UpdatePublishedHabitRequestDtoCopyWithImpl<$Res>
    implements _$UpdatePublishedHabitRequestDtoCopyWith<$Res> {
  __$UpdatePublishedHabitRequestDtoCopyWithImpl(this._self, this._then);

  final _UpdatePublishedHabitRequestDto _self;
  final $Res Function(_UpdatePublishedHabitRequestDto) _then;

/// Create a copy of UpdatePublishedHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? premadeHabitId = null,Object? habitName = null,Object? description = null,Object? isBadHabit = null,Object? iconCode = null,Object? categoryType = null,Object? habitInterval = null,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,}) {
  return _then(_UpdatePublishedHabitRequestDto(
premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,habitName: null == habitName ? _self.habitName : habitName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,habitInterval: null == habitInterval ? _self.habitInterval : habitInterval // ignore: cast_nullable_to_non_nullable
as UpdatePublishedHabitIntervalDataDto,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of UpdatePublishedHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdatePublishedHabitIntervalDataDtoCopyWith<$Res> get habitInterval {
  
  return $UpdatePublishedHabitIntervalDataDtoCopyWith<$Res>(_self.habitInterval, (value) {
    return _then(_self.copyWith(habitInterval: value));
  });
}
}


/// @nodoc
mixin _$UpdatePublishedHabitIntervalDataDto {

 GoalIntervalType get goalIntervalType; ShowHabitIntervalType get showHabitIntervalType; String get showHabitOnDays; double get completionGoal;
/// Create a copy of UpdatePublishedHabitIntervalDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePublishedHabitIntervalDataDtoCopyWith<UpdatePublishedHabitIntervalDataDto> get copyWith => _$UpdatePublishedHabitIntervalDataDtoCopyWithImpl<UpdatePublishedHabitIntervalDataDto>(this as UpdatePublishedHabitIntervalDataDto, _$identity);

  /// Serializes this UpdatePublishedHabitIntervalDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePublishedHabitIntervalDataDto&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goalIntervalType,showHabitIntervalType,showHabitOnDays,completionGoal);

@override
String toString() {
  return 'UpdatePublishedHabitIntervalDataDto(goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, completionGoal: $completionGoal)';
}


}

/// @nodoc
abstract mixin class $UpdatePublishedHabitIntervalDataDtoCopyWith<$Res>  {
  factory $UpdatePublishedHabitIntervalDataDtoCopyWith(UpdatePublishedHabitIntervalDataDto value, $Res Function(UpdatePublishedHabitIntervalDataDto) _then) = _$UpdatePublishedHabitIntervalDataDtoCopyWithImpl;
@useResult
$Res call({
 GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, double completionGoal
});




}
/// @nodoc
class _$UpdatePublishedHabitIntervalDataDtoCopyWithImpl<$Res>
    implements $UpdatePublishedHabitIntervalDataDtoCopyWith<$Res> {
  _$UpdatePublishedHabitIntervalDataDtoCopyWithImpl(this._self, this._then);

  final UpdatePublishedHabitIntervalDataDto _self;
  final $Res Function(UpdatePublishedHabitIntervalDataDto) _then;

/// Create a copy of UpdatePublishedHabitIntervalDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? completionGoal = null,}) {
  return _then(_self.copyWith(
goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,showHabitIntervalType: null == showHabitIntervalType ? _self.showHabitIntervalType : showHabitIntervalType // ignore: cast_nullable_to_non_nullable
as ShowHabitIntervalType,showHabitOnDays: null == showHabitOnDays ? _self.showHabitOnDays : showHabitOnDays // ignore: cast_nullable_to_non_nullable
as String,completionGoal: null == completionGoal ? _self.completionGoal : completionGoal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdatePublishedHabitIntervalDataDto].
extension UpdatePublishedHabitIntervalDataDtoPatterns on UpdatePublishedHabitIntervalDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdatePublishedHabitIntervalDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdatePublishedHabitIntervalDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdatePublishedHabitIntervalDataDto value)  $default,){
final _that = this;
switch (_that) {
case _UpdatePublishedHabitIntervalDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdatePublishedHabitIntervalDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _UpdatePublishedHabitIntervalDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdatePublishedHabitIntervalDataDto() when $default != null:
return $default(_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal)  $default,) {final _that = this;
switch (_that) {
case _UpdatePublishedHabitIntervalDataDto():
return $default(_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal)?  $default,) {final _that = this;
switch (_that) {
case _UpdatePublishedHabitIntervalDataDto() when $default != null:
return $default(_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdatePublishedHabitIntervalDataDto implements UpdatePublishedHabitIntervalDataDto {
  const _UpdatePublishedHabitIntervalDataDto({required this.goalIntervalType, required this.showHabitIntervalType, required this.showHabitOnDays, required this.completionGoal});
  factory _UpdatePublishedHabitIntervalDataDto.fromJson(Map<String, dynamic> json) => _$UpdatePublishedHabitIntervalDataDtoFromJson(json);

@override final  GoalIntervalType goalIntervalType;
@override final  ShowHabitIntervalType showHabitIntervalType;
@override final  String showHabitOnDays;
@override final  double completionGoal;

/// Create a copy of UpdatePublishedHabitIntervalDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePublishedHabitIntervalDataDtoCopyWith<_UpdatePublishedHabitIntervalDataDto> get copyWith => __$UpdatePublishedHabitIntervalDataDtoCopyWithImpl<_UpdatePublishedHabitIntervalDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatePublishedHabitIntervalDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePublishedHabitIntervalDataDto&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goalIntervalType,showHabitIntervalType,showHabitOnDays,completionGoal);

@override
String toString() {
  return 'UpdatePublishedHabitIntervalDataDto(goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, completionGoal: $completionGoal)';
}


}

/// @nodoc
abstract mixin class _$UpdatePublishedHabitIntervalDataDtoCopyWith<$Res> implements $UpdatePublishedHabitIntervalDataDtoCopyWith<$Res> {
  factory _$UpdatePublishedHabitIntervalDataDtoCopyWith(_UpdatePublishedHabitIntervalDataDto value, $Res Function(_UpdatePublishedHabitIntervalDataDto) _then) = __$UpdatePublishedHabitIntervalDataDtoCopyWithImpl;
@override @useResult
$Res call({
 GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, double completionGoal
});




}
/// @nodoc
class __$UpdatePublishedHabitIntervalDataDtoCopyWithImpl<$Res>
    implements _$UpdatePublishedHabitIntervalDataDtoCopyWith<$Res> {
  __$UpdatePublishedHabitIntervalDataDtoCopyWithImpl(this._self, this._then);

  final _UpdatePublishedHabitIntervalDataDto _self;
  final $Res Function(_UpdatePublishedHabitIntervalDataDto) _then;

/// Create a copy of UpdatePublishedHabitIntervalDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? completionGoal = null,}) {
  return _then(_UpdatePublishedHabitIntervalDataDto(
goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,showHabitIntervalType: null == showHabitIntervalType ? _self.showHabitIntervalType : showHabitIntervalType // ignore: cast_nullable_to_non_nullable
as ShowHabitIntervalType,showHabitOnDays: null == showHabitOnDays ? _self.showHabitOnDays : showHabitOnDays // ignore: cast_nullable_to_non_nullable
as String,completionGoal: null == completionGoal ? _self.completionGoal : completionGoal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
