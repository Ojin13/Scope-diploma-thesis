// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'publish_habit_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublishHabitRequestDto {

 String get habitName; String get description; bool get isBadHabit; String get iconCode; HabitCategoryType get categoryType; PublishHabitUnitDataDto get habitUnit; PublishHabitIntervalDataDto get habitInterval; int? get statStrength; int? get statIntelligence; int? get statSocial; int? get statVitality; int? get statClarity; int? get statCharisma; int? get statWillpower;
/// Create a copy of PublishHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublishHabitRequestDtoCopyWith<PublishHabitRequestDto> get copyWith => _$PublishHabitRequestDtoCopyWithImpl<PublishHabitRequestDto>(this as PublishHabitRequestDto, _$identity);

  /// Serializes this PublishHabitRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishHabitRequestDto&&(identical(other.habitName, habitName) || other.habitName == habitName)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.habitUnit, habitUnit) || other.habitUnit == habitUnit)&&(identical(other.habitInterval, habitInterval) || other.habitInterval == habitInterval)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,habitName,description,isBadHabit,iconCode,categoryType,habitUnit,habitInterval,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower);

@override
String toString() {
  return 'PublishHabitRequestDto(habitName: $habitName, description: $description, isBadHabit: $isBadHabit, iconCode: $iconCode, categoryType: $categoryType, habitUnit: $habitUnit, habitInterval: $habitInterval, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class $PublishHabitRequestDtoCopyWith<$Res>  {
  factory $PublishHabitRequestDtoCopyWith(PublishHabitRequestDto value, $Res Function(PublishHabitRequestDto) _then) = _$PublishHabitRequestDtoCopyWithImpl;
@useResult
$Res call({
 String habitName, String description, bool isBadHabit, String iconCode, HabitCategoryType categoryType, PublishHabitUnitDataDto habitUnit, PublishHabitIntervalDataDto habitInterval, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower
});


$PublishHabitUnitDataDtoCopyWith<$Res> get habitUnit;$PublishHabitIntervalDataDtoCopyWith<$Res> get habitInterval;

}
/// @nodoc
class _$PublishHabitRequestDtoCopyWithImpl<$Res>
    implements $PublishHabitRequestDtoCopyWith<$Res> {
  _$PublishHabitRequestDtoCopyWithImpl(this._self, this._then);

  final PublishHabitRequestDto _self;
  final $Res Function(PublishHabitRequestDto) _then;

/// Create a copy of PublishHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitName = null,Object? description = null,Object? isBadHabit = null,Object? iconCode = null,Object? categoryType = null,Object? habitUnit = null,Object? habitInterval = null,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,}) {
  return _then(_self.copyWith(
habitName: null == habitName ? _self.habitName : habitName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,habitUnit: null == habitUnit ? _self.habitUnit : habitUnit // ignore: cast_nullable_to_non_nullable
as PublishHabitUnitDataDto,habitInterval: null == habitInterval ? _self.habitInterval : habitInterval // ignore: cast_nullable_to_non_nullable
as PublishHabitIntervalDataDto,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of PublishHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PublishHabitUnitDataDtoCopyWith<$Res> get habitUnit {
  
  return $PublishHabitUnitDataDtoCopyWith<$Res>(_self.habitUnit, (value) {
    return _then(_self.copyWith(habitUnit: value));
  });
}/// Create a copy of PublishHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PublishHabitIntervalDataDtoCopyWith<$Res> get habitInterval {
  
  return $PublishHabitIntervalDataDtoCopyWith<$Res>(_self.habitInterval, (value) {
    return _then(_self.copyWith(habitInterval: value));
  });
}
}


/// Adds pattern-matching-related methods to [PublishHabitRequestDto].
extension PublishHabitRequestDtoPatterns on PublishHabitRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublishHabitRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublishHabitRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublishHabitRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _PublishHabitRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublishHabitRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _PublishHabitRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String habitName,  String description,  bool isBadHabit,  String iconCode,  HabitCategoryType categoryType,  PublishHabitUnitDataDto habitUnit,  PublishHabitIntervalDataDto habitInterval,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublishHabitRequestDto() when $default != null:
return $default(_that.habitName,_that.description,_that.isBadHabit,_that.iconCode,_that.categoryType,_that.habitUnit,_that.habitInterval,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String habitName,  String description,  bool isBadHabit,  String iconCode,  HabitCategoryType categoryType,  PublishHabitUnitDataDto habitUnit,  PublishHabitIntervalDataDto habitInterval,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)  $default,) {final _that = this;
switch (_that) {
case _PublishHabitRequestDto():
return $default(_that.habitName,_that.description,_that.isBadHabit,_that.iconCode,_that.categoryType,_that.habitUnit,_that.habitInterval,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String habitName,  String description,  bool isBadHabit,  String iconCode,  HabitCategoryType categoryType,  PublishHabitUnitDataDto habitUnit,  PublishHabitIntervalDataDto habitInterval,  int? statStrength,  int? statIntelligence,  int? statSocial,  int? statVitality,  int? statClarity,  int? statCharisma,  int? statWillpower)?  $default,) {final _that = this;
switch (_that) {
case _PublishHabitRequestDto() when $default != null:
return $default(_that.habitName,_that.description,_that.isBadHabit,_that.iconCode,_that.categoryType,_that.habitUnit,_that.habitInterval,_that.statStrength,_that.statIntelligence,_that.statSocial,_that.statVitality,_that.statClarity,_that.statCharisma,_that.statWillpower);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PublishHabitRequestDto implements PublishHabitRequestDto {
  const _PublishHabitRequestDto({required this.habitName, required this.description, required this.isBadHabit, required this.iconCode, required this.categoryType, required this.habitUnit, required this.habitInterval, this.statStrength, this.statIntelligence, this.statSocial, this.statVitality, this.statClarity, this.statCharisma, this.statWillpower});
  factory _PublishHabitRequestDto.fromJson(Map<String, dynamic> json) => _$PublishHabitRequestDtoFromJson(json);

@override final  String habitName;
@override final  String description;
@override final  bool isBadHabit;
@override final  String iconCode;
@override final  HabitCategoryType categoryType;
@override final  PublishHabitUnitDataDto habitUnit;
@override final  PublishHabitIntervalDataDto habitInterval;
@override final  int? statStrength;
@override final  int? statIntelligence;
@override final  int? statSocial;
@override final  int? statVitality;
@override final  int? statClarity;
@override final  int? statCharisma;
@override final  int? statWillpower;

/// Create a copy of PublishHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublishHabitRequestDtoCopyWith<_PublishHabitRequestDto> get copyWith => __$PublishHabitRequestDtoCopyWithImpl<_PublishHabitRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublishHabitRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishHabitRequestDto&&(identical(other.habitName, habitName) || other.habitName == habitName)&&(identical(other.description, description) || other.description == description)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.iconCode, iconCode) || other.iconCode == iconCode)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.habitUnit, habitUnit) || other.habitUnit == habitUnit)&&(identical(other.habitInterval, habitInterval) || other.habitInterval == habitInterval)&&(identical(other.statStrength, statStrength) || other.statStrength == statStrength)&&(identical(other.statIntelligence, statIntelligence) || other.statIntelligence == statIntelligence)&&(identical(other.statSocial, statSocial) || other.statSocial == statSocial)&&(identical(other.statVitality, statVitality) || other.statVitality == statVitality)&&(identical(other.statClarity, statClarity) || other.statClarity == statClarity)&&(identical(other.statCharisma, statCharisma) || other.statCharisma == statCharisma)&&(identical(other.statWillpower, statWillpower) || other.statWillpower == statWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,habitName,description,isBadHabit,iconCode,categoryType,habitUnit,habitInterval,statStrength,statIntelligence,statSocial,statVitality,statClarity,statCharisma,statWillpower);

@override
String toString() {
  return 'PublishHabitRequestDto(habitName: $habitName, description: $description, isBadHabit: $isBadHabit, iconCode: $iconCode, categoryType: $categoryType, habitUnit: $habitUnit, habitInterval: $habitInterval, statStrength: $statStrength, statIntelligence: $statIntelligence, statSocial: $statSocial, statVitality: $statVitality, statClarity: $statClarity, statCharisma: $statCharisma, statWillpower: $statWillpower)';
}


}

/// @nodoc
abstract mixin class _$PublishHabitRequestDtoCopyWith<$Res> implements $PublishHabitRequestDtoCopyWith<$Res> {
  factory _$PublishHabitRequestDtoCopyWith(_PublishHabitRequestDto value, $Res Function(_PublishHabitRequestDto) _then) = __$PublishHabitRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String habitName, String description, bool isBadHabit, String iconCode, HabitCategoryType categoryType, PublishHabitUnitDataDto habitUnit, PublishHabitIntervalDataDto habitInterval, int? statStrength, int? statIntelligence, int? statSocial, int? statVitality, int? statClarity, int? statCharisma, int? statWillpower
});


@override $PublishHabitUnitDataDtoCopyWith<$Res> get habitUnit;@override $PublishHabitIntervalDataDtoCopyWith<$Res> get habitInterval;

}
/// @nodoc
class __$PublishHabitRequestDtoCopyWithImpl<$Res>
    implements _$PublishHabitRequestDtoCopyWith<$Res> {
  __$PublishHabitRequestDtoCopyWithImpl(this._self, this._then);

  final _PublishHabitRequestDto _self;
  final $Res Function(_PublishHabitRequestDto) _then;

/// Create a copy of PublishHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitName = null,Object? description = null,Object? isBadHabit = null,Object? iconCode = null,Object? categoryType = null,Object? habitUnit = null,Object? habitInterval = null,Object? statStrength = freezed,Object? statIntelligence = freezed,Object? statSocial = freezed,Object? statVitality = freezed,Object? statClarity = freezed,Object? statCharisma = freezed,Object? statWillpower = freezed,}) {
  return _then(_PublishHabitRequestDto(
habitName: null == habitName ? _self.habitName : habitName // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,iconCode: null == iconCode ? _self.iconCode : iconCode // ignore: cast_nullable_to_non_nullable
as String,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,habitUnit: null == habitUnit ? _self.habitUnit : habitUnit // ignore: cast_nullable_to_non_nullable
as PublishHabitUnitDataDto,habitInterval: null == habitInterval ? _self.habitInterval : habitInterval // ignore: cast_nullable_to_non_nullable
as PublishHabitIntervalDataDto,statStrength: freezed == statStrength ? _self.statStrength : statStrength // ignore: cast_nullable_to_non_nullable
as int?,statIntelligence: freezed == statIntelligence ? _self.statIntelligence : statIntelligence // ignore: cast_nullable_to_non_nullable
as int?,statSocial: freezed == statSocial ? _self.statSocial : statSocial // ignore: cast_nullable_to_non_nullable
as int?,statVitality: freezed == statVitality ? _self.statVitality : statVitality // ignore: cast_nullable_to_non_nullable
as int?,statClarity: freezed == statClarity ? _self.statClarity : statClarity // ignore: cast_nullable_to_non_nullable
as int?,statCharisma: freezed == statCharisma ? _self.statCharisma : statCharisma // ignore: cast_nullable_to_non_nullable
as int?,statWillpower: freezed == statWillpower ? _self.statWillpower : statWillpower // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of PublishHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PublishHabitUnitDataDtoCopyWith<$Res> get habitUnit {
  
  return $PublishHabitUnitDataDtoCopyWith<$Res>(_self.habitUnit, (value) {
    return _then(_self.copyWith(habitUnit: value));
  });
}/// Create a copy of PublishHabitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PublishHabitIntervalDataDtoCopyWith<$Res> get habitInterval {
  
  return $PublishHabitIntervalDataDtoCopyWith<$Res>(_self.habitInterval, (value) {
    return _then(_self.copyWith(habitInterval: value));
  });
}
}


/// @nodoc
mixin _$PublishHabitUnitDataDto {

 String get id; String get name; UnitType get unitType; bool get isGlobal;
/// Create a copy of PublishHabitUnitDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublishHabitUnitDataDtoCopyWith<PublishHabitUnitDataDto> get copyWith => _$PublishHabitUnitDataDtoCopyWithImpl<PublishHabitUnitDataDto>(this as PublishHabitUnitDataDto, _$identity);

  /// Serializes this PublishHabitUnitDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishHabitUnitDataDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitType, unitType) || other.unitType == unitType)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitType,isGlobal);

@override
String toString() {
  return 'PublishHabitUnitDataDto(id: $id, name: $name, unitType: $unitType, isGlobal: $isGlobal)';
}


}

/// @nodoc
abstract mixin class $PublishHabitUnitDataDtoCopyWith<$Res>  {
  factory $PublishHabitUnitDataDtoCopyWith(PublishHabitUnitDataDto value, $Res Function(PublishHabitUnitDataDto) _then) = _$PublishHabitUnitDataDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, UnitType unitType, bool isGlobal
});




}
/// @nodoc
class _$PublishHabitUnitDataDtoCopyWithImpl<$Res>
    implements $PublishHabitUnitDataDtoCopyWith<$Res> {
  _$PublishHabitUnitDataDtoCopyWithImpl(this._self, this._then);

  final PublishHabitUnitDataDto _self;
  final $Res Function(PublishHabitUnitDataDto) _then;

/// Create a copy of PublishHabitUnitDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unitType = null,Object? isGlobal = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitType: null == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as UnitType,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PublishHabitUnitDataDto].
extension PublishHabitUnitDataDtoPatterns on PublishHabitUnitDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublishHabitUnitDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublishHabitUnitDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublishHabitUnitDataDto value)  $default,){
final _that = this;
switch (_that) {
case _PublishHabitUnitDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublishHabitUnitDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _PublishHabitUnitDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  UnitType unitType,  bool isGlobal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublishHabitUnitDataDto() when $default != null:
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  UnitType unitType,  bool isGlobal)  $default,) {final _that = this;
switch (_that) {
case _PublishHabitUnitDataDto():
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  UnitType unitType,  bool isGlobal)?  $default,) {final _that = this;
switch (_that) {
case _PublishHabitUnitDataDto() when $default != null:
return $default(_that.id,_that.name,_that.unitType,_that.isGlobal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PublishHabitUnitDataDto implements PublishHabitUnitDataDto {
  const _PublishHabitUnitDataDto({required this.id, required this.name, required this.unitType, required this.isGlobal});
  factory _PublishHabitUnitDataDto.fromJson(Map<String, dynamic> json) => _$PublishHabitUnitDataDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  UnitType unitType;
@override final  bool isGlobal;

/// Create a copy of PublishHabitUnitDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublishHabitUnitDataDtoCopyWith<_PublishHabitUnitDataDto> get copyWith => __$PublishHabitUnitDataDtoCopyWithImpl<_PublishHabitUnitDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublishHabitUnitDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishHabitUnitDataDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitType, unitType) || other.unitType == unitType)&&(identical(other.isGlobal, isGlobal) || other.isGlobal == isGlobal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitType,isGlobal);

@override
String toString() {
  return 'PublishHabitUnitDataDto(id: $id, name: $name, unitType: $unitType, isGlobal: $isGlobal)';
}


}

/// @nodoc
abstract mixin class _$PublishHabitUnitDataDtoCopyWith<$Res> implements $PublishHabitUnitDataDtoCopyWith<$Res> {
  factory _$PublishHabitUnitDataDtoCopyWith(_PublishHabitUnitDataDto value, $Res Function(_PublishHabitUnitDataDto) _then) = __$PublishHabitUnitDataDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, UnitType unitType, bool isGlobal
});




}
/// @nodoc
class __$PublishHabitUnitDataDtoCopyWithImpl<$Res>
    implements _$PublishHabitUnitDataDtoCopyWith<$Res> {
  __$PublishHabitUnitDataDtoCopyWithImpl(this._self, this._then);

  final _PublishHabitUnitDataDto _self;
  final $Res Function(_PublishHabitUnitDataDto) _then;

/// Create a copy of PublishHabitUnitDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unitType = null,Object? isGlobal = null,}) {
  return _then(_PublishHabitUnitDataDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitType: null == unitType ? _self.unitType : unitType // ignore: cast_nullable_to_non_nullable
as UnitType,isGlobal: null == isGlobal ? _self.isGlobal : isGlobal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PublishHabitIntervalDataDto {

 GoalIntervalType get goalIntervalType; ShowHabitIntervalType get showHabitIntervalType; String get showHabitOnDays; double get completionGoal; String get habitUnitId; String get goalUnitId;
/// Create a copy of PublishHabitIntervalDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublishHabitIntervalDataDtoCopyWith<PublishHabitIntervalDataDto> get copyWith => _$PublishHabitIntervalDataDtoCopyWithImpl<PublishHabitIntervalDataDto>(this as PublishHabitIntervalDataDto, _$identity);

  /// Serializes this PublishHabitIntervalDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishHabitIntervalDataDto&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal)&&(identical(other.habitUnitId, habitUnitId) || other.habitUnitId == habitUnitId)&&(identical(other.goalUnitId, goalUnitId) || other.goalUnitId == goalUnitId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goalIntervalType,showHabitIntervalType,showHabitOnDays,completionGoal,habitUnitId,goalUnitId);

@override
String toString() {
  return 'PublishHabitIntervalDataDto(goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, completionGoal: $completionGoal, habitUnitId: $habitUnitId, goalUnitId: $goalUnitId)';
}


}

/// @nodoc
abstract mixin class $PublishHabitIntervalDataDtoCopyWith<$Res>  {
  factory $PublishHabitIntervalDataDtoCopyWith(PublishHabitIntervalDataDto value, $Res Function(PublishHabitIntervalDataDto) _then) = _$PublishHabitIntervalDataDtoCopyWithImpl;
@useResult
$Res call({
 GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, double completionGoal, String habitUnitId, String goalUnitId
});




}
/// @nodoc
class _$PublishHabitIntervalDataDtoCopyWithImpl<$Res>
    implements $PublishHabitIntervalDataDtoCopyWith<$Res> {
  _$PublishHabitIntervalDataDtoCopyWithImpl(this._self, this._then);

  final PublishHabitIntervalDataDto _self;
  final $Res Function(PublishHabitIntervalDataDto) _then;

/// Create a copy of PublishHabitIntervalDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? completionGoal = null,Object? habitUnitId = null,Object? goalUnitId = null,}) {
  return _then(_self.copyWith(
goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,showHabitIntervalType: null == showHabitIntervalType ? _self.showHabitIntervalType : showHabitIntervalType // ignore: cast_nullable_to_non_nullable
as ShowHabitIntervalType,showHabitOnDays: null == showHabitOnDays ? _self.showHabitOnDays : showHabitOnDays // ignore: cast_nullable_to_non_nullable
as String,completionGoal: null == completionGoal ? _self.completionGoal : completionGoal // ignore: cast_nullable_to_non_nullable
as double,habitUnitId: null == habitUnitId ? _self.habitUnitId : habitUnitId // ignore: cast_nullable_to_non_nullable
as String,goalUnitId: null == goalUnitId ? _self.goalUnitId : goalUnitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PublishHabitIntervalDataDto].
extension PublishHabitIntervalDataDtoPatterns on PublishHabitIntervalDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublishHabitIntervalDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublishHabitIntervalDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublishHabitIntervalDataDto value)  $default,){
final _that = this;
switch (_that) {
case _PublishHabitIntervalDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublishHabitIntervalDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _PublishHabitIntervalDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal,  String habitUnitId,  String goalUnitId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublishHabitIntervalDataDto() when $default != null:
return $default(_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal,_that.habitUnitId,_that.goalUnitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal,  String habitUnitId,  String goalUnitId)  $default,) {final _that = this;
switch (_that) {
case _PublishHabitIntervalDataDto():
return $default(_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal,_that.habitUnitId,_that.goalUnitId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GoalIntervalType goalIntervalType,  ShowHabitIntervalType showHabitIntervalType,  String showHabitOnDays,  double completionGoal,  String habitUnitId,  String goalUnitId)?  $default,) {final _that = this;
switch (_that) {
case _PublishHabitIntervalDataDto() when $default != null:
return $default(_that.goalIntervalType,_that.showHabitIntervalType,_that.showHabitOnDays,_that.completionGoal,_that.habitUnitId,_that.goalUnitId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PublishHabitIntervalDataDto implements PublishHabitIntervalDataDto {
  const _PublishHabitIntervalDataDto({required this.goalIntervalType, required this.showHabitIntervalType, required this.showHabitOnDays, required this.completionGoal, required this.habitUnitId, required this.goalUnitId});
  factory _PublishHabitIntervalDataDto.fromJson(Map<String, dynamic> json) => _$PublishHabitIntervalDataDtoFromJson(json);

@override final  GoalIntervalType goalIntervalType;
@override final  ShowHabitIntervalType showHabitIntervalType;
@override final  String showHabitOnDays;
@override final  double completionGoal;
@override final  String habitUnitId;
@override final  String goalUnitId;

/// Create a copy of PublishHabitIntervalDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublishHabitIntervalDataDtoCopyWith<_PublishHabitIntervalDataDto> get copyWith => __$PublishHabitIntervalDataDtoCopyWithImpl<_PublishHabitIntervalDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublishHabitIntervalDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishHabitIntervalDataDto&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType)&&(identical(other.showHabitIntervalType, showHabitIntervalType) || other.showHabitIntervalType == showHabitIntervalType)&&(identical(other.showHabitOnDays, showHabitOnDays) || other.showHabitOnDays == showHabitOnDays)&&(identical(other.completionGoal, completionGoal) || other.completionGoal == completionGoal)&&(identical(other.habitUnitId, habitUnitId) || other.habitUnitId == habitUnitId)&&(identical(other.goalUnitId, goalUnitId) || other.goalUnitId == goalUnitId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goalIntervalType,showHabitIntervalType,showHabitOnDays,completionGoal,habitUnitId,goalUnitId);

@override
String toString() {
  return 'PublishHabitIntervalDataDto(goalIntervalType: $goalIntervalType, showHabitIntervalType: $showHabitIntervalType, showHabitOnDays: $showHabitOnDays, completionGoal: $completionGoal, habitUnitId: $habitUnitId, goalUnitId: $goalUnitId)';
}


}

/// @nodoc
abstract mixin class _$PublishHabitIntervalDataDtoCopyWith<$Res> implements $PublishHabitIntervalDataDtoCopyWith<$Res> {
  factory _$PublishHabitIntervalDataDtoCopyWith(_PublishHabitIntervalDataDto value, $Res Function(_PublishHabitIntervalDataDto) _then) = __$PublishHabitIntervalDataDtoCopyWithImpl;
@override @useResult
$Res call({
 GoalIntervalType goalIntervalType, ShowHabitIntervalType showHabitIntervalType, String showHabitOnDays, double completionGoal, String habitUnitId, String goalUnitId
});




}
/// @nodoc
class __$PublishHabitIntervalDataDtoCopyWithImpl<$Res>
    implements _$PublishHabitIntervalDataDtoCopyWith<$Res> {
  __$PublishHabitIntervalDataDtoCopyWithImpl(this._self, this._then);

  final _PublishHabitIntervalDataDto _self;
  final $Res Function(_PublishHabitIntervalDataDto) _then;

/// Create a copy of PublishHabitIntervalDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goalIntervalType = null,Object? showHabitIntervalType = null,Object? showHabitOnDays = null,Object? completionGoal = null,Object? habitUnitId = null,Object? goalUnitId = null,}) {
  return _then(_PublishHabitIntervalDataDto(
goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,showHabitIntervalType: null == showHabitIntervalType ? _self.showHabitIntervalType : showHabitIntervalType // ignore: cast_nullable_to_non_nullable
as ShowHabitIntervalType,showHabitOnDays: null == showHabitOnDays ? _self.showHabitOnDays : showHabitOnDays // ignore: cast_nullable_to_non_nullable
as String,completionGoal: null == completionGoal ? _self.completionGoal : completionGoal // ignore: cast_nullable_to_non_nullable
as double,habitUnitId: null == habitUnitId ? _self.habitUnitId : habitUnitId // ignore: cast_nullable_to_non_nullable
as String,goalUnitId: null == goalUnitId ? _self.goalUnitId : goalUnitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
