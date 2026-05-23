// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GoalBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalBlocEvent()';
}


}

/// @nodoc
class $GoalBlocEventCopyWith<$Res>  {
$GoalBlocEventCopyWith(GoalBlocEvent _, $Res Function(GoalBlocEvent) __);
}


/// Adds pattern-matching-related methods to [GoalBlocEvent].
extension GoalBlocEventPatterns on GoalBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchGoalsEvent value)?  watchGoals,TResult Function( _WatchPremadeGoalsEvent value)?  watchPremadeGoals,TResult Function( _CreateGoalEvent value)?  createGoal,TResult Function( _UpdateGoalEvent value)?  updateGoal,TResult Function( _DeleteGoalEvent value)?  deleteGoal,TResult Function( _TriggerGoalCompletionEvent value)?  triggerGoalCompletion,TResult Function( _LinkTaskToGoalEvent value)?  linkTaskToGoal,TResult Function( _UnlinkTaskFromGoalEvent value)?  unlinkTaskFromGoal,TResult Function( _ActivateLinkedHabitEvent value)?  activateLinkedHabit,TResult Function( _AutoUnlockSubGoalsEvent value)?  autoUnlockSubGoals,TResult Function( _UnlockSubGoalEarlyEvent value)?  unlockSubGoalEarly,TResult Function( _CompleteInfocardEvent value)?  completeInfocard,TResult Function( _AddGoalPeriodEvent value)?  addGoalPeriod,TResult Function( _CreatePeriodSubGoalEvent value)?  createPeriodSubGoal,TResult Function( _UpdateGoalSettingsEvent value)?  updateGoalSettings,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchGoalsEvent() when watchGoals != null:
return watchGoals(_that);case _WatchPremadeGoalsEvent() when watchPremadeGoals != null:
return watchPremadeGoals(_that);case _CreateGoalEvent() when createGoal != null:
return createGoal(_that);case _UpdateGoalEvent() when updateGoal != null:
return updateGoal(_that);case _DeleteGoalEvent() when deleteGoal != null:
return deleteGoal(_that);case _TriggerGoalCompletionEvent() when triggerGoalCompletion != null:
return triggerGoalCompletion(_that);case _LinkTaskToGoalEvent() when linkTaskToGoal != null:
return linkTaskToGoal(_that);case _UnlinkTaskFromGoalEvent() when unlinkTaskFromGoal != null:
return unlinkTaskFromGoal(_that);case _ActivateLinkedHabitEvent() when activateLinkedHabit != null:
return activateLinkedHabit(_that);case _AutoUnlockSubGoalsEvent() when autoUnlockSubGoals != null:
return autoUnlockSubGoals(_that);case _UnlockSubGoalEarlyEvent() when unlockSubGoalEarly != null:
return unlockSubGoalEarly(_that);case _CompleteInfocardEvent() when completeInfocard != null:
return completeInfocard(_that);case _AddGoalPeriodEvent() when addGoalPeriod != null:
return addGoalPeriod(_that);case _CreatePeriodSubGoalEvent() when createPeriodSubGoal != null:
return createPeriodSubGoal(_that);case _UpdateGoalSettingsEvent() when updateGoalSettings != null:
return updateGoalSettings(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchGoalsEvent value)  watchGoals,required TResult Function( _WatchPremadeGoalsEvent value)  watchPremadeGoals,required TResult Function( _CreateGoalEvent value)  createGoal,required TResult Function( _UpdateGoalEvent value)  updateGoal,required TResult Function( _DeleteGoalEvent value)  deleteGoal,required TResult Function( _TriggerGoalCompletionEvent value)  triggerGoalCompletion,required TResult Function( _LinkTaskToGoalEvent value)  linkTaskToGoal,required TResult Function( _UnlinkTaskFromGoalEvent value)  unlinkTaskFromGoal,required TResult Function( _ActivateLinkedHabitEvent value)  activateLinkedHabit,required TResult Function( _AutoUnlockSubGoalsEvent value)  autoUnlockSubGoals,required TResult Function( _UnlockSubGoalEarlyEvent value)  unlockSubGoalEarly,required TResult Function( _CompleteInfocardEvent value)  completeInfocard,required TResult Function( _AddGoalPeriodEvent value)  addGoalPeriod,required TResult Function( _CreatePeriodSubGoalEvent value)  createPeriodSubGoal,required TResult Function( _UpdateGoalSettingsEvent value)  updateGoalSettings,}){
final _that = this;
switch (_that) {
case _WatchGoalsEvent():
return watchGoals(_that);case _WatchPremadeGoalsEvent():
return watchPremadeGoals(_that);case _CreateGoalEvent():
return createGoal(_that);case _UpdateGoalEvent():
return updateGoal(_that);case _DeleteGoalEvent():
return deleteGoal(_that);case _TriggerGoalCompletionEvent():
return triggerGoalCompletion(_that);case _LinkTaskToGoalEvent():
return linkTaskToGoal(_that);case _UnlinkTaskFromGoalEvent():
return unlinkTaskFromGoal(_that);case _ActivateLinkedHabitEvent():
return activateLinkedHabit(_that);case _AutoUnlockSubGoalsEvent():
return autoUnlockSubGoals(_that);case _UnlockSubGoalEarlyEvent():
return unlockSubGoalEarly(_that);case _CompleteInfocardEvent():
return completeInfocard(_that);case _AddGoalPeriodEvent():
return addGoalPeriod(_that);case _CreatePeriodSubGoalEvent():
return createPeriodSubGoal(_that);case _UpdateGoalSettingsEvent():
return updateGoalSettings(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchGoalsEvent value)?  watchGoals,TResult? Function( _WatchPremadeGoalsEvent value)?  watchPremadeGoals,TResult? Function( _CreateGoalEvent value)?  createGoal,TResult? Function( _UpdateGoalEvent value)?  updateGoal,TResult? Function( _DeleteGoalEvent value)?  deleteGoal,TResult? Function( _TriggerGoalCompletionEvent value)?  triggerGoalCompletion,TResult? Function( _LinkTaskToGoalEvent value)?  linkTaskToGoal,TResult? Function( _UnlinkTaskFromGoalEvent value)?  unlinkTaskFromGoal,TResult? Function( _ActivateLinkedHabitEvent value)?  activateLinkedHabit,TResult? Function( _AutoUnlockSubGoalsEvent value)?  autoUnlockSubGoals,TResult? Function( _UnlockSubGoalEarlyEvent value)?  unlockSubGoalEarly,TResult? Function( _CompleteInfocardEvent value)?  completeInfocard,TResult? Function( _AddGoalPeriodEvent value)?  addGoalPeriod,TResult? Function( _CreatePeriodSubGoalEvent value)?  createPeriodSubGoal,TResult? Function( _UpdateGoalSettingsEvent value)?  updateGoalSettings,}){
final _that = this;
switch (_that) {
case _WatchGoalsEvent() when watchGoals != null:
return watchGoals(_that);case _WatchPremadeGoalsEvent() when watchPremadeGoals != null:
return watchPremadeGoals(_that);case _CreateGoalEvent() when createGoal != null:
return createGoal(_that);case _UpdateGoalEvent() when updateGoal != null:
return updateGoal(_that);case _DeleteGoalEvent() when deleteGoal != null:
return deleteGoal(_that);case _TriggerGoalCompletionEvent() when triggerGoalCompletion != null:
return triggerGoalCompletion(_that);case _LinkTaskToGoalEvent() when linkTaskToGoal != null:
return linkTaskToGoal(_that);case _UnlinkTaskFromGoalEvent() when unlinkTaskFromGoal != null:
return unlinkTaskFromGoal(_that);case _ActivateLinkedHabitEvent() when activateLinkedHabit != null:
return activateLinkedHabit(_that);case _AutoUnlockSubGoalsEvent() when autoUnlockSubGoals != null:
return autoUnlockSubGoals(_that);case _UnlockSubGoalEarlyEvent() when unlockSubGoalEarly != null:
return unlockSubGoalEarly(_that);case _CompleteInfocardEvent() when completeInfocard != null:
return completeInfocard(_that);case _AddGoalPeriodEvent() when addGoalPeriod != null:
return addGoalPeriod(_that);case _CreatePeriodSubGoalEvent() when createPeriodSubGoal != null:
return createPeriodSubGoal(_that);case _UpdateGoalSettingsEvent() when updateGoalSettings != null:
return updateGoalSettings(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchGoals,TResult Function()?  watchPremadeGoals,TResult Function( GoalCreationDto dto)?  createGoal,TResult Function( GoalUpdateDto dto)?  updateGoal,TResult Function( DeleteGoalDto dto)?  deleteGoal,TResult Function( GoalCompletionDto dto)?  triggerGoalCompletion,TResult Function( LinkTaskToGoalDto dto)?  linkTaskToGoal,TResult Function( LinkTaskToGoalDto dto)?  unlinkTaskFromGoal,TResult Function( ActivateGoalLinkedHabitDto dto)?  activateLinkedHabit,TResult Function()?  autoUnlockSubGoals,TResult Function( UnlockSubGoalEarlyDto dto)?  unlockSubGoalEarly,TResult Function( String infocardId)?  completeInfocard,TResult Function( AddGoalPeriodDto dto)?  addGoalPeriod,TResult Function( CreatePeriodSubGoalDto dto)?  createPeriodSubGoal,TResult Function( GoalSettingsUpdateDto dto)?  updateGoalSettings,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchGoalsEvent() when watchGoals != null:
return watchGoals();case _WatchPremadeGoalsEvent() when watchPremadeGoals != null:
return watchPremadeGoals();case _CreateGoalEvent() when createGoal != null:
return createGoal(_that.dto);case _UpdateGoalEvent() when updateGoal != null:
return updateGoal(_that.dto);case _DeleteGoalEvent() when deleteGoal != null:
return deleteGoal(_that.dto);case _TriggerGoalCompletionEvent() when triggerGoalCompletion != null:
return triggerGoalCompletion(_that.dto);case _LinkTaskToGoalEvent() when linkTaskToGoal != null:
return linkTaskToGoal(_that.dto);case _UnlinkTaskFromGoalEvent() when unlinkTaskFromGoal != null:
return unlinkTaskFromGoal(_that.dto);case _ActivateLinkedHabitEvent() when activateLinkedHabit != null:
return activateLinkedHabit(_that.dto);case _AutoUnlockSubGoalsEvent() when autoUnlockSubGoals != null:
return autoUnlockSubGoals();case _UnlockSubGoalEarlyEvent() when unlockSubGoalEarly != null:
return unlockSubGoalEarly(_that.dto);case _CompleteInfocardEvent() when completeInfocard != null:
return completeInfocard(_that.infocardId);case _AddGoalPeriodEvent() when addGoalPeriod != null:
return addGoalPeriod(_that.dto);case _CreatePeriodSubGoalEvent() when createPeriodSubGoal != null:
return createPeriodSubGoal(_that.dto);case _UpdateGoalSettingsEvent() when updateGoalSettings != null:
return updateGoalSettings(_that.dto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchGoals,required TResult Function()  watchPremadeGoals,required TResult Function( GoalCreationDto dto)  createGoal,required TResult Function( GoalUpdateDto dto)  updateGoal,required TResult Function( DeleteGoalDto dto)  deleteGoal,required TResult Function( GoalCompletionDto dto)  triggerGoalCompletion,required TResult Function( LinkTaskToGoalDto dto)  linkTaskToGoal,required TResult Function( LinkTaskToGoalDto dto)  unlinkTaskFromGoal,required TResult Function( ActivateGoalLinkedHabitDto dto)  activateLinkedHabit,required TResult Function()  autoUnlockSubGoals,required TResult Function( UnlockSubGoalEarlyDto dto)  unlockSubGoalEarly,required TResult Function( String infocardId)  completeInfocard,required TResult Function( AddGoalPeriodDto dto)  addGoalPeriod,required TResult Function( CreatePeriodSubGoalDto dto)  createPeriodSubGoal,required TResult Function( GoalSettingsUpdateDto dto)  updateGoalSettings,}) {final _that = this;
switch (_that) {
case _WatchGoalsEvent():
return watchGoals();case _WatchPremadeGoalsEvent():
return watchPremadeGoals();case _CreateGoalEvent():
return createGoal(_that.dto);case _UpdateGoalEvent():
return updateGoal(_that.dto);case _DeleteGoalEvent():
return deleteGoal(_that.dto);case _TriggerGoalCompletionEvent():
return triggerGoalCompletion(_that.dto);case _LinkTaskToGoalEvent():
return linkTaskToGoal(_that.dto);case _UnlinkTaskFromGoalEvent():
return unlinkTaskFromGoal(_that.dto);case _ActivateLinkedHabitEvent():
return activateLinkedHabit(_that.dto);case _AutoUnlockSubGoalsEvent():
return autoUnlockSubGoals();case _UnlockSubGoalEarlyEvent():
return unlockSubGoalEarly(_that.dto);case _CompleteInfocardEvent():
return completeInfocard(_that.infocardId);case _AddGoalPeriodEvent():
return addGoalPeriod(_that.dto);case _CreatePeriodSubGoalEvent():
return createPeriodSubGoal(_that.dto);case _UpdateGoalSettingsEvent():
return updateGoalSettings(_that.dto);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchGoals,TResult? Function()?  watchPremadeGoals,TResult? Function( GoalCreationDto dto)?  createGoal,TResult? Function( GoalUpdateDto dto)?  updateGoal,TResult? Function( DeleteGoalDto dto)?  deleteGoal,TResult? Function( GoalCompletionDto dto)?  triggerGoalCompletion,TResult? Function( LinkTaskToGoalDto dto)?  linkTaskToGoal,TResult? Function( LinkTaskToGoalDto dto)?  unlinkTaskFromGoal,TResult? Function( ActivateGoalLinkedHabitDto dto)?  activateLinkedHabit,TResult? Function()?  autoUnlockSubGoals,TResult? Function( UnlockSubGoalEarlyDto dto)?  unlockSubGoalEarly,TResult? Function( String infocardId)?  completeInfocard,TResult? Function( AddGoalPeriodDto dto)?  addGoalPeriod,TResult? Function( CreatePeriodSubGoalDto dto)?  createPeriodSubGoal,TResult? Function( GoalSettingsUpdateDto dto)?  updateGoalSettings,}) {final _that = this;
switch (_that) {
case _WatchGoalsEvent() when watchGoals != null:
return watchGoals();case _WatchPremadeGoalsEvent() when watchPremadeGoals != null:
return watchPremadeGoals();case _CreateGoalEvent() when createGoal != null:
return createGoal(_that.dto);case _UpdateGoalEvent() when updateGoal != null:
return updateGoal(_that.dto);case _DeleteGoalEvent() when deleteGoal != null:
return deleteGoal(_that.dto);case _TriggerGoalCompletionEvent() when triggerGoalCompletion != null:
return triggerGoalCompletion(_that.dto);case _LinkTaskToGoalEvent() when linkTaskToGoal != null:
return linkTaskToGoal(_that.dto);case _UnlinkTaskFromGoalEvent() when unlinkTaskFromGoal != null:
return unlinkTaskFromGoal(_that.dto);case _ActivateLinkedHabitEvent() when activateLinkedHabit != null:
return activateLinkedHabit(_that.dto);case _AutoUnlockSubGoalsEvent() when autoUnlockSubGoals != null:
return autoUnlockSubGoals();case _UnlockSubGoalEarlyEvent() when unlockSubGoalEarly != null:
return unlockSubGoalEarly(_that.dto);case _CompleteInfocardEvent() when completeInfocard != null:
return completeInfocard(_that.infocardId);case _AddGoalPeriodEvent() when addGoalPeriod != null:
return addGoalPeriod(_that.dto);case _CreatePeriodSubGoalEvent() when createPeriodSubGoal != null:
return createPeriodSubGoal(_that.dto);case _UpdateGoalSettingsEvent() when updateGoalSettings != null:
return updateGoalSettings(_that.dto);case _:
  return null;

}
}

}

/// @nodoc


class _WatchGoalsEvent implements GoalBlocEvent {
  const _WatchGoalsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchGoalsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalBlocEvent.watchGoals()';
}


}




/// @nodoc


class _WatchPremadeGoalsEvent implements GoalBlocEvent {
  const _WatchPremadeGoalsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchPremadeGoalsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalBlocEvent.watchPremadeGoals()';
}


}




/// @nodoc


class _CreateGoalEvent implements GoalBlocEvent {
  const _CreateGoalEvent(this.dto);
  

 final  GoalCreationDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateGoalEventCopyWith<_CreateGoalEvent> get copyWith => __$CreateGoalEventCopyWithImpl<_CreateGoalEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateGoalEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.createGoal(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$CreateGoalEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$CreateGoalEventCopyWith(_CreateGoalEvent value, $Res Function(_CreateGoalEvent) _then) = __$CreateGoalEventCopyWithImpl;
@useResult
$Res call({
 GoalCreationDto dto
});




}
/// @nodoc
class __$CreateGoalEventCopyWithImpl<$Res>
    implements _$CreateGoalEventCopyWith<$Res> {
  __$CreateGoalEventCopyWithImpl(this._self, this._then);

  final _CreateGoalEvent _self;
  final $Res Function(_CreateGoalEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_CreateGoalEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as GoalCreationDto,
  ));
}


}

/// @nodoc


class _UpdateGoalEvent implements GoalBlocEvent {
  const _UpdateGoalEvent(this.dto);
  

 final  GoalUpdateDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateGoalEventCopyWith<_UpdateGoalEvent> get copyWith => __$UpdateGoalEventCopyWithImpl<_UpdateGoalEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateGoalEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.updateGoal(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UpdateGoalEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$UpdateGoalEventCopyWith(_UpdateGoalEvent value, $Res Function(_UpdateGoalEvent) _then) = __$UpdateGoalEventCopyWithImpl;
@useResult
$Res call({
 GoalUpdateDto dto
});




}
/// @nodoc
class __$UpdateGoalEventCopyWithImpl<$Res>
    implements _$UpdateGoalEventCopyWith<$Res> {
  __$UpdateGoalEventCopyWithImpl(this._self, this._then);

  final _UpdateGoalEvent _self;
  final $Res Function(_UpdateGoalEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UpdateGoalEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as GoalUpdateDto,
  ));
}


}

/// @nodoc


class _DeleteGoalEvent implements GoalBlocEvent {
  const _DeleteGoalEvent(this.dto);
  

 final  DeleteGoalDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteGoalEventCopyWith<_DeleteGoalEvent> get copyWith => __$DeleteGoalEventCopyWithImpl<_DeleteGoalEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteGoalEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.deleteGoal(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$DeleteGoalEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$DeleteGoalEventCopyWith(_DeleteGoalEvent value, $Res Function(_DeleteGoalEvent) _then) = __$DeleteGoalEventCopyWithImpl;
@useResult
$Res call({
 DeleteGoalDto dto
});




}
/// @nodoc
class __$DeleteGoalEventCopyWithImpl<$Res>
    implements _$DeleteGoalEventCopyWith<$Res> {
  __$DeleteGoalEventCopyWithImpl(this._self, this._then);

  final _DeleteGoalEvent _self;
  final $Res Function(_DeleteGoalEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_DeleteGoalEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as DeleteGoalDto,
  ));
}


}

/// @nodoc


class _TriggerGoalCompletionEvent implements GoalBlocEvent {
  const _TriggerGoalCompletionEvent(this.dto);
  

 final  GoalCompletionDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriggerGoalCompletionEventCopyWith<_TriggerGoalCompletionEvent> get copyWith => __$TriggerGoalCompletionEventCopyWithImpl<_TriggerGoalCompletionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TriggerGoalCompletionEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.triggerGoalCompletion(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$TriggerGoalCompletionEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$TriggerGoalCompletionEventCopyWith(_TriggerGoalCompletionEvent value, $Res Function(_TriggerGoalCompletionEvent) _then) = __$TriggerGoalCompletionEventCopyWithImpl;
@useResult
$Res call({
 GoalCompletionDto dto
});




}
/// @nodoc
class __$TriggerGoalCompletionEventCopyWithImpl<$Res>
    implements _$TriggerGoalCompletionEventCopyWith<$Res> {
  __$TriggerGoalCompletionEventCopyWithImpl(this._self, this._then);

  final _TriggerGoalCompletionEvent _self;
  final $Res Function(_TriggerGoalCompletionEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_TriggerGoalCompletionEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as GoalCompletionDto,
  ));
}


}

/// @nodoc


class _LinkTaskToGoalEvent implements GoalBlocEvent {
  const _LinkTaskToGoalEvent(this.dto);
  

 final  LinkTaskToGoalDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkTaskToGoalEventCopyWith<_LinkTaskToGoalEvent> get copyWith => __$LinkTaskToGoalEventCopyWithImpl<_LinkTaskToGoalEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkTaskToGoalEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.linkTaskToGoal(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$LinkTaskToGoalEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$LinkTaskToGoalEventCopyWith(_LinkTaskToGoalEvent value, $Res Function(_LinkTaskToGoalEvent) _then) = __$LinkTaskToGoalEventCopyWithImpl;
@useResult
$Res call({
 LinkTaskToGoalDto dto
});




}
/// @nodoc
class __$LinkTaskToGoalEventCopyWithImpl<$Res>
    implements _$LinkTaskToGoalEventCopyWith<$Res> {
  __$LinkTaskToGoalEventCopyWithImpl(this._self, this._then);

  final _LinkTaskToGoalEvent _self;
  final $Res Function(_LinkTaskToGoalEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_LinkTaskToGoalEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as LinkTaskToGoalDto,
  ));
}


}

/// @nodoc


class _UnlinkTaskFromGoalEvent implements GoalBlocEvent {
  const _UnlinkTaskFromGoalEvent(this.dto);
  

 final  LinkTaskToGoalDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnlinkTaskFromGoalEventCopyWith<_UnlinkTaskFromGoalEvent> get copyWith => __$UnlinkTaskFromGoalEventCopyWithImpl<_UnlinkTaskFromGoalEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnlinkTaskFromGoalEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.unlinkTaskFromGoal(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UnlinkTaskFromGoalEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$UnlinkTaskFromGoalEventCopyWith(_UnlinkTaskFromGoalEvent value, $Res Function(_UnlinkTaskFromGoalEvent) _then) = __$UnlinkTaskFromGoalEventCopyWithImpl;
@useResult
$Res call({
 LinkTaskToGoalDto dto
});




}
/// @nodoc
class __$UnlinkTaskFromGoalEventCopyWithImpl<$Res>
    implements _$UnlinkTaskFromGoalEventCopyWith<$Res> {
  __$UnlinkTaskFromGoalEventCopyWithImpl(this._self, this._then);

  final _UnlinkTaskFromGoalEvent _self;
  final $Res Function(_UnlinkTaskFromGoalEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UnlinkTaskFromGoalEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as LinkTaskToGoalDto,
  ));
}


}

/// @nodoc


class _ActivateLinkedHabitEvent implements GoalBlocEvent {
  const _ActivateLinkedHabitEvent(this.dto);
  

 final  ActivateGoalLinkedHabitDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivateLinkedHabitEventCopyWith<_ActivateLinkedHabitEvent> get copyWith => __$ActivateLinkedHabitEventCopyWithImpl<_ActivateLinkedHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivateLinkedHabitEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.activateLinkedHabit(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$ActivateLinkedHabitEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$ActivateLinkedHabitEventCopyWith(_ActivateLinkedHabitEvent value, $Res Function(_ActivateLinkedHabitEvent) _then) = __$ActivateLinkedHabitEventCopyWithImpl;
@useResult
$Res call({
 ActivateGoalLinkedHabitDto dto
});




}
/// @nodoc
class __$ActivateLinkedHabitEventCopyWithImpl<$Res>
    implements _$ActivateLinkedHabitEventCopyWith<$Res> {
  __$ActivateLinkedHabitEventCopyWithImpl(this._self, this._then);

  final _ActivateLinkedHabitEvent _self;
  final $Res Function(_ActivateLinkedHabitEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_ActivateLinkedHabitEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as ActivateGoalLinkedHabitDto,
  ));
}


}

/// @nodoc


class _AutoUnlockSubGoalsEvent implements GoalBlocEvent {
  const _AutoUnlockSubGoalsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoUnlockSubGoalsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalBlocEvent.autoUnlockSubGoals()';
}


}




/// @nodoc


class _UnlockSubGoalEarlyEvent implements GoalBlocEvent {
  const _UnlockSubGoalEarlyEvent(this.dto);
  

 final  UnlockSubGoalEarlyDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnlockSubGoalEarlyEventCopyWith<_UnlockSubGoalEarlyEvent> get copyWith => __$UnlockSubGoalEarlyEventCopyWithImpl<_UnlockSubGoalEarlyEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnlockSubGoalEarlyEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.unlockSubGoalEarly(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UnlockSubGoalEarlyEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$UnlockSubGoalEarlyEventCopyWith(_UnlockSubGoalEarlyEvent value, $Res Function(_UnlockSubGoalEarlyEvent) _then) = __$UnlockSubGoalEarlyEventCopyWithImpl;
@useResult
$Res call({
 UnlockSubGoalEarlyDto dto
});




}
/// @nodoc
class __$UnlockSubGoalEarlyEventCopyWithImpl<$Res>
    implements _$UnlockSubGoalEarlyEventCopyWith<$Res> {
  __$UnlockSubGoalEarlyEventCopyWithImpl(this._self, this._then);

  final _UnlockSubGoalEarlyEvent _self;
  final $Res Function(_UnlockSubGoalEarlyEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UnlockSubGoalEarlyEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as UnlockSubGoalEarlyDto,
  ));
}


}

/// @nodoc


class _CompleteInfocardEvent implements GoalBlocEvent {
  const _CompleteInfocardEvent(this.infocardId);
  

 final  String infocardId;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteInfocardEventCopyWith<_CompleteInfocardEvent> get copyWith => __$CompleteInfocardEventCopyWithImpl<_CompleteInfocardEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteInfocardEvent&&(identical(other.infocardId, infocardId) || other.infocardId == infocardId));
}


@override
int get hashCode => Object.hash(runtimeType,infocardId);

@override
String toString() {
  return 'GoalBlocEvent.completeInfocard(infocardId: $infocardId)';
}


}

/// @nodoc
abstract mixin class _$CompleteInfocardEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$CompleteInfocardEventCopyWith(_CompleteInfocardEvent value, $Res Function(_CompleteInfocardEvent) _then) = __$CompleteInfocardEventCopyWithImpl;
@useResult
$Res call({
 String infocardId
});




}
/// @nodoc
class __$CompleteInfocardEventCopyWithImpl<$Res>
    implements _$CompleteInfocardEventCopyWith<$Res> {
  __$CompleteInfocardEventCopyWithImpl(this._self, this._then);

  final _CompleteInfocardEvent _self;
  final $Res Function(_CompleteInfocardEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? infocardId = null,}) {
  return _then(_CompleteInfocardEvent(
null == infocardId ? _self.infocardId : infocardId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddGoalPeriodEvent implements GoalBlocEvent {
  const _AddGoalPeriodEvent(this.dto);
  

 final  AddGoalPeriodDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddGoalPeriodEventCopyWith<_AddGoalPeriodEvent> get copyWith => __$AddGoalPeriodEventCopyWithImpl<_AddGoalPeriodEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddGoalPeriodEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.addGoalPeriod(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$AddGoalPeriodEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$AddGoalPeriodEventCopyWith(_AddGoalPeriodEvent value, $Res Function(_AddGoalPeriodEvent) _then) = __$AddGoalPeriodEventCopyWithImpl;
@useResult
$Res call({
 AddGoalPeriodDto dto
});




}
/// @nodoc
class __$AddGoalPeriodEventCopyWithImpl<$Res>
    implements _$AddGoalPeriodEventCopyWith<$Res> {
  __$AddGoalPeriodEventCopyWithImpl(this._self, this._then);

  final _AddGoalPeriodEvent _self;
  final $Res Function(_AddGoalPeriodEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_AddGoalPeriodEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as AddGoalPeriodDto,
  ));
}


}

/// @nodoc


class _CreatePeriodSubGoalEvent implements GoalBlocEvent {
  const _CreatePeriodSubGoalEvent(this.dto);
  

 final  CreatePeriodSubGoalDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePeriodSubGoalEventCopyWith<_CreatePeriodSubGoalEvent> get copyWith => __$CreatePeriodSubGoalEventCopyWithImpl<_CreatePeriodSubGoalEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePeriodSubGoalEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.createPeriodSubGoal(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$CreatePeriodSubGoalEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$CreatePeriodSubGoalEventCopyWith(_CreatePeriodSubGoalEvent value, $Res Function(_CreatePeriodSubGoalEvent) _then) = __$CreatePeriodSubGoalEventCopyWithImpl;
@useResult
$Res call({
 CreatePeriodSubGoalDto dto
});




}
/// @nodoc
class __$CreatePeriodSubGoalEventCopyWithImpl<$Res>
    implements _$CreatePeriodSubGoalEventCopyWith<$Res> {
  __$CreatePeriodSubGoalEventCopyWithImpl(this._self, this._then);

  final _CreatePeriodSubGoalEvent _self;
  final $Res Function(_CreatePeriodSubGoalEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_CreatePeriodSubGoalEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as CreatePeriodSubGoalDto,
  ));
}


}

/// @nodoc


class _UpdateGoalSettingsEvent implements GoalBlocEvent {
  const _UpdateGoalSettingsEvent(this.dto);
  

 final  GoalSettingsUpdateDto dto;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateGoalSettingsEventCopyWith<_UpdateGoalSettingsEvent> get copyWith => __$UpdateGoalSettingsEventCopyWithImpl<_UpdateGoalSettingsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateGoalSettingsEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'GoalBlocEvent.updateGoalSettings(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UpdateGoalSettingsEventCopyWith<$Res> implements $GoalBlocEventCopyWith<$Res> {
  factory _$UpdateGoalSettingsEventCopyWith(_UpdateGoalSettingsEvent value, $Res Function(_UpdateGoalSettingsEvent) _then) = __$UpdateGoalSettingsEventCopyWithImpl;
@useResult
$Res call({
 GoalSettingsUpdateDto dto
});




}
/// @nodoc
class __$UpdateGoalSettingsEventCopyWithImpl<$Res>
    implements _$UpdateGoalSettingsEventCopyWith<$Res> {
  __$UpdateGoalSettingsEventCopyWithImpl(this._self, this._then);

  final _UpdateGoalSettingsEvent _self;
  final $Res Function(_UpdateGoalSettingsEvent) _then;

/// Create a copy of GoalBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UpdateGoalSettingsEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as GoalSettingsUpdateDto,
  ));
}


}

/// @nodoc
mixin _$GoalBlocState {

 List<Goal> get allGoals; List<PremadeGoal> get premadeGoals; GoalBlocStatus get status;
/// Create a copy of GoalBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalBlocStateCopyWith<GoalBlocState> get copyWith => _$GoalBlocStateCopyWithImpl<GoalBlocState>(this as GoalBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalBlocState&&const DeepCollectionEquality().equals(other.allGoals, allGoals)&&const DeepCollectionEquality().equals(other.premadeGoals, premadeGoals)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(allGoals),const DeepCollectionEquality().hash(premadeGoals),status);

@override
String toString() {
  return 'GoalBlocState(allGoals: $allGoals, premadeGoals: $premadeGoals, status: $status)';
}


}

/// @nodoc
abstract mixin class $GoalBlocStateCopyWith<$Res>  {
  factory $GoalBlocStateCopyWith(GoalBlocState value, $Res Function(GoalBlocState) _then) = _$GoalBlocStateCopyWithImpl;
@useResult
$Res call({
 List<Goal> allGoals, List<PremadeGoal> premadeGoals, GoalBlocStatus status
});




}
/// @nodoc
class _$GoalBlocStateCopyWithImpl<$Res>
    implements $GoalBlocStateCopyWith<$Res> {
  _$GoalBlocStateCopyWithImpl(this._self, this._then);

  final GoalBlocState _self;
  final $Res Function(GoalBlocState) _then;

/// Create a copy of GoalBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allGoals = null,Object? premadeGoals = null,Object? status = null,}) {
  return _then(_self.copyWith(
allGoals: null == allGoals ? _self.allGoals : allGoals // ignore: cast_nullable_to_non_nullable
as List<Goal>,premadeGoals: null == premadeGoals ? _self.premadeGoals : premadeGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoal>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GoalBlocStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [GoalBlocState].
extension GoalBlocStatePatterns on GoalBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoalBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoalBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoalBlocState value)  $default,){
final _that = this;
switch (_that) {
case _GoalBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoalBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _GoalBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Goal> allGoals,  List<PremadeGoal> premadeGoals,  GoalBlocStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoalBlocState() when $default != null:
return $default(_that.allGoals,_that.premadeGoals,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Goal> allGoals,  List<PremadeGoal> premadeGoals,  GoalBlocStatus status)  $default,) {final _that = this;
switch (_that) {
case _GoalBlocState():
return $default(_that.allGoals,_that.premadeGoals,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Goal> allGoals,  List<PremadeGoal> premadeGoals,  GoalBlocStatus status)?  $default,) {final _that = this;
switch (_that) {
case _GoalBlocState() when $default != null:
return $default(_that.allGoals,_that.premadeGoals,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _GoalBlocState implements GoalBlocState {
  const _GoalBlocState({final  List<Goal> allGoals = const [], final  List<PremadeGoal> premadeGoals = const [], this.status = GoalBlocStatus.loading}): _allGoals = allGoals,_premadeGoals = premadeGoals;
  

 final  List<Goal> _allGoals;
@override@JsonKey() List<Goal> get allGoals {
  if (_allGoals is EqualUnmodifiableListView) return _allGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allGoals);
}

 final  List<PremadeGoal> _premadeGoals;
@override@JsonKey() List<PremadeGoal> get premadeGoals {
  if (_premadeGoals is EqualUnmodifiableListView) return _premadeGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_premadeGoals);
}

@override@JsonKey() final  GoalBlocStatus status;

/// Create a copy of GoalBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalBlocStateCopyWith<_GoalBlocState> get copyWith => __$GoalBlocStateCopyWithImpl<_GoalBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalBlocState&&const DeepCollectionEquality().equals(other._allGoals, _allGoals)&&const DeepCollectionEquality().equals(other._premadeGoals, _premadeGoals)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_allGoals),const DeepCollectionEquality().hash(_premadeGoals),status);

@override
String toString() {
  return 'GoalBlocState(allGoals: $allGoals, premadeGoals: $premadeGoals, status: $status)';
}


}

/// @nodoc
abstract mixin class _$GoalBlocStateCopyWith<$Res> implements $GoalBlocStateCopyWith<$Res> {
  factory _$GoalBlocStateCopyWith(_GoalBlocState value, $Res Function(_GoalBlocState) _then) = __$GoalBlocStateCopyWithImpl;
@override @useResult
$Res call({
 List<Goal> allGoals, List<PremadeGoal> premadeGoals, GoalBlocStatus status
});




}
/// @nodoc
class __$GoalBlocStateCopyWithImpl<$Res>
    implements _$GoalBlocStateCopyWith<$Res> {
  __$GoalBlocStateCopyWithImpl(this._self, this._then);

  final _GoalBlocState _self;
  final $Res Function(_GoalBlocState) _then;

/// Create a copy of GoalBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allGoals = null,Object? premadeGoals = null,Object? status = null,}) {
  return _then(_GoalBlocState(
allGoals: null == allGoals ? _self._allGoals : allGoals // ignore: cast_nullable_to_non_nullable
as List<Goal>,premadeGoals: null == premadeGoals ? _self._premadeGoals : premadeGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoal>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GoalBlocStatus,
  ));
}


}

// dart format on
