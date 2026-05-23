// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_timer_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitTimerBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTimerBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitTimerBlocEvent()';
}


}

/// @nodoc
class $HabitTimerBlocEventCopyWith<$Res>  {
$HabitTimerBlocEventCopyWith(HabitTimerBlocEvent _, $Res Function(HabitTimerBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitTimerBlocEvent].
extension HabitTimerBlocEventPatterns on HabitTimerBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchStartedEvent value)?  watchStarted,TResult Function( _StopwatchStartedEvent value)?  stopwatchStarted,TResult Function( _StopwatchPausedEvent value)?  stopwatchPaused,TResult Function( _StopwatchResumedEvent value)?  stopwatchResumed,TResult Function( _CountdownStartedEvent value)?  countdownStarted,TResult Function( _TimerLoggedAndClearedEvent value)?  timerLoggedAndCleared,TResult Function( _TimerCancelledEvent value)?  timerCancelled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchStartedEvent() when watchStarted != null:
return watchStarted(_that);case _StopwatchStartedEvent() when stopwatchStarted != null:
return stopwatchStarted(_that);case _StopwatchPausedEvent() when stopwatchPaused != null:
return stopwatchPaused(_that);case _StopwatchResumedEvent() when stopwatchResumed != null:
return stopwatchResumed(_that);case _CountdownStartedEvent() when countdownStarted != null:
return countdownStarted(_that);case _TimerLoggedAndClearedEvent() when timerLoggedAndCleared != null:
return timerLoggedAndCleared(_that);case _TimerCancelledEvent() when timerCancelled != null:
return timerCancelled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchStartedEvent value)  watchStarted,required TResult Function( _StopwatchStartedEvent value)  stopwatchStarted,required TResult Function( _StopwatchPausedEvent value)  stopwatchPaused,required TResult Function( _StopwatchResumedEvent value)  stopwatchResumed,required TResult Function( _CountdownStartedEvent value)  countdownStarted,required TResult Function( _TimerLoggedAndClearedEvent value)  timerLoggedAndCleared,required TResult Function( _TimerCancelledEvent value)  timerCancelled,}){
final _that = this;
switch (_that) {
case _WatchStartedEvent():
return watchStarted(_that);case _StopwatchStartedEvent():
return stopwatchStarted(_that);case _StopwatchPausedEvent():
return stopwatchPaused(_that);case _StopwatchResumedEvent():
return stopwatchResumed(_that);case _CountdownStartedEvent():
return countdownStarted(_that);case _TimerLoggedAndClearedEvent():
return timerLoggedAndCleared(_that);case _TimerCancelledEvent():
return timerCancelled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchStartedEvent value)?  watchStarted,TResult? Function( _StopwatchStartedEvent value)?  stopwatchStarted,TResult? Function( _StopwatchPausedEvent value)?  stopwatchPaused,TResult? Function( _StopwatchResumedEvent value)?  stopwatchResumed,TResult? Function( _CountdownStartedEvent value)?  countdownStarted,TResult? Function( _TimerLoggedAndClearedEvent value)?  timerLoggedAndCleared,TResult? Function( _TimerCancelledEvent value)?  timerCancelled,}){
final _that = this;
switch (_that) {
case _WatchStartedEvent() when watchStarted != null:
return watchStarted(_that);case _StopwatchStartedEvent() when stopwatchStarted != null:
return stopwatchStarted(_that);case _StopwatchPausedEvent() when stopwatchPaused != null:
return stopwatchPaused(_that);case _StopwatchResumedEvent() when stopwatchResumed != null:
return stopwatchResumed(_that);case _CountdownStartedEvent() when countdownStarted != null:
return countdownStarted(_that);case _TimerLoggedAndClearedEvent() when timerLoggedAndCleared != null:
return timerLoggedAndCleared(_that);case _TimerCancelledEvent() when timerCancelled != null:
return timerCancelled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchStarted,TResult Function( String habitId)?  stopwatchStarted,TResult Function( String habitId)?  stopwatchPaused,TResult Function( String habitId)?  stopwatchResumed,TResult Function( String habitId,  Duration duration)?  countdownStarted,TResult Function( Habit habit)?  timerLoggedAndCleared,TResult Function( String habitId)?  timerCancelled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchStartedEvent() when watchStarted != null:
return watchStarted();case _StopwatchStartedEvent() when stopwatchStarted != null:
return stopwatchStarted(_that.habitId);case _StopwatchPausedEvent() when stopwatchPaused != null:
return stopwatchPaused(_that.habitId);case _StopwatchResumedEvent() when stopwatchResumed != null:
return stopwatchResumed(_that.habitId);case _CountdownStartedEvent() when countdownStarted != null:
return countdownStarted(_that.habitId,_that.duration);case _TimerLoggedAndClearedEvent() when timerLoggedAndCleared != null:
return timerLoggedAndCleared(_that.habit);case _TimerCancelledEvent() when timerCancelled != null:
return timerCancelled(_that.habitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchStarted,required TResult Function( String habitId)  stopwatchStarted,required TResult Function( String habitId)  stopwatchPaused,required TResult Function( String habitId)  stopwatchResumed,required TResult Function( String habitId,  Duration duration)  countdownStarted,required TResult Function( Habit habit)  timerLoggedAndCleared,required TResult Function( String habitId)  timerCancelled,}) {final _that = this;
switch (_that) {
case _WatchStartedEvent():
return watchStarted();case _StopwatchStartedEvent():
return stopwatchStarted(_that.habitId);case _StopwatchPausedEvent():
return stopwatchPaused(_that.habitId);case _StopwatchResumedEvent():
return stopwatchResumed(_that.habitId);case _CountdownStartedEvent():
return countdownStarted(_that.habitId,_that.duration);case _TimerLoggedAndClearedEvent():
return timerLoggedAndCleared(_that.habit);case _TimerCancelledEvent():
return timerCancelled(_that.habitId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchStarted,TResult? Function( String habitId)?  stopwatchStarted,TResult? Function( String habitId)?  stopwatchPaused,TResult? Function( String habitId)?  stopwatchResumed,TResult? Function( String habitId,  Duration duration)?  countdownStarted,TResult? Function( Habit habit)?  timerLoggedAndCleared,TResult? Function( String habitId)?  timerCancelled,}) {final _that = this;
switch (_that) {
case _WatchStartedEvent() when watchStarted != null:
return watchStarted();case _StopwatchStartedEvent() when stopwatchStarted != null:
return stopwatchStarted(_that.habitId);case _StopwatchPausedEvent() when stopwatchPaused != null:
return stopwatchPaused(_that.habitId);case _StopwatchResumedEvent() when stopwatchResumed != null:
return stopwatchResumed(_that.habitId);case _CountdownStartedEvent() when countdownStarted != null:
return countdownStarted(_that.habitId,_that.duration);case _TimerLoggedAndClearedEvent() when timerLoggedAndCleared != null:
return timerLoggedAndCleared(_that.habit);case _TimerCancelledEvent() when timerCancelled != null:
return timerCancelled(_that.habitId);case _:
  return null;

}
}

}

/// @nodoc


class _WatchStartedEvent implements HabitTimerBlocEvent {
  const _WatchStartedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchStartedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitTimerBlocEvent.watchStarted()';
}


}




/// @nodoc


class _StopwatchStartedEvent implements HabitTimerBlocEvent {
  const _StopwatchStartedEvent({required this.habitId});
  

 final  String habitId;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StopwatchStartedEventCopyWith<_StopwatchStartedEvent> get copyWith => __$StopwatchStartedEventCopyWithImpl<_StopwatchStartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StopwatchStartedEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitTimerBlocEvent.stopwatchStarted(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$StopwatchStartedEventCopyWith<$Res> implements $HabitTimerBlocEventCopyWith<$Res> {
  factory _$StopwatchStartedEventCopyWith(_StopwatchStartedEvent value, $Res Function(_StopwatchStartedEvent) _then) = __$StopwatchStartedEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$StopwatchStartedEventCopyWithImpl<$Res>
    implements _$StopwatchStartedEventCopyWith<$Res> {
  __$StopwatchStartedEventCopyWithImpl(this._self, this._then);

  final _StopwatchStartedEvent _self;
  final $Res Function(_StopwatchStartedEvent) _then;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_StopwatchStartedEvent(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _StopwatchPausedEvent implements HabitTimerBlocEvent {
  const _StopwatchPausedEvent({required this.habitId});
  

 final  String habitId;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StopwatchPausedEventCopyWith<_StopwatchPausedEvent> get copyWith => __$StopwatchPausedEventCopyWithImpl<_StopwatchPausedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StopwatchPausedEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitTimerBlocEvent.stopwatchPaused(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$StopwatchPausedEventCopyWith<$Res> implements $HabitTimerBlocEventCopyWith<$Res> {
  factory _$StopwatchPausedEventCopyWith(_StopwatchPausedEvent value, $Res Function(_StopwatchPausedEvent) _then) = __$StopwatchPausedEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$StopwatchPausedEventCopyWithImpl<$Res>
    implements _$StopwatchPausedEventCopyWith<$Res> {
  __$StopwatchPausedEventCopyWithImpl(this._self, this._then);

  final _StopwatchPausedEvent _self;
  final $Res Function(_StopwatchPausedEvent) _then;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_StopwatchPausedEvent(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _StopwatchResumedEvent implements HabitTimerBlocEvent {
  const _StopwatchResumedEvent({required this.habitId});
  

 final  String habitId;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StopwatchResumedEventCopyWith<_StopwatchResumedEvent> get copyWith => __$StopwatchResumedEventCopyWithImpl<_StopwatchResumedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StopwatchResumedEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitTimerBlocEvent.stopwatchResumed(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$StopwatchResumedEventCopyWith<$Res> implements $HabitTimerBlocEventCopyWith<$Res> {
  factory _$StopwatchResumedEventCopyWith(_StopwatchResumedEvent value, $Res Function(_StopwatchResumedEvent) _then) = __$StopwatchResumedEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$StopwatchResumedEventCopyWithImpl<$Res>
    implements _$StopwatchResumedEventCopyWith<$Res> {
  __$StopwatchResumedEventCopyWithImpl(this._self, this._then);

  final _StopwatchResumedEvent _self;
  final $Res Function(_StopwatchResumedEvent) _then;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_StopwatchResumedEvent(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CountdownStartedEvent implements HabitTimerBlocEvent {
  const _CountdownStartedEvent({required this.habitId, required this.duration});
  

 final  String habitId;
 final  Duration duration;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountdownStartedEventCopyWith<_CountdownStartedEvent> get copyWith => __$CountdownStartedEventCopyWithImpl<_CountdownStartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountdownStartedEvent&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,habitId,duration);

@override
String toString() {
  return 'HabitTimerBlocEvent.countdownStarted(habitId: $habitId, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$CountdownStartedEventCopyWith<$Res> implements $HabitTimerBlocEventCopyWith<$Res> {
  factory _$CountdownStartedEventCopyWith(_CountdownStartedEvent value, $Res Function(_CountdownStartedEvent) _then) = __$CountdownStartedEventCopyWithImpl;
@useResult
$Res call({
 String habitId, Duration duration
});




}
/// @nodoc
class __$CountdownStartedEventCopyWithImpl<$Res>
    implements _$CountdownStartedEventCopyWith<$Res> {
  __$CountdownStartedEventCopyWithImpl(this._self, this._then);

  final _CountdownStartedEvent _self;
  final $Res Function(_CountdownStartedEvent) _then;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,Object? duration = null,}) {
  return _then(_CountdownStartedEvent(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc


class _TimerLoggedAndClearedEvent implements HabitTimerBlocEvent {
  const _TimerLoggedAndClearedEvent({required this.habit});
  

 final  Habit habit;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimerLoggedAndClearedEventCopyWith<_TimerLoggedAndClearedEvent> get copyWith => __$TimerLoggedAndClearedEventCopyWithImpl<_TimerLoggedAndClearedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerLoggedAndClearedEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'HabitTimerBlocEvent.timerLoggedAndCleared(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$TimerLoggedAndClearedEventCopyWith<$Res> implements $HabitTimerBlocEventCopyWith<$Res> {
  factory _$TimerLoggedAndClearedEventCopyWith(_TimerLoggedAndClearedEvent value, $Res Function(_TimerLoggedAndClearedEvent) _then) = __$TimerLoggedAndClearedEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$TimerLoggedAndClearedEventCopyWithImpl<$Res>
    implements _$TimerLoggedAndClearedEventCopyWith<$Res> {
  __$TimerLoggedAndClearedEventCopyWithImpl(this._self, this._then);

  final _TimerLoggedAndClearedEvent _self;
  final $Res Function(_TimerLoggedAndClearedEvent) _then;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_TimerLoggedAndClearedEvent(
habit: null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res> get habit {
  
  return $HabitCopyWith<$Res>(_self.habit, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

/// @nodoc


class _TimerCancelledEvent implements HabitTimerBlocEvent {
  const _TimerCancelledEvent({required this.habitId});
  

 final  String habitId;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimerCancelledEventCopyWith<_TimerCancelledEvent> get copyWith => __$TimerCancelledEventCopyWithImpl<_TimerCancelledEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerCancelledEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitTimerBlocEvent.timerCancelled(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$TimerCancelledEventCopyWith<$Res> implements $HabitTimerBlocEventCopyWith<$Res> {
  factory _$TimerCancelledEventCopyWith(_TimerCancelledEvent value, $Res Function(_TimerCancelledEvent) _then) = __$TimerCancelledEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$TimerCancelledEventCopyWithImpl<$Res>
    implements _$TimerCancelledEventCopyWith<$Res> {
  __$TimerCancelledEventCopyWithImpl(this._self, this._then);

  final _TimerCancelledEvent _self;
  final $Res Function(_TimerCancelledEvent) _then;

/// Create a copy of HabitTimerBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_TimerCancelledEvent(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HabitTimerBlocState {

 Map<String, HabitTimer> get activeTimers;
/// Create a copy of HabitTimerBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitTimerBlocStateCopyWith<HabitTimerBlocState> get copyWith => _$HabitTimerBlocStateCopyWithImpl<HabitTimerBlocState>(this as HabitTimerBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTimerBlocState&&const DeepCollectionEquality().equals(other.activeTimers, activeTimers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(activeTimers));

@override
String toString() {
  return 'HabitTimerBlocState(activeTimers: $activeTimers)';
}


}

/// @nodoc
abstract mixin class $HabitTimerBlocStateCopyWith<$Res>  {
  factory $HabitTimerBlocStateCopyWith(HabitTimerBlocState value, $Res Function(HabitTimerBlocState) _then) = _$HabitTimerBlocStateCopyWithImpl;
@useResult
$Res call({
 Map<String, HabitTimer> activeTimers
});




}
/// @nodoc
class _$HabitTimerBlocStateCopyWithImpl<$Res>
    implements $HabitTimerBlocStateCopyWith<$Res> {
  _$HabitTimerBlocStateCopyWithImpl(this._self, this._then);

  final HabitTimerBlocState _self;
  final $Res Function(HabitTimerBlocState) _then;

/// Create a copy of HabitTimerBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? activeTimers = null,}) {
  return _then(_self.copyWith(
activeTimers: null == activeTimers ? _self.activeTimers : activeTimers // ignore: cast_nullable_to_non_nullable
as Map<String, HabitTimer>,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitTimerBlocState].
extension HabitTimerBlocStatePatterns on HabitTimerBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitTimerBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitTimerBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitTimerBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitTimerBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitTimerBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitTimerBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, HabitTimer> activeTimers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitTimerBlocState() when $default != null:
return $default(_that.activeTimers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, HabitTimer> activeTimers)  $default,) {final _that = this;
switch (_that) {
case _HabitTimerBlocState():
return $default(_that.activeTimers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, HabitTimer> activeTimers)?  $default,) {final _that = this;
switch (_that) {
case _HabitTimerBlocState() when $default != null:
return $default(_that.activeTimers);case _:
  return null;

}
}

}

/// @nodoc


class _HabitTimerBlocState extends HabitTimerBlocState {
  const _HabitTimerBlocState({final  Map<String, HabitTimer> activeTimers = const <String, HabitTimer>{}}): _activeTimers = activeTimers,super._();
  

 final  Map<String, HabitTimer> _activeTimers;
@override@JsonKey() Map<String, HabitTimer> get activeTimers {
  if (_activeTimers is EqualUnmodifiableMapView) return _activeTimers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_activeTimers);
}


/// Create a copy of HabitTimerBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitTimerBlocStateCopyWith<_HabitTimerBlocState> get copyWith => __$HabitTimerBlocStateCopyWithImpl<_HabitTimerBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitTimerBlocState&&const DeepCollectionEquality().equals(other._activeTimers, _activeTimers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_activeTimers));

@override
String toString() {
  return 'HabitTimerBlocState(activeTimers: $activeTimers)';
}


}

/// @nodoc
abstract mixin class _$HabitTimerBlocStateCopyWith<$Res> implements $HabitTimerBlocStateCopyWith<$Res> {
  factory _$HabitTimerBlocStateCopyWith(_HabitTimerBlocState value, $Res Function(_HabitTimerBlocState) _then) = __$HabitTimerBlocStateCopyWithImpl;
@override @useResult
$Res call({
 Map<String, HabitTimer> activeTimers
});




}
/// @nodoc
class __$HabitTimerBlocStateCopyWithImpl<$Res>
    implements _$HabitTimerBlocStateCopyWith<$Res> {
  __$HabitTimerBlocStateCopyWithImpl(this._self, this._then);

  final _HabitTimerBlocState _self;
  final $Res Function(_HabitTimerBlocState) _then;

/// Create a copy of HabitTimerBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? activeTimers = null,}) {
  return _then(_HabitTimerBlocState(
activeTimers: null == activeTimers ? _self._activeTimers : activeTimers // ignore: cast_nullable_to_non_nullable
as Map<String, HabitTimer>,
  ));
}


}

// dart format on
