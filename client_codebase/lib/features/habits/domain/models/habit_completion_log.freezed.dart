// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_completion_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitCompletionLog {

 DateTime get createdAt; DateTime get updatedAtUtc; DateTime get logTime; String get id; String get habitId; String get unitId; String get intervalId; double get logValue; int get gainedExperience; int get logPrice; bool get isDeleted; bool get wonTimerBattle; int? get gainedStrength; int? get gainedIntelligence; int? get gainedSocial; int? get gainedVitality; int? get gainedClarity; int? get gainedCharisma; int? get gainedWillpower; String? get logNote;
/// Create a copy of HabitCompletionLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCompletionLogCopyWith<HabitCompletionLog> get copyWith => _$HabitCompletionLogCopyWithImpl<HabitCompletionLog>(this as HabitCompletionLog, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCompletionLog&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.logTime, logTime) || other.logTime == logTime)&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.intervalId, intervalId) || other.intervalId == intervalId)&&(identical(other.logValue, logValue) || other.logValue == logValue)&&(identical(other.gainedExperience, gainedExperience) || other.gainedExperience == gainedExperience)&&(identical(other.logPrice, logPrice) || other.logPrice == logPrice)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.wonTimerBattle, wonTimerBattle) || other.wonTimerBattle == wonTimerBattle)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower)&&(identical(other.logNote, logNote) || other.logNote == logNote));
}


@override
int get hashCode => Object.hashAll([runtimeType,createdAt,updatedAtUtc,logTime,id,habitId,unitId,intervalId,logValue,gainedExperience,logPrice,isDeleted,wonTimerBattle,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower,logNote]);

@override
String toString() {
  return 'HabitCompletionLog(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, logTime: $logTime, id: $id, habitId: $habitId, unitId: $unitId, intervalId: $intervalId, logValue: $logValue, gainedExperience: $gainedExperience, logPrice: $logPrice, isDeleted: $isDeleted, wonTimerBattle: $wonTimerBattle, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower, logNote: $logNote)';
}


}

/// @nodoc
abstract mixin class $HabitCompletionLogCopyWith<$Res>  {
  factory $HabitCompletionLogCopyWith(HabitCompletionLog value, $Res Function(HabitCompletionLog) _then) = _$HabitCompletionLogCopyWithImpl;
@useResult
$Res call({
 String id, String habitId, String unitId, String intervalId, double logValue, int gainedExperience, int logPrice, bool isDeleted, bool wonTimerBattle, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower, String? logNote, DateTime? createdAt, DateTime? updatedAtUtc, DateTime? logTime
});




}
/// @nodoc
class _$HabitCompletionLogCopyWithImpl<$Res>
    implements $HabitCompletionLogCopyWith<$Res> {
  _$HabitCompletionLogCopyWithImpl(this._self, this._then);

  final HabitCompletionLog _self;
  final $Res Function(HabitCompletionLog) _then;

/// Create a copy of HabitCompletionLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? habitId = null,Object? unitId = null,Object? intervalId = null,Object? logValue = null,Object? gainedExperience = null,Object? logPrice = null,Object? isDeleted = null,Object? wonTimerBattle = null,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,Object? logNote = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,Object? logTime = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,intervalId: null == intervalId ? _self.intervalId : intervalId // ignore: cast_nullable_to_non_nullable
as String,logValue: null == logValue ? _self.logValue : logValue // ignore: cast_nullable_to_non_nullable
as double,gainedExperience: null == gainedExperience ? _self.gainedExperience : gainedExperience // ignore: cast_nullable_to_non_nullable
as int,logPrice: null == logPrice ? _self.logPrice : logPrice // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,wonTimerBattle: null == wonTimerBattle ? _self.wonTimerBattle : wonTimerBattle // ignore: cast_nullable_to_non_nullable
as bool,gainedStrength: freezed == gainedStrength ? _self.gainedStrength : gainedStrength // ignore: cast_nullable_to_non_nullable
as int?,gainedIntelligence: freezed == gainedIntelligence ? _self.gainedIntelligence : gainedIntelligence // ignore: cast_nullable_to_non_nullable
as int?,gainedSocial: freezed == gainedSocial ? _self.gainedSocial : gainedSocial // ignore: cast_nullable_to_non_nullable
as int?,gainedVitality: freezed == gainedVitality ? _self.gainedVitality : gainedVitality // ignore: cast_nullable_to_non_nullable
as int?,gainedClarity: freezed == gainedClarity ? _self.gainedClarity : gainedClarity // ignore: cast_nullable_to_non_nullable
as int?,gainedCharisma: freezed == gainedCharisma ? _self.gainedCharisma : gainedCharisma // ignore: cast_nullable_to_non_nullable
as int?,gainedWillpower: freezed == gainedWillpower ? _self.gainedWillpower : gainedWillpower // ignore: cast_nullable_to_non_nullable
as int?,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,logTime: freezed == logTime ? _self.logTime! : logTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitCompletionLog].
extension HabitCompletionLogPatterns on HabitCompletionLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitCompletionLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitCompletionLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitCompletionLog value)  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitCompletionLog value)?  $default,){
final _that = this;
switch (_that) {
case _HabitCompletionLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String habitId,  String unitId,  String intervalId,  double logValue,  int gainedExperience,  int logPrice,  bool isDeleted,  bool wonTimerBattle,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  String? logNote,  DateTime? createdAt,  DateTime? updatedAtUtc,  DateTime? logTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitCompletionLog() when $default != null:
return $default(_that.id,_that.habitId,_that.unitId,_that.intervalId,_that.logValue,_that.gainedExperience,_that.logPrice,_that.isDeleted,_that.wonTimerBattle,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.logNote,_that.createdAt,_that.updatedAtUtc,_that.logTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String habitId,  String unitId,  String intervalId,  double logValue,  int gainedExperience,  int logPrice,  bool isDeleted,  bool wonTimerBattle,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  String? logNote,  DateTime? createdAt,  DateTime? updatedAtUtc,  DateTime? logTime)  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionLog():
return $default(_that.id,_that.habitId,_that.unitId,_that.intervalId,_that.logValue,_that.gainedExperience,_that.logPrice,_that.isDeleted,_that.wonTimerBattle,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.logNote,_that.createdAt,_that.updatedAtUtc,_that.logTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String habitId,  String unitId,  String intervalId,  double logValue,  int gainedExperience,  int logPrice,  bool isDeleted,  bool wonTimerBattle,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  String? logNote,  DateTime? createdAt,  DateTime? updatedAtUtc,  DateTime? logTime)?  $default,) {final _that = this;
switch (_that) {
case _HabitCompletionLog() when $default != null:
return $default(_that.id,_that.habitId,_that.unitId,_that.intervalId,_that.logValue,_that.gainedExperience,_that.logPrice,_that.isDeleted,_that.wonTimerBattle,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.logNote,_that.createdAt,_that.updatedAtUtc,_that.logTime);case _:
  return null;

}
}

}

/// @nodoc


class _HabitCompletionLog extends HabitCompletionLog {
   _HabitCompletionLog({required this.id, required this.habitId, required this.unitId, required this.intervalId, required this.logValue, required this.gainedExperience, required this.logPrice, required this.isDeleted, this.wonTimerBattle = false, this.gainedStrength, this.gainedIntelligence, this.gainedSocial, this.gainedVitality, this.gainedClarity, this.gainedCharisma, this.gainedWillpower, this.logNote, final  DateTime? createdAt, final  DateTime? updatedAtUtc, final  DateTime? logTime}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc, logTime: logTime);
  

@override final  String id;
@override final  String habitId;
@override final  String unitId;
@override final  String intervalId;
@override final  double logValue;
@override final  int gainedExperience;
@override final  int logPrice;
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

/// Create a copy of HabitCompletionLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCompletionLogCopyWith<_HabitCompletionLog> get copyWith => __$HabitCompletionLogCopyWithImpl<_HabitCompletionLog>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitCompletionLog&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.intervalId, intervalId) || other.intervalId == intervalId)&&(identical(other.logValue, logValue) || other.logValue == logValue)&&(identical(other.gainedExperience, gainedExperience) || other.gainedExperience == gainedExperience)&&(identical(other.logPrice, logPrice) || other.logPrice == logPrice)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.wonTimerBattle, wonTimerBattle) || other.wonTimerBattle == wonTimerBattle)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower)&&(identical(other.logNote, logNote) || other.logNote == logNote)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.logTime, logTime) || other.logTime == logTime));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,habitId,unitId,intervalId,logValue,gainedExperience,logPrice,isDeleted,wonTimerBattle,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower,logNote,createdAt,updatedAtUtc,logTime]);

@override
String toString() {
  return 'HabitCompletionLog(id: $id, habitId: $habitId, unitId: $unitId, intervalId: $intervalId, logValue: $logValue, gainedExperience: $gainedExperience, logPrice: $logPrice, isDeleted: $isDeleted, wonTimerBattle: $wonTimerBattle, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower, logNote: $logNote, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, logTime: $logTime)';
}


}

/// @nodoc
abstract mixin class _$HabitCompletionLogCopyWith<$Res> implements $HabitCompletionLogCopyWith<$Res> {
  factory _$HabitCompletionLogCopyWith(_HabitCompletionLog value, $Res Function(_HabitCompletionLog) _then) = __$HabitCompletionLogCopyWithImpl;
@override @useResult
$Res call({
 String id, String habitId, String unitId, String intervalId, double logValue, int gainedExperience, int logPrice, bool isDeleted, bool wonTimerBattle, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower, String? logNote, DateTime? createdAt, DateTime? updatedAtUtc, DateTime? logTime
});




}
/// @nodoc
class __$HabitCompletionLogCopyWithImpl<$Res>
    implements _$HabitCompletionLogCopyWith<$Res> {
  __$HabitCompletionLogCopyWithImpl(this._self, this._then);

  final _HabitCompletionLog _self;
  final $Res Function(_HabitCompletionLog) _then;

/// Create a copy of HabitCompletionLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? habitId = null,Object? unitId = null,Object? intervalId = null,Object? logValue = null,Object? gainedExperience = null,Object? logPrice = null,Object? isDeleted = null,Object? wonTimerBattle = null,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,Object? logNote = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,Object? logTime = freezed,}) {
  return _then(_HabitCompletionLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,intervalId: null == intervalId ? _self.intervalId : intervalId // ignore: cast_nullable_to_non_nullable
as String,logValue: null == logValue ? _self.logValue : logValue // ignore: cast_nullable_to_non_nullable
as double,gainedExperience: null == gainedExperience ? _self.gainedExperience : gainedExperience // ignore: cast_nullable_to_non_nullable
as int,logPrice: null == logPrice ? _self.logPrice : logPrice // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,wonTimerBattle: null == wonTimerBattle ? _self.wonTimerBattle : wonTimerBattle // ignore: cast_nullable_to_non_nullable
as bool,gainedStrength: freezed == gainedStrength ? _self.gainedStrength : gainedStrength // ignore: cast_nullable_to_non_nullable
as int?,gainedIntelligence: freezed == gainedIntelligence ? _self.gainedIntelligence : gainedIntelligence // ignore: cast_nullable_to_non_nullable
as int?,gainedSocial: freezed == gainedSocial ? _self.gainedSocial : gainedSocial // ignore: cast_nullable_to_non_nullable
as int?,gainedVitality: freezed == gainedVitality ? _self.gainedVitality : gainedVitality // ignore: cast_nullable_to_non_nullable
as int?,gainedClarity: freezed == gainedClarity ? _self.gainedClarity : gainedClarity // ignore: cast_nullable_to_non_nullable
as int?,gainedCharisma: freezed == gainedCharisma ? _self.gainedCharisma : gainedCharisma // ignore: cast_nullable_to_non_nullable
as int?,gainedWillpower: freezed == gainedWillpower ? _self.gainedWillpower : gainedWillpower // ignore: cast_nullable_to_non_nullable
as int?,logNote: freezed == logNote ? _self.logNote : logNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,logTime: freezed == logTime ? _self.logTime : logTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
