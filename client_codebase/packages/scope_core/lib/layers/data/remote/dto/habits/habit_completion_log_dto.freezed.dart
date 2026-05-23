// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_completion_log_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitCompletionLogDto {

 String get id; String get habitId; String get unitId; String get intervalId; double get logValue; int get gainedExperience; int get logPrice; DateTime get logTime; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; bool get wonTimerBattle; int? get gainedStrength; int? get gainedIntelligence; int? get gainedSocial; int? get gainedVitality; int? get gainedClarity; int? get gainedCharisma; int? get gainedWillpower; String? get logNote;
/// Create a copy of HabitCompletionLogDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCompletionLogDtoCopyWith<HabitCompletionLogDto> get copyWith => _$HabitCompletionLogDtoCopyWithImpl<HabitCompletionLogDto>(this as HabitCompletionLogDto, _$identity);

  /// Serializes this HabitCompletionLogDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCompletionLogDto&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.intervalId, intervalId) || other.intervalId == intervalId)&&(identical(other.logValue, logValue) || other.logValue == logValue)&&(identical(other.gainedExperience, gainedExperience) || other.gainedExperience == gainedExperience)&&(identical(other.logPrice, logPrice) || other.logPrice == logPrice)&&(identical(other.logTime, logTime) || other.logTime == logTime)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.wonTimerBattle, wonTimerBattle) || other.wonTimerBattle == wonTimerBattle)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower)&&(identical(other.logNote, logNote) || other.logNote == logNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,habitId,unitId,intervalId,logValue,gainedExperience,logPrice,logTime,createdAt,updatedAt,isDeleted,wonTimerBattle,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower,logNote]);

@override
String toString() {
  return 'HabitCompletionLogDto(id: $id, habitId: $habitId, unitId: $unitId, intervalId: $intervalId, logValue: $logValue, gainedExperience: $gainedExperience, logPrice: $logPrice, logTime: $logTime, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, wonTimerBattle: $wonTimerBattle, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower, logNote: $logNote)';
}


}

/// @nodoc
abstract mixin class $HabitCompletionLogDtoCopyWith<$Res>  {
  factory $HabitCompletionLogDtoCopyWith(HabitCompletionLogDto value, $Res Function(HabitCompletionLogDto) _then) = _$HabitCompletionLogDtoCopyWithImpl;
@useResult
$Res call({
 String id, String habitId, String unitId, String intervalId, double logValue, int gainedExperience, int logPrice, DateTime logTime, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool wonTimerBattle, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower, String? logNote
});




}
/// @nodoc
class _$HabitCompletionLogDtoCopyWithImpl<$Res>
    implements $HabitCompletionLogDtoCopyWith<$Res> {
  _$HabitCompletionLogDtoCopyWithImpl(this._self, this._then);

  final HabitCompletionLogDto _self;
  final $Res Function(HabitCompletionLogDto) _then;

/// Create a copy of HabitCompletionLogDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? habitId = null,Object? unitId = null,Object? intervalId = null,Object? logValue = null,Object? gainedExperience = null,Object? logPrice = null,Object? logTime = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? wonTimerBattle = null,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,Object? logNote = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,intervalId: null == intervalId ? _self.intervalId : intervalId // ignore: cast_nullable_to_non_nullable
as String,logValue: null == logValue ? _self.logValue : logValue // ignore: cast_nullable_to_non_nullable
as double,gainedExperience: null == gainedExperience ? _self.gainedExperience : gainedExperience // ignore: cast_nullable_to_non_nullable
as int,logPrice: null == logPrice ? _self.logPrice : logPrice // ignore: cast_nullable_to_non_nullable
as int,logTime: null == logTime ? _self.logTime : logTime // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,wonTimerBattle: null == wonTimerBattle ? _self.wonTimerBattle : wonTimerBattle // ignore: cast_nullable_to_non_nullable
as bool,gainedStrength: freezed == gainedStrength ? _self.gainedStrength : gainedStrength // ignore: cast_nullable_to_non_nullable
as int?,gainedIntelligence: freezed == gainedIntelligence ? _self.gainedIntelligence : gainedIntelligence // ignore: cast_nullable_to_non_nullable
as int?,gainedSocial: freezed == gainedSocial ? _self.gainedSocial : gainedSocial // ignore: cast_nullable_to_non_nullable
as int?,gainedVitality: freezed == gainedVitality ? _self.gainedVitality : gainedVitality // ignore: cast_nullable_to_non_nullable
as int?,gainedClarity: freezed == gainedClarity ? _self.gainedClarity : gainedClarity // ignore: cast_nullable_to_non_nullable
as int?,gainedCharisma: freezed == gainedCharisma ? _self.gainedCharisma : gainedCharisma // ignore: cast_nullable_to_non_nullable
as int?,gainedWillpower: freezed == gainedWillpower ? _self.gainedWillpower : gainedWillpower // ignore: cast_nullable_to_non_nullable
as int?,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitCompletionLogDto].
extension HabitCompletionLogDtoPatterns on HabitCompletionLogDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitCompletionLogDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitCompletionLogDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitCompletionLogDto value)  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionLogDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitCompletionLogDto value)?  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionLogDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String habitId,  String unitId,  String intervalId,  double logValue,  int gainedExperience,  int logPrice,  DateTime logTime,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool wonTimerBattle,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  String? logNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitCompletionLogDto() when $default != null:
return $default(_that.id,_that.habitId,_that.unitId,_that.intervalId,_that.logValue,_that.gainedExperience,_that.logPrice,_that.logTime,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.wonTimerBattle,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.logNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String habitId,  String unitId,  String intervalId,  double logValue,  int gainedExperience,  int logPrice,  DateTime logTime,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool wonTimerBattle,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  String? logNote)  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionLogDto():
return $default(_that.id,_that.habitId,_that.unitId,_that.intervalId,_that.logValue,_that.gainedExperience,_that.logPrice,_that.logTime,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.wonTimerBattle,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.logNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String habitId,  String unitId,  String intervalId,  double logValue,  int gainedExperience,  int logPrice,  DateTime logTime,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool wonTimerBattle,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  String? logNote)?  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionLogDto() when $default != null:
return $default(_that.id,_that.habitId,_that.unitId,_that.intervalId,_that.logValue,_that.gainedExperience,_that.logPrice,_that.logTime,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.wonTimerBattle,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.logNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitCompletionLogDto implements HabitCompletionLogDto {
  const _HabitCompletionLogDto({required this.id, required this.habitId, required this.unitId, required this.intervalId, required this.logValue, required this.gainedExperience, required this.logPrice, required this.logTime, required this.createdAt, required this.updatedAt, required this.isDeleted, this.wonTimerBattle = false, this.gainedStrength, this.gainedIntelligence, this.gainedSocial, this.gainedVitality, this.gainedClarity, this.gainedCharisma, this.gainedWillpower, this.logNote});
  factory _HabitCompletionLogDto.fromJson(Map<String, dynamic> json) => _$HabitCompletionLogDtoFromJson(json);

@override final  String id;
@override final  String habitId;
@override final  String unitId;
@override final  String intervalId;
@override final  double logValue;
@override final  int gainedExperience;
@override final  int logPrice;
@override final  DateTime logTime;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override@JsonKey() final  bool wonTimerBattle;
@override final  int? gainedStrength;
@override final  int? gainedIntelligence;
@override final  int? gainedSocial;
@override final  int? gainedVitality;
@override final  int? gainedClarity;
@override final  int? gainedCharisma;
@override final  int? gainedWillpower;
@override final  String? logNote;

/// Create a copy of HabitCompletionLogDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCompletionLogDtoCopyWith<_HabitCompletionLogDto> get copyWith => __$HabitCompletionLogDtoCopyWithImpl<_HabitCompletionLogDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitCompletionLogDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitCompletionLogDto&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.intervalId, intervalId) || other.intervalId == intervalId)&&(identical(other.logValue, logValue) || other.logValue == logValue)&&(identical(other.gainedExperience, gainedExperience) || other.gainedExperience == gainedExperience)&&(identical(other.logPrice, logPrice) || other.logPrice == logPrice)&&(identical(other.logTime, logTime) || other.logTime == logTime)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.wonTimerBattle, wonTimerBattle) || other.wonTimerBattle == wonTimerBattle)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower)&&(identical(other.logNote, logNote) || other.logNote == logNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,habitId,unitId,intervalId,logValue,gainedExperience,logPrice,logTime,createdAt,updatedAt,isDeleted,wonTimerBattle,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower,logNote]);

@override
String toString() {
  return 'HabitCompletionLogDto(id: $id, habitId: $habitId, unitId: $unitId, intervalId: $intervalId, logValue: $logValue, gainedExperience: $gainedExperience, logPrice: $logPrice, logTime: $logTime, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, wonTimerBattle: $wonTimerBattle, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower, logNote: $logNote)';
}


}

/// @nodoc
abstract mixin class _$HabitCompletionLogDtoCopyWith<$Res> implements $HabitCompletionLogDtoCopyWith<$Res> {
  factory _$HabitCompletionLogDtoCopyWith(_HabitCompletionLogDto value, $Res Function(_HabitCompletionLogDto) _then) = __$HabitCompletionLogDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String habitId, String unitId, String intervalId, double logValue, int gainedExperience, int logPrice, DateTime logTime, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool wonTimerBattle, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower, String? logNote
});




}
/// @nodoc
class __$HabitCompletionLogDtoCopyWithImpl<$Res>
    implements _$HabitCompletionLogDtoCopyWith<$Res> {
  __$HabitCompletionLogDtoCopyWithImpl(this._self, this._then);

  final _HabitCompletionLogDto _self;
  final $Res Function(_HabitCompletionLogDto) _then;

/// Create a copy of HabitCompletionLogDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? habitId = null,Object? unitId = null,Object? intervalId = null,Object? logValue = null,Object? gainedExperience = null,Object? logPrice = null,Object? logTime = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? wonTimerBattle = null,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,Object? logNote = freezed,}) {
  return _then(_HabitCompletionLogDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,intervalId: null == intervalId ? _self.intervalId : intervalId // ignore: cast_nullable_to_non_nullable
as String,logValue: null == logValue ? _self.logValue : logValue // ignore: cast_nullable_to_non_nullable
as double,gainedExperience: null == gainedExperience ? _self.gainedExperience : gainedExperience // ignore: cast_nullable_to_non_nullable
as int,logPrice: null == logPrice ? _self.logPrice : logPrice // ignore: cast_nullable_to_non_nullable
as int,logTime: null == logTime ? _self.logTime : logTime // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,wonTimerBattle: null == wonTimerBattle ? _self.wonTimerBattle : wonTimerBattle // ignore: cast_nullable_to_non_nullable
as bool,gainedStrength: freezed == gainedStrength ? _self.gainedStrength : gainedStrength // ignore: cast_nullable_to_non_nullable
as int?,gainedIntelligence: freezed == gainedIntelligence ? _self.gainedIntelligence : gainedIntelligence // ignore: cast_nullable_to_non_nullable
as int?,gainedSocial: freezed == gainedSocial ? _self.gainedSocial : gainedSocial // ignore: cast_nullable_to_non_nullable
as int?,gainedVitality: freezed == gainedVitality ? _self.gainedVitality : gainedVitality // ignore: cast_nullable_to_non_nullable
as int?,gainedClarity: freezed == gainedClarity ? _self.gainedClarity : gainedClarity // ignore: cast_nullable_to_non_nullable
as int?,gainedCharisma: freezed == gainedCharisma ? _self.gainedCharisma : gainedCharisma // ignore: cast_nullable_to_non_nullable
as int?,gainedWillpower: freezed == gainedWillpower ? _self.gainedWillpower : gainedWillpower // ignore: cast_nullable_to_non_nullable
as int?,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
