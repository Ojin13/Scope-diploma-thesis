// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitDetailBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitDetailBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitDetailBlocEvent()';
}


}

/// @nodoc
class $HabitDetailBlocEventCopyWith<$Res>  {
$HabitDetailBlocEventCopyWith(HabitDetailBlocEvent _, $Res Function(HabitDetailBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitDetailBlocEvent].
extension HabitDetailBlocEventPatterns on HabitDetailBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchHabitEvent value)?  watchHabit,TResult Function( _SetSelectedDateEvent value)?  setSelectedDate,TResult Function( _NavigateToNextActiveDayEvent value)?  navigateToNextActiveDay,TResult Function( _NavigateToPreviousActiveDayEvent value)?  navigateToPreviousActiveDay,TResult Function( _CalculateTotalCompletionsEvent value)?  calculateTotalCompletions,TResult Function( _CalculateCurrentStreakEvent value)?  calculateCurrentStreak,TResult Function( _CalculateLongestStreakEvent value)?  calculateLongestStreak,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that);case _SetSelectedDateEvent() when setSelectedDate != null:
return setSelectedDate(_that);case _NavigateToNextActiveDayEvent() when navigateToNextActiveDay != null:
return navigateToNextActiveDay(_that);case _NavigateToPreviousActiveDayEvent() when navigateToPreviousActiveDay != null:
return navigateToPreviousActiveDay(_that);case _CalculateTotalCompletionsEvent() when calculateTotalCompletions != null:
return calculateTotalCompletions(_that);case _CalculateCurrentStreakEvent() when calculateCurrentStreak != null:
return calculateCurrentStreak(_that);case _CalculateLongestStreakEvent() when calculateLongestStreak != null:
return calculateLongestStreak(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchHabitEvent value)  watchHabit,required TResult Function( _SetSelectedDateEvent value)  setSelectedDate,required TResult Function( _NavigateToNextActiveDayEvent value)  navigateToNextActiveDay,required TResult Function( _NavigateToPreviousActiveDayEvent value)  navigateToPreviousActiveDay,required TResult Function( _CalculateTotalCompletionsEvent value)  calculateTotalCompletions,required TResult Function( _CalculateCurrentStreakEvent value)  calculateCurrentStreak,required TResult Function( _CalculateLongestStreakEvent value)  calculateLongestStreak,}){
final _that = this;
switch (_that) {
case _WatchHabitEvent():
return watchHabit(_that);case _SetSelectedDateEvent():
return setSelectedDate(_that);case _NavigateToNextActiveDayEvent():
return navigateToNextActiveDay(_that);case _NavigateToPreviousActiveDayEvent():
return navigateToPreviousActiveDay(_that);case _CalculateTotalCompletionsEvent():
return calculateTotalCompletions(_that);case _CalculateCurrentStreakEvent():
return calculateCurrentStreak(_that);case _CalculateLongestStreakEvent():
return calculateLongestStreak(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchHabitEvent value)?  watchHabit,TResult? Function( _SetSelectedDateEvent value)?  setSelectedDate,TResult? Function( _NavigateToNextActiveDayEvent value)?  navigateToNextActiveDay,TResult? Function( _NavigateToPreviousActiveDayEvent value)?  navigateToPreviousActiveDay,TResult? Function( _CalculateTotalCompletionsEvent value)?  calculateTotalCompletions,TResult? Function( _CalculateCurrentStreakEvent value)?  calculateCurrentStreak,TResult? Function( _CalculateLongestStreakEvent value)?  calculateLongestStreak,}){
final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that);case _SetSelectedDateEvent() when setSelectedDate != null:
return setSelectedDate(_that);case _NavigateToNextActiveDayEvent() when navigateToNextActiveDay != null:
return navigateToNextActiveDay(_that);case _NavigateToPreviousActiveDayEvent() when navigateToPreviousActiveDay != null:
return navigateToPreviousActiveDay(_that);case _CalculateTotalCompletionsEvent() when calculateTotalCompletions != null:
return calculateTotalCompletions(_that);case _CalculateCurrentStreakEvent() when calculateCurrentStreak != null:
return calculateCurrentStreak(_that);case _CalculateLongestStreakEvent() when calculateLongestStreak != null:
return calculateLongestStreak(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String habitId)?  watchHabit,TResult Function( DateTime newDate,  String habitId)?  setSelectedDate,TResult Function( String habitId)?  navigateToNextActiveDay,TResult Function( String habitId)?  navigateToPreviousActiveDay,TResult Function( String habitId)?  calculateTotalCompletions,TResult Function( HabitWithStatus habitWithStatus)?  calculateCurrentStreak,TResult Function( HabitWithStatus habitWithStatus)?  calculateLongestStreak,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that.habitId);case _SetSelectedDateEvent() when setSelectedDate != null:
return setSelectedDate(_that.newDate,_that.habitId);case _NavigateToNextActiveDayEvent() when navigateToNextActiveDay != null:
return navigateToNextActiveDay(_that.habitId);case _NavigateToPreviousActiveDayEvent() when navigateToPreviousActiveDay != null:
return navigateToPreviousActiveDay(_that.habitId);case _CalculateTotalCompletionsEvent() when calculateTotalCompletions != null:
return calculateTotalCompletions(_that.habitId);case _CalculateCurrentStreakEvent() when calculateCurrentStreak != null:
return calculateCurrentStreak(_that.habitWithStatus);case _CalculateLongestStreakEvent() when calculateLongestStreak != null:
return calculateLongestStreak(_that.habitWithStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String habitId)  watchHabit,required TResult Function( DateTime newDate,  String habitId)  setSelectedDate,required TResult Function( String habitId)  navigateToNextActiveDay,required TResult Function( String habitId)  navigateToPreviousActiveDay,required TResult Function( String habitId)  calculateTotalCompletions,required TResult Function( HabitWithStatus habitWithStatus)  calculateCurrentStreak,required TResult Function( HabitWithStatus habitWithStatus)  calculateLongestStreak,}) {final _that = this;
switch (_that) {
case _WatchHabitEvent():
return watchHabit(_that.habitId);case _SetSelectedDateEvent():
return setSelectedDate(_that.newDate,_that.habitId);case _NavigateToNextActiveDayEvent():
return navigateToNextActiveDay(_that.habitId);case _NavigateToPreviousActiveDayEvent():
return navigateToPreviousActiveDay(_that.habitId);case _CalculateTotalCompletionsEvent():
return calculateTotalCompletions(_that.habitId);case _CalculateCurrentStreakEvent():
return calculateCurrentStreak(_that.habitWithStatus);case _CalculateLongestStreakEvent():
return calculateLongestStreak(_that.habitWithStatus);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String habitId)?  watchHabit,TResult? Function( DateTime newDate,  String habitId)?  setSelectedDate,TResult? Function( String habitId)?  navigateToNextActiveDay,TResult? Function( String habitId)?  navigateToPreviousActiveDay,TResult? Function( String habitId)?  calculateTotalCompletions,TResult? Function( HabitWithStatus habitWithStatus)?  calculateCurrentStreak,TResult? Function( HabitWithStatus habitWithStatus)?  calculateLongestStreak,}) {final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that.habitId);case _SetSelectedDateEvent() when setSelectedDate != null:
return setSelectedDate(_that.newDate,_that.habitId);case _NavigateToNextActiveDayEvent() when navigateToNextActiveDay != null:
return navigateToNextActiveDay(_that.habitId);case _NavigateToPreviousActiveDayEvent() when navigateToPreviousActiveDay != null:
return navigateToPreviousActiveDay(_that.habitId);case _CalculateTotalCompletionsEvent() when calculateTotalCompletions != null:
return calculateTotalCompletions(_that.habitId);case _CalculateCurrentStreakEvent() when calculateCurrentStreak != null:
return calculateCurrentStreak(_that.habitWithStatus);case _CalculateLongestStreakEvent() when calculateLongestStreak != null:
return calculateLongestStreak(_that.habitWithStatus);case _:
  return null;

}
}

}

/// @nodoc


class _WatchHabitEvent implements HabitDetailBlocEvent {
  const _WatchHabitEvent(this.habitId);
  

 final  String habitId;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchHabitEventCopyWith<_WatchHabitEvent> get copyWith => __$WatchHabitEventCopyWithImpl<_WatchHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchHabitEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitDetailBlocEvent.watchHabit(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$WatchHabitEventCopyWith<$Res> implements $HabitDetailBlocEventCopyWith<$Res> {
  factory _$WatchHabitEventCopyWith(_WatchHabitEvent value, $Res Function(_WatchHabitEvent) _then) = __$WatchHabitEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$WatchHabitEventCopyWithImpl<$Res>
    implements _$WatchHabitEventCopyWith<$Res> {
  __$WatchHabitEventCopyWithImpl(this._self, this._then);

  final _WatchHabitEvent _self;
  final $Res Function(_WatchHabitEvent) _then;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_WatchHabitEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetSelectedDateEvent implements HabitDetailBlocEvent {
  const _SetSelectedDateEvent(this.newDate, this.habitId);
  

 final  DateTime newDate;
 final  String habitId;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetSelectedDateEventCopyWith<_SetSelectedDateEvent> get copyWith => __$SetSelectedDateEventCopyWithImpl<_SetSelectedDateEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetSelectedDateEvent&&(identical(other.newDate, newDate) || other.newDate == newDate)&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,newDate,habitId);

@override
String toString() {
  return 'HabitDetailBlocEvent.setSelectedDate(newDate: $newDate, habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$SetSelectedDateEventCopyWith<$Res> implements $HabitDetailBlocEventCopyWith<$Res> {
  factory _$SetSelectedDateEventCopyWith(_SetSelectedDateEvent value, $Res Function(_SetSelectedDateEvent) _then) = __$SetSelectedDateEventCopyWithImpl;
@useResult
$Res call({
 DateTime newDate, String habitId
});




}
/// @nodoc
class __$SetSelectedDateEventCopyWithImpl<$Res>
    implements _$SetSelectedDateEventCopyWith<$Res> {
  __$SetSelectedDateEventCopyWithImpl(this._self, this._then);

  final _SetSelectedDateEvent _self;
  final $Res Function(_SetSelectedDateEvent) _then;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newDate = null,Object? habitId = null,}) {
  return _then(_SetSelectedDateEvent(
null == newDate ? _self.newDate : newDate // ignore: cast_nullable_to_non_nullable
as DateTime,null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NavigateToNextActiveDayEvent implements HabitDetailBlocEvent {
  const _NavigateToNextActiveDayEvent(this.habitId);
  

 final  String habitId;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavigateToNextActiveDayEventCopyWith<_NavigateToNextActiveDayEvent> get copyWith => __$NavigateToNextActiveDayEventCopyWithImpl<_NavigateToNextActiveDayEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigateToNextActiveDayEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitDetailBlocEvent.navigateToNextActiveDay(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$NavigateToNextActiveDayEventCopyWith<$Res> implements $HabitDetailBlocEventCopyWith<$Res> {
  factory _$NavigateToNextActiveDayEventCopyWith(_NavigateToNextActiveDayEvent value, $Res Function(_NavigateToNextActiveDayEvent) _then) = __$NavigateToNextActiveDayEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$NavigateToNextActiveDayEventCopyWithImpl<$Res>
    implements _$NavigateToNextActiveDayEventCopyWith<$Res> {
  __$NavigateToNextActiveDayEventCopyWithImpl(this._self, this._then);

  final _NavigateToNextActiveDayEvent _self;
  final $Res Function(_NavigateToNextActiveDayEvent) _then;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_NavigateToNextActiveDayEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NavigateToPreviousActiveDayEvent implements HabitDetailBlocEvent {
  const _NavigateToPreviousActiveDayEvent(this.habitId);
  

 final  String habitId;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavigateToPreviousActiveDayEventCopyWith<_NavigateToPreviousActiveDayEvent> get copyWith => __$NavigateToPreviousActiveDayEventCopyWithImpl<_NavigateToPreviousActiveDayEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigateToPreviousActiveDayEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitDetailBlocEvent.navigateToPreviousActiveDay(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$NavigateToPreviousActiveDayEventCopyWith<$Res> implements $HabitDetailBlocEventCopyWith<$Res> {
  factory _$NavigateToPreviousActiveDayEventCopyWith(_NavigateToPreviousActiveDayEvent value, $Res Function(_NavigateToPreviousActiveDayEvent) _then) = __$NavigateToPreviousActiveDayEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$NavigateToPreviousActiveDayEventCopyWithImpl<$Res>
    implements _$NavigateToPreviousActiveDayEventCopyWith<$Res> {
  __$NavigateToPreviousActiveDayEventCopyWithImpl(this._self, this._then);

  final _NavigateToPreviousActiveDayEvent _self;
  final $Res Function(_NavigateToPreviousActiveDayEvent) _then;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_NavigateToPreviousActiveDayEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CalculateTotalCompletionsEvent implements HabitDetailBlocEvent {
  const _CalculateTotalCompletionsEvent(this.habitId);
  

 final  String habitId;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalculateTotalCompletionsEventCopyWith<_CalculateTotalCompletionsEvent> get copyWith => __$CalculateTotalCompletionsEventCopyWithImpl<_CalculateTotalCompletionsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalculateTotalCompletionsEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitDetailBlocEvent.calculateTotalCompletions(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$CalculateTotalCompletionsEventCopyWith<$Res> implements $HabitDetailBlocEventCopyWith<$Res> {
  factory _$CalculateTotalCompletionsEventCopyWith(_CalculateTotalCompletionsEvent value, $Res Function(_CalculateTotalCompletionsEvent) _then) = __$CalculateTotalCompletionsEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$CalculateTotalCompletionsEventCopyWithImpl<$Res>
    implements _$CalculateTotalCompletionsEventCopyWith<$Res> {
  __$CalculateTotalCompletionsEventCopyWithImpl(this._self, this._then);

  final _CalculateTotalCompletionsEvent _self;
  final $Res Function(_CalculateTotalCompletionsEvent) _then;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_CalculateTotalCompletionsEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CalculateCurrentStreakEvent implements HabitDetailBlocEvent {
  const _CalculateCurrentStreakEvent(this.habitWithStatus);
  

 final  HabitWithStatus habitWithStatus;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalculateCurrentStreakEventCopyWith<_CalculateCurrentStreakEvent> get copyWith => __$CalculateCurrentStreakEventCopyWithImpl<_CalculateCurrentStreakEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalculateCurrentStreakEvent&&(identical(other.habitWithStatus, habitWithStatus) || other.habitWithStatus == habitWithStatus));
}


@override
int get hashCode => Object.hash(runtimeType,habitWithStatus);

@override
String toString() {
  return 'HabitDetailBlocEvent.calculateCurrentStreak(habitWithStatus: $habitWithStatus)';
}


}

/// @nodoc
abstract mixin class _$CalculateCurrentStreakEventCopyWith<$Res> implements $HabitDetailBlocEventCopyWith<$Res> {
  factory _$CalculateCurrentStreakEventCopyWith(_CalculateCurrentStreakEvent value, $Res Function(_CalculateCurrentStreakEvent) _then) = __$CalculateCurrentStreakEventCopyWithImpl;
@useResult
$Res call({
 HabitWithStatus habitWithStatus
});


$HabitWithStatusCopyWith<$Res> get habitWithStatus;

}
/// @nodoc
class __$CalculateCurrentStreakEventCopyWithImpl<$Res>
    implements _$CalculateCurrentStreakEventCopyWith<$Res> {
  __$CalculateCurrentStreakEventCopyWithImpl(this._self, this._then);

  final _CalculateCurrentStreakEvent _self;
  final $Res Function(_CalculateCurrentStreakEvent) _then;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitWithStatus = null,}) {
  return _then(_CalculateCurrentStreakEvent(
null == habitWithStatus ? _self.habitWithStatus : habitWithStatus // ignore: cast_nullable_to_non_nullable
as HabitWithStatus,
  ));
}

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitWithStatusCopyWith<$Res> get habitWithStatus {
  
  return $HabitWithStatusCopyWith<$Res>(_self.habitWithStatus, (value) {
    return _then(_self.copyWith(habitWithStatus: value));
  });
}
}

/// @nodoc


class _CalculateLongestStreakEvent implements HabitDetailBlocEvent {
  const _CalculateLongestStreakEvent(this.habitWithStatus);
  

 final  HabitWithStatus habitWithStatus;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalculateLongestStreakEventCopyWith<_CalculateLongestStreakEvent> get copyWith => __$CalculateLongestStreakEventCopyWithImpl<_CalculateLongestStreakEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalculateLongestStreakEvent&&(identical(other.habitWithStatus, habitWithStatus) || other.habitWithStatus == habitWithStatus));
}


@override
int get hashCode => Object.hash(runtimeType,habitWithStatus);

@override
String toString() {
  return 'HabitDetailBlocEvent.calculateLongestStreak(habitWithStatus: $habitWithStatus)';
}


}

/// @nodoc
abstract mixin class _$CalculateLongestStreakEventCopyWith<$Res> implements $HabitDetailBlocEventCopyWith<$Res> {
  factory _$CalculateLongestStreakEventCopyWith(_CalculateLongestStreakEvent value, $Res Function(_CalculateLongestStreakEvent) _then) = __$CalculateLongestStreakEventCopyWithImpl;
@useResult
$Res call({
 HabitWithStatus habitWithStatus
});


$HabitWithStatusCopyWith<$Res> get habitWithStatus;

}
/// @nodoc
class __$CalculateLongestStreakEventCopyWithImpl<$Res>
    implements _$CalculateLongestStreakEventCopyWith<$Res> {
  __$CalculateLongestStreakEventCopyWithImpl(this._self, this._then);

  final _CalculateLongestStreakEvent _self;
  final $Res Function(_CalculateLongestStreakEvent) _then;

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitWithStatus = null,}) {
  return _then(_CalculateLongestStreakEvent(
null == habitWithStatus ? _self.habitWithStatus : habitWithStatus // ignore: cast_nullable_to_non_nullable
as HabitWithStatus,
  ));
}

/// Create a copy of HabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitWithStatusCopyWith<$Res> get habitWithStatus {
  
  return $HabitWithStatusCopyWith<$Res>(_self.habitWithStatus, (value) {
    return _then(_self.copyWith(habitWithStatus: value));
  });
}
}

/// @nodoc
mixin _$HabitDetailBlocState {

 DateTime get selectedDate; HabitDetailBlocStatus get blocStatus; HabitWithStatus? get habitForDate; bool? get existsOnPrevDay;// Determined by habit start day
 bool? get existsOnNextDay;// Determined by habit end day
 double? get totalCompletions; int? get currentStreak; int? get longestStreak; GoalIntervalType? get longestStreakIntervalType;
/// Create a copy of HabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitDetailBlocStateCopyWith<HabitDetailBlocState> get copyWith => _$HabitDetailBlocStateCopyWithImpl<HabitDetailBlocState>(this as HabitDetailBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitDetailBlocState&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.habitForDate, habitForDate) || other.habitForDate == habitForDate)&&(identical(other.existsOnPrevDay, existsOnPrevDay) || other.existsOnPrevDay == existsOnPrevDay)&&(identical(other.existsOnNextDay, existsOnNextDay) || other.existsOnNextDay == existsOnNextDay)&&(identical(other.totalCompletions, totalCompletions) || other.totalCompletions == totalCompletions)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak)&&(identical(other.longestStreakIntervalType, longestStreakIntervalType) || other.longestStreakIntervalType == longestStreakIntervalType));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDate,blocStatus,habitForDate,existsOnPrevDay,existsOnNextDay,totalCompletions,currentStreak,longestStreak,longestStreakIntervalType);

@override
String toString() {
  return 'HabitDetailBlocState(selectedDate: $selectedDate, blocStatus: $blocStatus, habitForDate: $habitForDate, existsOnPrevDay: $existsOnPrevDay, existsOnNextDay: $existsOnNextDay, totalCompletions: $totalCompletions, currentStreak: $currentStreak, longestStreak: $longestStreak, longestStreakIntervalType: $longestStreakIntervalType)';
}


}

/// @nodoc
abstract mixin class $HabitDetailBlocStateCopyWith<$Res>  {
  factory $HabitDetailBlocStateCopyWith(HabitDetailBlocState value, $Res Function(HabitDetailBlocState) _then) = _$HabitDetailBlocStateCopyWithImpl;
@useResult
$Res call({
 DateTime selectedDate, HabitDetailBlocStatus blocStatus, HabitWithStatus? habitForDate, bool? existsOnPrevDay, bool? existsOnNextDay, double? totalCompletions, int? currentStreak, int? longestStreak, GoalIntervalType? longestStreakIntervalType
});


$HabitWithStatusCopyWith<$Res>? get habitForDate;

}
/// @nodoc
class _$HabitDetailBlocStateCopyWithImpl<$Res>
    implements $HabitDetailBlocStateCopyWith<$Res> {
  _$HabitDetailBlocStateCopyWithImpl(this._self, this._then);

  final HabitDetailBlocState _self;
  final $Res Function(HabitDetailBlocState) _then;

/// Create a copy of HabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedDate = null,Object? blocStatus = null,Object? habitForDate = freezed,Object? existsOnPrevDay = freezed,Object? existsOnNextDay = freezed,Object? totalCompletions = freezed,Object? currentStreak = freezed,Object? longestStreak = freezed,Object? longestStreakIntervalType = freezed,}) {
  return _then(_self.copyWith(
selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitDetailBlocStatus,habitForDate: freezed == habitForDate ? _self.habitForDate : habitForDate // ignore: cast_nullable_to_non_nullable
as HabitWithStatus?,existsOnPrevDay: freezed == existsOnPrevDay ? _self.existsOnPrevDay : existsOnPrevDay // ignore: cast_nullable_to_non_nullable
as bool?,existsOnNextDay: freezed == existsOnNextDay ? _self.existsOnNextDay : existsOnNextDay // ignore: cast_nullable_to_non_nullable
as bool?,totalCompletions: freezed == totalCompletions ? _self.totalCompletions : totalCompletions // ignore: cast_nullable_to_non_nullable
as double?,currentStreak: freezed == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int?,longestStreak: freezed == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int?,longestStreakIntervalType: freezed == longestStreakIntervalType ? _self.longestStreakIntervalType : longestStreakIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType?,
  ));
}
/// Create a copy of HabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitWithStatusCopyWith<$Res>? get habitForDate {
    if (_self.habitForDate == null) {
    return null;
  }

  return $HabitWithStatusCopyWith<$Res>(_self.habitForDate!, (value) {
    return _then(_self.copyWith(habitForDate: value));
  });
}
}


/// Adds pattern-matching-related methods to [HabitDetailBlocState].
extension HabitDetailBlocStatePatterns on HabitDetailBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitDetailBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitDetailBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitDetailBlocState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitDetailBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime selectedDate,  HabitDetailBlocStatus blocStatus,  HabitWithStatus? habitForDate,  bool? existsOnPrevDay,  bool? existsOnNextDay,  double? totalCompletions,  int? currentStreak,  int? longestStreak,  GoalIntervalType? longestStreakIntervalType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitDetailBlocState() when $default != null:
return $default(_that.selectedDate,_that.blocStatus,_that.habitForDate,_that.existsOnPrevDay,_that.existsOnNextDay,_that.totalCompletions,_that.currentStreak,_that.longestStreak,_that.longestStreakIntervalType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime selectedDate,  HabitDetailBlocStatus blocStatus,  HabitWithStatus? habitForDate,  bool? existsOnPrevDay,  bool? existsOnNextDay,  double? totalCompletions,  int? currentStreak,  int? longestStreak,  GoalIntervalType? longestStreakIntervalType)  $default,) {final _that = this;
switch (_that) {
case _HabitDetailBlocState():
return $default(_that.selectedDate,_that.blocStatus,_that.habitForDate,_that.existsOnPrevDay,_that.existsOnNextDay,_that.totalCompletions,_that.currentStreak,_that.longestStreak,_that.longestStreakIntervalType);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime selectedDate,  HabitDetailBlocStatus blocStatus,  HabitWithStatus? habitForDate,  bool? existsOnPrevDay,  bool? existsOnNextDay,  double? totalCompletions,  int? currentStreak,  int? longestStreak,  GoalIntervalType? longestStreakIntervalType)?  $default,) {final _that = this;
switch (_that) {
case _HabitDetailBlocState() when $default != null:
return $default(_that.selectedDate,_that.blocStatus,_that.habitForDate,_that.existsOnPrevDay,_that.existsOnNextDay,_that.totalCompletions,_that.currentStreak,_that.longestStreak,_that.longestStreakIntervalType);case _:
  return null;

}
}

}

/// @nodoc


class _HabitDetailBlocState implements HabitDetailBlocState {
  const _HabitDetailBlocState({required this.selectedDate, this.blocStatus = HabitDetailBlocStatus.loading, this.habitForDate, this.existsOnPrevDay, this.existsOnNextDay, this.totalCompletions, this.currentStreak, this.longestStreak, this.longestStreakIntervalType});
  

@override final  DateTime selectedDate;
@override@JsonKey() final  HabitDetailBlocStatus blocStatus;
@override final  HabitWithStatus? habitForDate;
@override final  bool? existsOnPrevDay;
// Determined by habit start day
@override final  bool? existsOnNextDay;
// Determined by habit end day
@override final  double? totalCompletions;
@override final  int? currentStreak;
@override final  int? longestStreak;
@override final  GoalIntervalType? longestStreakIntervalType;

/// Create a copy of HabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitDetailBlocStateCopyWith<_HabitDetailBlocState> get copyWith => __$HabitDetailBlocStateCopyWithImpl<_HabitDetailBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitDetailBlocState&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.habitForDate, habitForDate) || other.habitForDate == habitForDate)&&(identical(other.existsOnPrevDay, existsOnPrevDay) || other.existsOnPrevDay == existsOnPrevDay)&&(identical(other.existsOnNextDay, existsOnNextDay) || other.existsOnNextDay == existsOnNextDay)&&(identical(other.totalCompletions, totalCompletions) || other.totalCompletions == totalCompletions)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak)&&(identical(other.longestStreakIntervalType, longestStreakIntervalType) || other.longestStreakIntervalType == longestStreakIntervalType));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDate,blocStatus,habitForDate,existsOnPrevDay,existsOnNextDay,totalCompletions,currentStreak,longestStreak,longestStreakIntervalType);

@override
String toString() {
  return 'HabitDetailBlocState(selectedDate: $selectedDate, blocStatus: $blocStatus, habitForDate: $habitForDate, existsOnPrevDay: $existsOnPrevDay, existsOnNextDay: $existsOnNextDay, totalCompletions: $totalCompletions, currentStreak: $currentStreak, longestStreak: $longestStreak, longestStreakIntervalType: $longestStreakIntervalType)';
}


}

/// @nodoc
abstract mixin class _$HabitDetailBlocStateCopyWith<$Res> implements $HabitDetailBlocStateCopyWith<$Res> {
  factory _$HabitDetailBlocStateCopyWith(_HabitDetailBlocState value, $Res Function(_HabitDetailBlocState) _then) = __$HabitDetailBlocStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime selectedDate, HabitDetailBlocStatus blocStatus, HabitWithStatus? habitForDate, bool? existsOnPrevDay, bool? existsOnNextDay, double? totalCompletions, int? currentStreak, int? longestStreak, GoalIntervalType? longestStreakIntervalType
});


@override $HabitWithStatusCopyWith<$Res>? get habitForDate;

}
/// @nodoc
class __$HabitDetailBlocStateCopyWithImpl<$Res>
    implements _$HabitDetailBlocStateCopyWith<$Res> {
  __$HabitDetailBlocStateCopyWithImpl(this._self, this._then);

  final _HabitDetailBlocState _self;
  final $Res Function(_HabitDetailBlocState) _then;

/// Create a copy of HabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedDate = null,Object? blocStatus = null,Object? habitForDate = freezed,Object? existsOnPrevDay = freezed,Object? existsOnNextDay = freezed,Object? totalCompletions = freezed,Object? currentStreak = freezed,Object? longestStreak = freezed,Object? longestStreakIntervalType = freezed,}) {
  return _then(_HabitDetailBlocState(
selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitDetailBlocStatus,habitForDate: freezed == habitForDate ? _self.habitForDate : habitForDate // ignore: cast_nullable_to_non_nullable
as HabitWithStatus?,existsOnPrevDay: freezed == existsOnPrevDay ? _self.existsOnPrevDay : existsOnPrevDay // ignore: cast_nullable_to_non_nullable
as bool?,existsOnNextDay: freezed == existsOnNextDay ? _self.existsOnNextDay : existsOnNextDay // ignore: cast_nullable_to_non_nullable
as bool?,totalCompletions: freezed == totalCompletions ? _self.totalCompletions : totalCompletions // ignore: cast_nullable_to_non_nullable
as double?,currentStreak: freezed == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int?,longestStreak: freezed == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int?,longestStreakIntervalType: freezed == longestStreakIntervalType ? _self.longestStreakIntervalType : longestStreakIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType?,
  ));
}

/// Create a copy of HabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitWithStatusCopyWith<$Res>? get habitForDate {
    if (_self.habitForDate == null) {
    return null;
  }

  return $HabitWithStatusCopyWith<$Res>(_self.habitForDate!, (value) {
    return _then(_self.copyWith(habitForDate: value));
  });
}
}

// dart format on
