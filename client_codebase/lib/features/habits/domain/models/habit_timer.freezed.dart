// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_timer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitTimer {

 String get habitId;
/// Create a copy of HabitTimer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitTimerCopyWith<HabitTimer> get copyWith => _$HabitTimerCopyWithImpl<HabitTimer>(this as HabitTimer, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTimer&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitTimer(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class $HabitTimerCopyWith<$Res>  {
  factory $HabitTimerCopyWith(HabitTimer value, $Res Function(HabitTimer) _then) = _$HabitTimerCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class _$HabitTimerCopyWithImpl<$Res>
    implements $HabitTimerCopyWith<$Res> {
  _$HabitTimerCopyWithImpl(this._self, this._then);

  final HabitTimer _self;
  final $Res Function(HabitTimer) _then;

/// Create a copy of HabitTimer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitId = null,}) {
  return _then(_self.copyWith(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitTimer].
extension HabitTimerPatterns on HabitTimer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StopwatchHabitTimer value)?  stopwatch,TResult Function( CountdownHabitTimer value)?  countdown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StopwatchHabitTimer() when stopwatch != null:
return stopwatch(_that);case CountdownHabitTimer() when countdown != null:
return countdown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StopwatchHabitTimer value)  stopwatch,required TResult Function( CountdownHabitTimer value)  countdown,}){
final _that = this;
switch (_that) {
case StopwatchHabitTimer():
return stopwatch(_that);case CountdownHabitTimer():
return countdown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StopwatchHabitTimer value)?  stopwatch,TResult? Function( CountdownHabitTimer value)?  countdown,}){
final _that = this;
switch (_that) {
case StopwatchHabitTimer() when stopwatch != null:
return stopwatch(_that);case CountdownHabitTimer() when countdown != null:
return countdown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String habitId,  DateTime? runningSinceUtc,  Duration accumulated)?  stopwatch,TResult Function( String habitId,  DateTime startedAtUtc,  Duration duration,  int notificationId)?  countdown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StopwatchHabitTimer() when stopwatch != null:
return stopwatch(_that.habitId,_that.runningSinceUtc,_that.accumulated);case CountdownHabitTimer() when countdown != null:
return countdown(_that.habitId,_that.startedAtUtc,_that.duration,_that.notificationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String habitId,  DateTime? runningSinceUtc,  Duration accumulated)  stopwatch,required TResult Function( String habitId,  DateTime startedAtUtc,  Duration duration,  int notificationId)  countdown,}) {final _that = this;
switch (_that) {
case StopwatchHabitTimer():
return stopwatch(_that.habitId,_that.runningSinceUtc,_that.accumulated);case CountdownHabitTimer():
return countdown(_that.habitId,_that.startedAtUtc,_that.duration,_that.notificationId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String habitId,  DateTime? runningSinceUtc,  Duration accumulated)?  stopwatch,TResult? Function( String habitId,  DateTime startedAtUtc,  Duration duration,  int notificationId)?  countdown,}) {final _that = this;
switch (_that) {
case StopwatchHabitTimer() when stopwatch != null:
return stopwatch(_that.habitId,_that.runningSinceUtc,_that.accumulated);case CountdownHabitTimer() when countdown != null:
return countdown(_that.habitId,_that.startedAtUtc,_that.duration,_that.notificationId);case _:
  return null;

}
}

}

/// @nodoc


class StopwatchHabitTimer extends HabitTimer {
  const StopwatchHabitTimer({required this.habitId, required this.runningSinceUtc, this.accumulated = Duration.zero}): super._();
  

@override final  String habitId;
 final  DateTime? runningSinceUtc;
@JsonKey() final  Duration accumulated;

/// Create a copy of HabitTimer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StopwatchHabitTimerCopyWith<StopwatchHabitTimer> get copyWith => _$StopwatchHabitTimerCopyWithImpl<StopwatchHabitTimer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StopwatchHabitTimer&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.runningSinceUtc, runningSinceUtc) || other.runningSinceUtc == runningSinceUtc)&&(identical(other.accumulated, accumulated) || other.accumulated == accumulated));
}


@override
int get hashCode => Object.hash(runtimeType,habitId,runningSinceUtc,accumulated);

@override
String toString() {
  return 'HabitTimer.stopwatch(habitId: $habitId, runningSinceUtc: $runningSinceUtc, accumulated: $accumulated)';
}


}

/// @nodoc
abstract mixin class $StopwatchHabitTimerCopyWith<$Res> implements $HabitTimerCopyWith<$Res> {
  factory $StopwatchHabitTimerCopyWith(StopwatchHabitTimer value, $Res Function(StopwatchHabitTimer) _then) = _$StopwatchHabitTimerCopyWithImpl;
@override @useResult
$Res call({
 String habitId, DateTime? runningSinceUtc, Duration accumulated
});




}
/// @nodoc
class _$StopwatchHabitTimerCopyWithImpl<$Res>
    implements $StopwatchHabitTimerCopyWith<$Res> {
  _$StopwatchHabitTimerCopyWithImpl(this._self, this._then);

  final StopwatchHabitTimer _self;
  final $Res Function(StopwatchHabitTimer) _then;

/// Create a copy of HabitTimer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitId = null,Object? runningSinceUtc = freezed,Object? accumulated = null,}) {
  return _then(StopwatchHabitTimer(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,runningSinceUtc: freezed == runningSinceUtc ? _self.runningSinceUtc : runningSinceUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,accumulated: null == accumulated ? _self.accumulated : accumulated // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc


class CountdownHabitTimer extends HabitTimer {
  const CountdownHabitTimer({required this.habitId, required this.startedAtUtc, required this.duration, required this.notificationId}): super._();
  

@override final  String habitId;
 final  DateTime startedAtUtc;
 final  Duration duration;
 final  int notificationId;

/// Create a copy of HabitTimer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountdownHabitTimerCopyWith<CountdownHabitTimer> get copyWith => _$CountdownHabitTimerCopyWithImpl<CountdownHabitTimer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountdownHabitTimer&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.startedAtUtc, startedAtUtc) || other.startedAtUtc == startedAtUtc)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.notificationId, notificationId) || other.notificationId == notificationId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId,startedAtUtc,duration,notificationId);

@override
String toString() {
  return 'HabitTimer.countdown(habitId: $habitId, startedAtUtc: $startedAtUtc, duration: $duration, notificationId: $notificationId)';
}


}

/// @nodoc
abstract mixin class $CountdownHabitTimerCopyWith<$Res> implements $HabitTimerCopyWith<$Res> {
  factory $CountdownHabitTimerCopyWith(CountdownHabitTimer value, $Res Function(CountdownHabitTimer) _then) = _$CountdownHabitTimerCopyWithImpl;
@override @useResult
$Res call({
 String habitId, DateTime startedAtUtc, Duration duration, int notificationId
});




}
/// @nodoc
class _$CountdownHabitTimerCopyWithImpl<$Res>
    implements $CountdownHabitTimerCopyWith<$Res> {
  _$CountdownHabitTimerCopyWithImpl(this._self, this._then);

  final CountdownHabitTimer _self;
  final $Res Function(CountdownHabitTimer) _then;

/// Create a copy of HabitTimer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitId = null,Object? startedAtUtc = null,Object? duration = null,Object? notificationId = null,}) {
  return _then(CountdownHabitTimer(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,startedAtUtc: null == startedAtUtc ? _self.startedAtUtc : startedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,notificationId: null == notificationId ? _self.notificationId : notificationId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
