// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitStatus {

 String get habitId; DateTime get date; HabitCompletionStatus get status; double get currentCompletionsInInterval; int get currentStreak;
/// Create a copy of HabitStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitStatusCopyWith<HabitStatus> get copyWith => _$HabitStatusCopyWithImpl<HabitStatus>(this as HabitStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitStatus&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status)&&(identical(other.currentCompletionsInInterval, currentCompletionsInInterval) || other.currentCompletionsInInterval == currentCompletionsInInterval)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak));
}


@override
int get hashCode => Object.hash(runtimeType,habitId,date,status,currentCompletionsInInterval,currentStreak);

@override
String toString() {
  return 'HabitStatus(habitId: $habitId, date: $date, status: $status, currentCompletionsInInterval: $currentCompletionsInInterval, currentStreak: $currentStreak)';
}


}

/// @nodoc
abstract mixin class $HabitStatusCopyWith<$Res>  {
  factory $HabitStatusCopyWith(HabitStatus value, $Res Function(HabitStatus) _then) = _$HabitStatusCopyWithImpl;
@useResult
$Res call({
 String habitId, DateTime date, HabitCompletionStatus status, double currentCompletionsInInterval, int currentStreak
});




}
/// @nodoc
class _$HabitStatusCopyWithImpl<$Res>
    implements $HabitStatusCopyWith<$Res> {
  _$HabitStatusCopyWithImpl(this._self, this._then);

  final HabitStatus _self;
  final $Res Function(HabitStatus) _then;

/// Create a copy of HabitStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitId = null,Object? date = null,Object? status = null,Object? currentCompletionsInInterval = null,Object? currentStreak = null,}) {
  return _then(_self.copyWith(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitCompletionStatus,currentCompletionsInInterval: null == currentCompletionsInInterval ? _self.currentCompletionsInInterval : currentCompletionsInInterval // ignore: cast_nullable_to_non_nullable
as double,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitStatus].
extension HabitStatusPatterns on HabitStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitStatus value)  $default,){
final _that = this;
switch (_that) {
case _HabitStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitStatus value)?  $default,){
final _that = this;
switch (_that) {
case _HabitStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String habitId,  DateTime date,  HabitCompletionStatus status,  double currentCompletionsInInterval,  int currentStreak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitStatus() when $default != null:
return $default(_that.habitId,_that.date,_that.status,_that.currentCompletionsInInterval,_that.currentStreak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String habitId,  DateTime date,  HabitCompletionStatus status,  double currentCompletionsInInterval,  int currentStreak)  $default,) {final _that = this;
switch (_that) {
case _HabitStatus():
return $default(_that.habitId,_that.date,_that.status,_that.currentCompletionsInInterval,_that.currentStreak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String habitId,  DateTime date,  HabitCompletionStatus status,  double currentCompletionsInInterval,  int currentStreak)?  $default,) {final _that = this;
switch (_that) {
case _HabitStatus() when $default != null:
return $default(_that.habitId,_that.date,_that.status,_that.currentCompletionsInInterval,_that.currentStreak);case _:
  return null;

}
}

}

/// @nodoc


class _HabitStatus implements HabitStatus {
   _HabitStatus({required this.habitId, required this.date, required this.status, required this.currentCompletionsInInterval, required this.currentStreak});
  

@override final  String habitId;
@override final  DateTime date;
@override final  HabitCompletionStatus status;
@override final  double currentCompletionsInInterval;
@override final  int currentStreak;

/// Create a copy of HabitStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitStatusCopyWith<_HabitStatus> get copyWith => __$HabitStatusCopyWithImpl<_HabitStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitStatus&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status)&&(identical(other.currentCompletionsInInterval, currentCompletionsInInterval) || other.currentCompletionsInInterval == currentCompletionsInInterval)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak));
}


@override
int get hashCode => Object.hash(runtimeType,habitId,date,status,currentCompletionsInInterval,currentStreak);

@override
String toString() {
  return 'HabitStatus(habitId: $habitId, date: $date, status: $status, currentCompletionsInInterval: $currentCompletionsInInterval, currentStreak: $currentStreak)';
}


}

/// @nodoc
abstract mixin class _$HabitStatusCopyWith<$Res> implements $HabitStatusCopyWith<$Res> {
  factory _$HabitStatusCopyWith(_HabitStatus value, $Res Function(_HabitStatus) _then) = __$HabitStatusCopyWithImpl;
@override @useResult
$Res call({
 String habitId, DateTime date, HabitCompletionStatus status, double currentCompletionsInInterval, int currentStreak
});




}
/// @nodoc
class __$HabitStatusCopyWithImpl<$Res>
    implements _$HabitStatusCopyWith<$Res> {
  __$HabitStatusCopyWithImpl(this._self, this._then);

  final _HabitStatus _self;
  final $Res Function(_HabitStatus) _then;

/// Create a copy of HabitStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitId = null,Object? date = null,Object? status = null,Object? currentCompletionsInInterval = null,Object? currentStreak = null,}) {
  return _then(_HabitStatus(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitCompletionStatus,currentCompletionsInInterval: null == currentCompletionsInInterval ? _self.currentCompletionsInInterval : currentCompletionsInInterval // ignore: cast_nullable_to_non_nullable
as double,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
