// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_creation_wizard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GoalCreationWizardEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalCreationWizardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalCreationWizardEvent()';
}


}

/// @nodoc
class $GoalCreationWizardEventCopyWith<$Res>  {
$GoalCreationWizardEventCopyWith(GoalCreationWizardEvent _, $Res Function(GoalCreationWizardEvent) __);
}


/// Adds pattern-matching-related methods to [GoalCreationWizardEvent].
extension GoalCreationWizardEventPatterns on GoalCreationWizardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NextPageEvent value)?  nextPage,TResult Function( _PreviousPageEvent value)?  previousPage,TResult Function( _UpdateGoalIdeaEvent value)?  updateGoalIdea,TResult Function( _UpdateMotivationEvent value)?  updateMotivation,TResult Function( _UpdateDesiredOutcomeEvent value)?  updateDesiredOutcome,TResult Function( _UpdateTimeHorizonEvent value)?  updateTimeHorizon,TResult Function( _UpdateMilestoneNameEvent value)?  updateMilestoneName,TResult Function( _UpdateMilestoneDescriptionEvent value)?  updateMilestoneDescription,TResult Function( _RemoveMilestoneEvent value)?  removeMilestone,TResult Function( _RestoreMilestoneEvent value)?  restoreMilestone,TResult Function( _ToggleWeeklyRetrospectionEvent value)?  toggleWeeklyRetrospection,TResult Function( _ToggleMonthlyRetrospectionEvent value)?  toggleMonthlyRetrospection,TResult Function( _UpdateReminderTimeEvent value)?  updateReminderTime,TResult Function( _ClearNotificationDeniedModalEvent value)?  clearNotificationDeniedModal,TResult Function( _SubmitGoalEvent value)?  submitGoal,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NextPageEvent() when nextPage != null:
return nextPage(_that);case _PreviousPageEvent() when previousPage != null:
return previousPage(_that);case _UpdateGoalIdeaEvent() when updateGoalIdea != null:
return updateGoalIdea(_that);case _UpdateMotivationEvent() when updateMotivation != null:
return updateMotivation(_that);case _UpdateDesiredOutcomeEvent() when updateDesiredOutcome != null:
return updateDesiredOutcome(_that);case _UpdateTimeHorizonEvent() when updateTimeHorizon != null:
return updateTimeHorizon(_that);case _UpdateMilestoneNameEvent() when updateMilestoneName != null:
return updateMilestoneName(_that);case _UpdateMilestoneDescriptionEvent() when updateMilestoneDescription != null:
return updateMilestoneDescription(_that);case _RemoveMilestoneEvent() when removeMilestone != null:
return removeMilestone(_that);case _RestoreMilestoneEvent() when restoreMilestone != null:
return restoreMilestone(_that);case _ToggleWeeklyRetrospectionEvent() when toggleWeeklyRetrospection != null:
return toggleWeeklyRetrospection(_that);case _ToggleMonthlyRetrospectionEvent() when toggleMonthlyRetrospection != null:
return toggleMonthlyRetrospection(_that);case _UpdateReminderTimeEvent() when updateReminderTime != null:
return updateReminderTime(_that);case _ClearNotificationDeniedModalEvent() when clearNotificationDeniedModal != null:
return clearNotificationDeniedModal(_that);case _SubmitGoalEvent() when submitGoal != null:
return submitGoal(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NextPageEvent value)  nextPage,required TResult Function( _PreviousPageEvent value)  previousPage,required TResult Function( _UpdateGoalIdeaEvent value)  updateGoalIdea,required TResult Function( _UpdateMotivationEvent value)  updateMotivation,required TResult Function( _UpdateDesiredOutcomeEvent value)  updateDesiredOutcome,required TResult Function( _UpdateTimeHorizonEvent value)  updateTimeHorizon,required TResult Function( _UpdateMilestoneNameEvent value)  updateMilestoneName,required TResult Function( _UpdateMilestoneDescriptionEvent value)  updateMilestoneDescription,required TResult Function( _RemoveMilestoneEvent value)  removeMilestone,required TResult Function( _RestoreMilestoneEvent value)  restoreMilestone,required TResult Function( _ToggleWeeklyRetrospectionEvent value)  toggleWeeklyRetrospection,required TResult Function( _ToggleMonthlyRetrospectionEvent value)  toggleMonthlyRetrospection,required TResult Function( _UpdateReminderTimeEvent value)  updateReminderTime,required TResult Function( _ClearNotificationDeniedModalEvent value)  clearNotificationDeniedModal,required TResult Function( _SubmitGoalEvent value)  submitGoal,}){
final _that = this;
switch (_that) {
case _NextPageEvent():
return nextPage(_that);case _PreviousPageEvent():
return previousPage(_that);case _UpdateGoalIdeaEvent():
return updateGoalIdea(_that);case _UpdateMotivationEvent():
return updateMotivation(_that);case _UpdateDesiredOutcomeEvent():
return updateDesiredOutcome(_that);case _UpdateTimeHorizonEvent():
return updateTimeHorizon(_that);case _UpdateMilestoneNameEvent():
return updateMilestoneName(_that);case _UpdateMilestoneDescriptionEvent():
return updateMilestoneDescription(_that);case _RemoveMilestoneEvent():
return removeMilestone(_that);case _RestoreMilestoneEvent():
return restoreMilestone(_that);case _ToggleWeeklyRetrospectionEvent():
return toggleWeeklyRetrospection(_that);case _ToggleMonthlyRetrospectionEvent():
return toggleMonthlyRetrospection(_that);case _UpdateReminderTimeEvent():
return updateReminderTime(_that);case _ClearNotificationDeniedModalEvent():
return clearNotificationDeniedModal(_that);case _SubmitGoalEvent():
return submitGoal(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NextPageEvent value)?  nextPage,TResult? Function( _PreviousPageEvent value)?  previousPage,TResult? Function( _UpdateGoalIdeaEvent value)?  updateGoalIdea,TResult? Function( _UpdateMotivationEvent value)?  updateMotivation,TResult? Function( _UpdateDesiredOutcomeEvent value)?  updateDesiredOutcome,TResult? Function( _UpdateTimeHorizonEvent value)?  updateTimeHorizon,TResult? Function( _UpdateMilestoneNameEvent value)?  updateMilestoneName,TResult? Function( _UpdateMilestoneDescriptionEvent value)?  updateMilestoneDescription,TResult? Function( _RemoveMilestoneEvent value)?  removeMilestone,TResult? Function( _RestoreMilestoneEvent value)?  restoreMilestone,TResult? Function( _ToggleWeeklyRetrospectionEvent value)?  toggleWeeklyRetrospection,TResult? Function( _ToggleMonthlyRetrospectionEvent value)?  toggleMonthlyRetrospection,TResult? Function( _UpdateReminderTimeEvent value)?  updateReminderTime,TResult? Function( _ClearNotificationDeniedModalEvent value)?  clearNotificationDeniedModal,TResult? Function( _SubmitGoalEvent value)?  submitGoal,}){
final _that = this;
switch (_that) {
case _NextPageEvent() when nextPage != null:
return nextPage(_that);case _PreviousPageEvent() when previousPage != null:
return previousPage(_that);case _UpdateGoalIdeaEvent() when updateGoalIdea != null:
return updateGoalIdea(_that);case _UpdateMotivationEvent() when updateMotivation != null:
return updateMotivation(_that);case _UpdateDesiredOutcomeEvent() when updateDesiredOutcome != null:
return updateDesiredOutcome(_that);case _UpdateTimeHorizonEvent() when updateTimeHorizon != null:
return updateTimeHorizon(_that);case _UpdateMilestoneNameEvent() when updateMilestoneName != null:
return updateMilestoneName(_that);case _UpdateMilestoneDescriptionEvent() when updateMilestoneDescription != null:
return updateMilestoneDescription(_that);case _RemoveMilestoneEvent() when removeMilestone != null:
return removeMilestone(_that);case _RestoreMilestoneEvent() when restoreMilestone != null:
return restoreMilestone(_that);case _ToggleWeeklyRetrospectionEvent() when toggleWeeklyRetrospection != null:
return toggleWeeklyRetrospection(_that);case _ToggleMonthlyRetrospectionEvent() when toggleMonthlyRetrospection != null:
return toggleMonthlyRetrospection(_that);case _UpdateReminderTimeEvent() when updateReminderTime != null:
return updateReminderTime(_that);case _ClearNotificationDeniedModalEvent() when clearNotificationDeniedModal != null:
return clearNotificationDeniedModal(_that);case _SubmitGoalEvent() when submitGoal != null:
return submitGoal(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  nextPage,TResult Function()?  previousPage,TResult Function( String name,  String description)?  updateGoalIdea,TResult Function( String motivation)?  updateMotivation,TResult Function( String desiredOutcome)?  updateDesiredOutcome,TResult Function( int durationCount,  TimePeriodType periodType,  DateTime startDate)?  updateTimeHorizon,TResult Function( int index,  String name)?  updateMilestoneName,TResult Function( int index,  String description)?  updateMilestoneDescription,TResult Function( int index)?  removeMilestone,TResult Function( int index)?  restoreMilestone,TResult Function( bool enabled)?  toggleWeeklyRetrospection,TResult Function( bool enabled)?  toggleMonthlyRetrospection,TResult Function( int minuteOfDay)?  updateReminderTime,TResult Function()?  clearNotificationDeniedModal,TResult Function()?  submitGoal,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NextPageEvent() when nextPage != null:
return nextPage();case _PreviousPageEvent() when previousPage != null:
return previousPage();case _UpdateGoalIdeaEvent() when updateGoalIdea != null:
return updateGoalIdea(_that.name,_that.description);case _UpdateMotivationEvent() when updateMotivation != null:
return updateMotivation(_that.motivation);case _UpdateDesiredOutcomeEvent() when updateDesiredOutcome != null:
return updateDesiredOutcome(_that.desiredOutcome);case _UpdateTimeHorizonEvent() when updateTimeHorizon != null:
return updateTimeHorizon(_that.durationCount,_that.periodType,_that.startDate);case _UpdateMilestoneNameEvent() when updateMilestoneName != null:
return updateMilestoneName(_that.index,_that.name);case _UpdateMilestoneDescriptionEvent() when updateMilestoneDescription != null:
return updateMilestoneDescription(_that.index,_that.description);case _RemoveMilestoneEvent() when removeMilestone != null:
return removeMilestone(_that.index);case _RestoreMilestoneEvent() when restoreMilestone != null:
return restoreMilestone(_that.index);case _ToggleWeeklyRetrospectionEvent() when toggleWeeklyRetrospection != null:
return toggleWeeklyRetrospection(_that.enabled);case _ToggleMonthlyRetrospectionEvent() when toggleMonthlyRetrospection != null:
return toggleMonthlyRetrospection(_that.enabled);case _UpdateReminderTimeEvent() when updateReminderTime != null:
return updateReminderTime(_that.minuteOfDay);case _ClearNotificationDeniedModalEvent() when clearNotificationDeniedModal != null:
return clearNotificationDeniedModal();case _SubmitGoalEvent() when submitGoal != null:
return submitGoal();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  nextPage,required TResult Function()  previousPage,required TResult Function( String name,  String description)  updateGoalIdea,required TResult Function( String motivation)  updateMotivation,required TResult Function( String desiredOutcome)  updateDesiredOutcome,required TResult Function( int durationCount,  TimePeriodType periodType,  DateTime startDate)  updateTimeHorizon,required TResult Function( int index,  String name)  updateMilestoneName,required TResult Function( int index,  String description)  updateMilestoneDescription,required TResult Function( int index)  removeMilestone,required TResult Function( int index)  restoreMilestone,required TResult Function( bool enabled)  toggleWeeklyRetrospection,required TResult Function( bool enabled)  toggleMonthlyRetrospection,required TResult Function( int minuteOfDay)  updateReminderTime,required TResult Function()  clearNotificationDeniedModal,required TResult Function()  submitGoal,}) {final _that = this;
switch (_that) {
case _NextPageEvent():
return nextPage();case _PreviousPageEvent():
return previousPage();case _UpdateGoalIdeaEvent():
return updateGoalIdea(_that.name,_that.description);case _UpdateMotivationEvent():
return updateMotivation(_that.motivation);case _UpdateDesiredOutcomeEvent():
return updateDesiredOutcome(_that.desiredOutcome);case _UpdateTimeHorizonEvent():
return updateTimeHorizon(_that.durationCount,_that.periodType,_that.startDate);case _UpdateMilestoneNameEvent():
return updateMilestoneName(_that.index,_that.name);case _UpdateMilestoneDescriptionEvent():
return updateMilestoneDescription(_that.index,_that.description);case _RemoveMilestoneEvent():
return removeMilestone(_that.index);case _RestoreMilestoneEvent():
return restoreMilestone(_that.index);case _ToggleWeeklyRetrospectionEvent():
return toggleWeeklyRetrospection(_that.enabled);case _ToggleMonthlyRetrospectionEvent():
return toggleMonthlyRetrospection(_that.enabled);case _UpdateReminderTimeEvent():
return updateReminderTime(_that.minuteOfDay);case _ClearNotificationDeniedModalEvent():
return clearNotificationDeniedModal();case _SubmitGoalEvent():
return submitGoal();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  nextPage,TResult? Function()?  previousPage,TResult? Function( String name,  String description)?  updateGoalIdea,TResult? Function( String motivation)?  updateMotivation,TResult? Function( String desiredOutcome)?  updateDesiredOutcome,TResult? Function( int durationCount,  TimePeriodType periodType,  DateTime startDate)?  updateTimeHorizon,TResult? Function( int index,  String name)?  updateMilestoneName,TResult? Function( int index,  String description)?  updateMilestoneDescription,TResult? Function( int index)?  removeMilestone,TResult? Function( int index)?  restoreMilestone,TResult? Function( bool enabled)?  toggleWeeklyRetrospection,TResult? Function( bool enabled)?  toggleMonthlyRetrospection,TResult? Function( int minuteOfDay)?  updateReminderTime,TResult? Function()?  clearNotificationDeniedModal,TResult? Function()?  submitGoal,}) {final _that = this;
switch (_that) {
case _NextPageEvent() when nextPage != null:
return nextPage();case _PreviousPageEvent() when previousPage != null:
return previousPage();case _UpdateGoalIdeaEvent() when updateGoalIdea != null:
return updateGoalIdea(_that.name,_that.description);case _UpdateMotivationEvent() when updateMotivation != null:
return updateMotivation(_that.motivation);case _UpdateDesiredOutcomeEvent() when updateDesiredOutcome != null:
return updateDesiredOutcome(_that.desiredOutcome);case _UpdateTimeHorizonEvent() when updateTimeHorizon != null:
return updateTimeHorizon(_that.durationCount,_that.periodType,_that.startDate);case _UpdateMilestoneNameEvent() when updateMilestoneName != null:
return updateMilestoneName(_that.index,_that.name);case _UpdateMilestoneDescriptionEvent() when updateMilestoneDescription != null:
return updateMilestoneDescription(_that.index,_that.description);case _RemoveMilestoneEvent() when removeMilestone != null:
return removeMilestone(_that.index);case _RestoreMilestoneEvent() when restoreMilestone != null:
return restoreMilestone(_that.index);case _ToggleWeeklyRetrospectionEvent() when toggleWeeklyRetrospection != null:
return toggleWeeklyRetrospection(_that.enabled);case _ToggleMonthlyRetrospectionEvent() when toggleMonthlyRetrospection != null:
return toggleMonthlyRetrospection(_that.enabled);case _UpdateReminderTimeEvent() when updateReminderTime != null:
return updateReminderTime(_that.minuteOfDay);case _ClearNotificationDeniedModalEvent() when clearNotificationDeniedModal != null:
return clearNotificationDeniedModal();case _SubmitGoalEvent() when submitGoal != null:
return submitGoal();case _:
  return null;

}
}

}

/// @nodoc


class _NextPageEvent implements GoalCreationWizardEvent {
  const _NextPageEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextPageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalCreationWizardEvent.nextPage()';
}


}




/// @nodoc


class _PreviousPageEvent implements GoalCreationWizardEvent {
  const _PreviousPageEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviousPageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalCreationWizardEvent.previousPage()';
}


}




/// @nodoc


class _UpdateGoalIdeaEvent implements GoalCreationWizardEvent {
  const _UpdateGoalIdeaEvent({required this.name, required this.description});
  

 final  String name;
 final  String description;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateGoalIdeaEventCopyWith<_UpdateGoalIdeaEvent> get copyWith => __$UpdateGoalIdeaEventCopyWithImpl<_UpdateGoalIdeaEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateGoalIdeaEvent&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,name,description);

@override
String toString() {
  return 'GoalCreationWizardEvent.updateGoalIdea(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$UpdateGoalIdeaEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$UpdateGoalIdeaEventCopyWith(_UpdateGoalIdeaEvent value, $Res Function(_UpdateGoalIdeaEvent) _then) = __$UpdateGoalIdeaEventCopyWithImpl;
@useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class __$UpdateGoalIdeaEventCopyWithImpl<$Res>
    implements _$UpdateGoalIdeaEventCopyWith<$Res> {
  __$UpdateGoalIdeaEventCopyWithImpl(this._self, this._then);

  final _UpdateGoalIdeaEvent _self;
  final $Res Function(_UpdateGoalIdeaEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,}) {
  return _then(_UpdateGoalIdeaEvent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateMotivationEvent implements GoalCreationWizardEvent {
  const _UpdateMotivationEvent(this.motivation);
  

 final  String motivation;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateMotivationEventCopyWith<_UpdateMotivationEvent> get copyWith => __$UpdateMotivationEventCopyWithImpl<_UpdateMotivationEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateMotivationEvent&&(identical(other.motivation, motivation) || other.motivation == motivation));
}


@override
int get hashCode => Object.hash(runtimeType,motivation);

@override
String toString() {
  return 'GoalCreationWizardEvent.updateMotivation(motivation: $motivation)';
}


}

/// @nodoc
abstract mixin class _$UpdateMotivationEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$UpdateMotivationEventCopyWith(_UpdateMotivationEvent value, $Res Function(_UpdateMotivationEvent) _then) = __$UpdateMotivationEventCopyWithImpl;
@useResult
$Res call({
 String motivation
});




}
/// @nodoc
class __$UpdateMotivationEventCopyWithImpl<$Res>
    implements _$UpdateMotivationEventCopyWith<$Res> {
  __$UpdateMotivationEventCopyWithImpl(this._self, this._then);

  final _UpdateMotivationEvent _self;
  final $Res Function(_UpdateMotivationEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? motivation = null,}) {
  return _then(_UpdateMotivationEvent(
null == motivation ? _self.motivation : motivation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateDesiredOutcomeEvent implements GoalCreationWizardEvent {
  const _UpdateDesiredOutcomeEvent(this.desiredOutcome);
  

 final  String desiredOutcome;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateDesiredOutcomeEventCopyWith<_UpdateDesiredOutcomeEvent> get copyWith => __$UpdateDesiredOutcomeEventCopyWithImpl<_UpdateDesiredOutcomeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateDesiredOutcomeEvent&&(identical(other.desiredOutcome, desiredOutcome) || other.desiredOutcome == desiredOutcome));
}


@override
int get hashCode => Object.hash(runtimeType,desiredOutcome);

@override
String toString() {
  return 'GoalCreationWizardEvent.updateDesiredOutcome(desiredOutcome: $desiredOutcome)';
}


}

/// @nodoc
abstract mixin class _$UpdateDesiredOutcomeEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$UpdateDesiredOutcomeEventCopyWith(_UpdateDesiredOutcomeEvent value, $Res Function(_UpdateDesiredOutcomeEvent) _then) = __$UpdateDesiredOutcomeEventCopyWithImpl;
@useResult
$Res call({
 String desiredOutcome
});




}
/// @nodoc
class __$UpdateDesiredOutcomeEventCopyWithImpl<$Res>
    implements _$UpdateDesiredOutcomeEventCopyWith<$Res> {
  __$UpdateDesiredOutcomeEventCopyWithImpl(this._self, this._then);

  final _UpdateDesiredOutcomeEvent _self;
  final $Res Function(_UpdateDesiredOutcomeEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? desiredOutcome = null,}) {
  return _then(_UpdateDesiredOutcomeEvent(
null == desiredOutcome ? _self.desiredOutcome : desiredOutcome // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateTimeHorizonEvent implements GoalCreationWizardEvent {
  const _UpdateTimeHorizonEvent({required this.durationCount, required this.periodType, required this.startDate});
  

 final  int durationCount;
 final  TimePeriodType periodType;
 final  DateTime startDate;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateTimeHorizonEventCopyWith<_UpdateTimeHorizonEvent> get copyWith => __$UpdateTimeHorizonEventCopyWithImpl<_UpdateTimeHorizonEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateTimeHorizonEvent&&(identical(other.durationCount, durationCount) || other.durationCount == durationCount)&&(identical(other.periodType, periodType) || other.periodType == periodType)&&(identical(other.startDate, startDate) || other.startDate == startDate));
}


@override
int get hashCode => Object.hash(runtimeType,durationCount,periodType,startDate);

@override
String toString() {
  return 'GoalCreationWizardEvent.updateTimeHorizon(durationCount: $durationCount, periodType: $periodType, startDate: $startDate)';
}


}

/// @nodoc
abstract mixin class _$UpdateTimeHorizonEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$UpdateTimeHorizonEventCopyWith(_UpdateTimeHorizonEvent value, $Res Function(_UpdateTimeHorizonEvent) _then) = __$UpdateTimeHorizonEventCopyWithImpl;
@useResult
$Res call({
 int durationCount, TimePeriodType periodType, DateTime startDate
});




}
/// @nodoc
class __$UpdateTimeHorizonEventCopyWithImpl<$Res>
    implements _$UpdateTimeHorizonEventCopyWith<$Res> {
  __$UpdateTimeHorizonEventCopyWithImpl(this._self, this._then);

  final _UpdateTimeHorizonEvent _self;
  final $Res Function(_UpdateTimeHorizonEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? durationCount = null,Object? periodType = null,Object? startDate = null,}) {
  return _then(_UpdateTimeHorizonEvent(
durationCount: null == durationCount ? _self.durationCount : durationCount // ignore: cast_nullable_to_non_nullable
as int,periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class _UpdateMilestoneNameEvent implements GoalCreationWizardEvent {
  const _UpdateMilestoneNameEvent({required this.index, required this.name});
  

 final  int index;
 final  String name;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateMilestoneNameEventCopyWith<_UpdateMilestoneNameEvent> get copyWith => __$UpdateMilestoneNameEventCopyWithImpl<_UpdateMilestoneNameEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateMilestoneNameEvent&&(identical(other.index, index) || other.index == index)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,index,name);

@override
String toString() {
  return 'GoalCreationWizardEvent.updateMilestoneName(index: $index, name: $name)';
}


}

/// @nodoc
abstract mixin class _$UpdateMilestoneNameEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$UpdateMilestoneNameEventCopyWith(_UpdateMilestoneNameEvent value, $Res Function(_UpdateMilestoneNameEvent) _then) = __$UpdateMilestoneNameEventCopyWithImpl;
@useResult
$Res call({
 int index, String name
});




}
/// @nodoc
class __$UpdateMilestoneNameEventCopyWithImpl<$Res>
    implements _$UpdateMilestoneNameEventCopyWith<$Res> {
  __$UpdateMilestoneNameEventCopyWithImpl(this._self, this._then);

  final _UpdateMilestoneNameEvent _self;
  final $Res Function(_UpdateMilestoneNameEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,Object? name = null,}) {
  return _then(_UpdateMilestoneNameEvent(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateMilestoneDescriptionEvent implements GoalCreationWizardEvent {
  const _UpdateMilestoneDescriptionEvent({required this.index, required this.description});
  

 final  int index;
 final  String description;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateMilestoneDescriptionEventCopyWith<_UpdateMilestoneDescriptionEvent> get copyWith => __$UpdateMilestoneDescriptionEventCopyWithImpl<_UpdateMilestoneDescriptionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateMilestoneDescriptionEvent&&(identical(other.index, index) || other.index == index)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,index,description);

@override
String toString() {
  return 'GoalCreationWizardEvent.updateMilestoneDescription(index: $index, description: $description)';
}


}

/// @nodoc
abstract mixin class _$UpdateMilestoneDescriptionEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$UpdateMilestoneDescriptionEventCopyWith(_UpdateMilestoneDescriptionEvent value, $Res Function(_UpdateMilestoneDescriptionEvent) _then) = __$UpdateMilestoneDescriptionEventCopyWithImpl;
@useResult
$Res call({
 int index, String description
});




}
/// @nodoc
class __$UpdateMilestoneDescriptionEventCopyWithImpl<$Res>
    implements _$UpdateMilestoneDescriptionEventCopyWith<$Res> {
  __$UpdateMilestoneDescriptionEventCopyWithImpl(this._self, this._then);

  final _UpdateMilestoneDescriptionEvent _self;
  final $Res Function(_UpdateMilestoneDescriptionEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,Object? description = null,}) {
  return _then(_UpdateMilestoneDescriptionEvent(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RemoveMilestoneEvent implements GoalCreationWizardEvent {
  const _RemoveMilestoneEvent(this.index);
  

 final  int index;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveMilestoneEventCopyWith<_RemoveMilestoneEvent> get copyWith => __$RemoveMilestoneEventCopyWithImpl<_RemoveMilestoneEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveMilestoneEvent&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'GoalCreationWizardEvent.removeMilestone(index: $index)';
}


}

/// @nodoc
abstract mixin class _$RemoveMilestoneEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$RemoveMilestoneEventCopyWith(_RemoveMilestoneEvent value, $Res Function(_RemoveMilestoneEvent) _then) = __$RemoveMilestoneEventCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$RemoveMilestoneEventCopyWithImpl<$Res>
    implements _$RemoveMilestoneEventCopyWith<$Res> {
  __$RemoveMilestoneEventCopyWithImpl(this._self, this._then);

  final _RemoveMilestoneEvent _self;
  final $Res Function(_RemoveMilestoneEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_RemoveMilestoneEvent(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _RestoreMilestoneEvent implements GoalCreationWizardEvent {
  const _RestoreMilestoneEvent(this.index);
  

 final  int index;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestoreMilestoneEventCopyWith<_RestoreMilestoneEvent> get copyWith => __$RestoreMilestoneEventCopyWithImpl<_RestoreMilestoneEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestoreMilestoneEvent&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'GoalCreationWizardEvent.restoreMilestone(index: $index)';
}


}

/// @nodoc
abstract mixin class _$RestoreMilestoneEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$RestoreMilestoneEventCopyWith(_RestoreMilestoneEvent value, $Res Function(_RestoreMilestoneEvent) _then) = __$RestoreMilestoneEventCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$RestoreMilestoneEventCopyWithImpl<$Res>
    implements _$RestoreMilestoneEventCopyWith<$Res> {
  __$RestoreMilestoneEventCopyWithImpl(this._self, this._then);

  final _RestoreMilestoneEvent _self;
  final $Res Function(_RestoreMilestoneEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_RestoreMilestoneEvent(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ToggleWeeklyRetrospectionEvent implements GoalCreationWizardEvent {
  const _ToggleWeeklyRetrospectionEvent({required this.enabled});
  

 final  bool enabled;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleWeeklyRetrospectionEventCopyWith<_ToggleWeeklyRetrospectionEvent> get copyWith => __$ToggleWeeklyRetrospectionEventCopyWithImpl<_ToggleWeeklyRetrospectionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleWeeklyRetrospectionEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'GoalCreationWizardEvent.toggleWeeklyRetrospection(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$ToggleWeeklyRetrospectionEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$ToggleWeeklyRetrospectionEventCopyWith(_ToggleWeeklyRetrospectionEvent value, $Res Function(_ToggleWeeklyRetrospectionEvent) _then) = __$ToggleWeeklyRetrospectionEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class __$ToggleWeeklyRetrospectionEventCopyWithImpl<$Res>
    implements _$ToggleWeeklyRetrospectionEventCopyWith<$Res> {
  __$ToggleWeeklyRetrospectionEventCopyWithImpl(this._self, this._then);

  final _ToggleWeeklyRetrospectionEvent _self;
  final $Res Function(_ToggleWeeklyRetrospectionEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(_ToggleWeeklyRetrospectionEvent(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ToggleMonthlyRetrospectionEvent implements GoalCreationWizardEvent {
  const _ToggleMonthlyRetrospectionEvent({required this.enabled});
  

 final  bool enabled;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleMonthlyRetrospectionEventCopyWith<_ToggleMonthlyRetrospectionEvent> get copyWith => __$ToggleMonthlyRetrospectionEventCopyWithImpl<_ToggleMonthlyRetrospectionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleMonthlyRetrospectionEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'GoalCreationWizardEvent.toggleMonthlyRetrospection(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$ToggleMonthlyRetrospectionEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$ToggleMonthlyRetrospectionEventCopyWith(_ToggleMonthlyRetrospectionEvent value, $Res Function(_ToggleMonthlyRetrospectionEvent) _then) = __$ToggleMonthlyRetrospectionEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class __$ToggleMonthlyRetrospectionEventCopyWithImpl<$Res>
    implements _$ToggleMonthlyRetrospectionEventCopyWith<$Res> {
  __$ToggleMonthlyRetrospectionEventCopyWithImpl(this._self, this._then);

  final _ToggleMonthlyRetrospectionEvent _self;
  final $Res Function(_ToggleMonthlyRetrospectionEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(_ToggleMonthlyRetrospectionEvent(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _UpdateReminderTimeEvent implements GoalCreationWizardEvent {
  const _UpdateReminderTimeEvent({required this.minuteOfDay});
  

 final  int minuteOfDay;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateReminderTimeEventCopyWith<_UpdateReminderTimeEvent> get copyWith => __$UpdateReminderTimeEventCopyWithImpl<_UpdateReminderTimeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateReminderTimeEvent&&(identical(other.minuteOfDay, minuteOfDay) || other.minuteOfDay == minuteOfDay));
}


@override
int get hashCode => Object.hash(runtimeType,minuteOfDay);

@override
String toString() {
  return 'GoalCreationWizardEvent.updateReminderTime(minuteOfDay: $minuteOfDay)';
}


}

/// @nodoc
abstract mixin class _$UpdateReminderTimeEventCopyWith<$Res> implements $GoalCreationWizardEventCopyWith<$Res> {
  factory _$UpdateReminderTimeEventCopyWith(_UpdateReminderTimeEvent value, $Res Function(_UpdateReminderTimeEvent) _then) = __$UpdateReminderTimeEventCopyWithImpl;
@useResult
$Res call({
 int minuteOfDay
});




}
/// @nodoc
class __$UpdateReminderTimeEventCopyWithImpl<$Res>
    implements _$UpdateReminderTimeEventCopyWith<$Res> {
  __$UpdateReminderTimeEventCopyWithImpl(this._self, this._then);

  final _UpdateReminderTimeEvent _self;
  final $Res Function(_UpdateReminderTimeEvent) _then;

/// Create a copy of GoalCreationWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? minuteOfDay = null,}) {
  return _then(_UpdateReminderTimeEvent(
minuteOfDay: null == minuteOfDay ? _self.minuteOfDay : minuteOfDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ClearNotificationDeniedModalEvent implements GoalCreationWizardEvent {
  const _ClearNotificationDeniedModalEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearNotificationDeniedModalEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalCreationWizardEvent.clearNotificationDeniedModal()';
}


}




/// @nodoc


class _SubmitGoalEvent implements GoalCreationWizardEvent {
  const _SubmitGoalEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitGoalEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GoalCreationWizardEvent.submitGoal()';
}


}




/// @nodoc
mixin _$GoalCreationWizardState {

 int get currentPage; int get totalPages;// Step 1: Goal Idea
 String get goalName; String get goalDescription;// Step 2: Motivation
 String get motivation;// Step 3: Desired Outcome
 String get desiredOutcome;// Step 4: Time Horizon
 int get durationCount; TimePeriodType get periodType; DateTime? get startDate; DateTime? get deadline;// Step 5: Milestones
 List<MilestoneSlot> get milestoneSlots; bool get milestonesGenerated;// Step 6: Retrospection Reminders (default: enabled)
 bool get weeklyRetrospectionEnabled; bool get monthlyRetrospectionEnabled; int get reflectionReminderMinuteOfDay; bool get showNotificationDeniedModal;// Meta
 GoalCreationWizardStatus get status; String? get createdGoalId;
/// Create a copy of GoalCreationWizardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalCreationWizardStateCopyWith<GoalCreationWizardState> get copyWith => _$GoalCreationWizardStateCopyWithImpl<GoalCreationWizardState>(this as GoalCreationWizardState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalCreationWizardState&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.goalName, goalName) || other.goalName == goalName)&&(identical(other.goalDescription, goalDescription) || other.goalDescription == goalDescription)&&(identical(other.motivation, motivation) || other.motivation == motivation)&&(identical(other.desiredOutcome, desiredOutcome) || other.desiredOutcome == desiredOutcome)&&(identical(other.durationCount, durationCount) || other.durationCount == durationCount)&&(identical(other.periodType, periodType) || other.periodType == periodType)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&const DeepCollectionEquality().equals(other.milestoneSlots, milestoneSlots)&&(identical(other.milestonesGenerated, milestonesGenerated) || other.milestonesGenerated == milestonesGenerated)&&(identical(other.weeklyRetrospectionEnabled, weeklyRetrospectionEnabled) || other.weeklyRetrospectionEnabled == weeklyRetrospectionEnabled)&&(identical(other.monthlyRetrospectionEnabled, monthlyRetrospectionEnabled) || other.monthlyRetrospectionEnabled == monthlyRetrospectionEnabled)&&(identical(other.reflectionReminderMinuteOfDay, reflectionReminderMinuteOfDay) || other.reflectionReminderMinuteOfDay == reflectionReminderMinuteOfDay)&&(identical(other.showNotificationDeniedModal, showNotificationDeniedModal) || other.showNotificationDeniedModal == showNotificationDeniedModal)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdGoalId, createdGoalId) || other.createdGoalId == createdGoalId));
}


@override
int get hashCode => Object.hash(runtimeType,currentPage,totalPages,goalName,goalDescription,motivation,desiredOutcome,durationCount,periodType,startDate,deadline,const DeepCollectionEquality().hash(milestoneSlots),milestonesGenerated,weeklyRetrospectionEnabled,monthlyRetrospectionEnabled,reflectionReminderMinuteOfDay,showNotificationDeniedModal,status,createdGoalId);

@override
String toString() {
  return 'GoalCreationWizardState(currentPage: $currentPage, totalPages: $totalPages, goalName: $goalName, goalDescription: $goalDescription, motivation: $motivation, desiredOutcome: $desiredOutcome, durationCount: $durationCount, periodType: $periodType, startDate: $startDate, deadline: $deadline, milestoneSlots: $milestoneSlots, milestonesGenerated: $milestonesGenerated, weeklyRetrospectionEnabled: $weeklyRetrospectionEnabled, monthlyRetrospectionEnabled: $monthlyRetrospectionEnabled, reflectionReminderMinuteOfDay: $reflectionReminderMinuteOfDay, showNotificationDeniedModal: $showNotificationDeniedModal, status: $status, createdGoalId: $createdGoalId)';
}


}

/// @nodoc
abstract mixin class $GoalCreationWizardStateCopyWith<$Res>  {
  factory $GoalCreationWizardStateCopyWith(GoalCreationWizardState value, $Res Function(GoalCreationWizardState) _then) = _$GoalCreationWizardStateCopyWithImpl;
@useResult
$Res call({
 int currentPage, int totalPages, String goalName, String goalDescription, String motivation, String desiredOutcome, int durationCount, TimePeriodType periodType, DateTime? startDate, DateTime? deadline, List<MilestoneSlot> milestoneSlots, bool milestonesGenerated, bool weeklyRetrospectionEnabled, bool monthlyRetrospectionEnabled, int reflectionReminderMinuteOfDay, bool showNotificationDeniedModal, GoalCreationWizardStatus status, String? createdGoalId
});




}
/// @nodoc
class _$GoalCreationWizardStateCopyWithImpl<$Res>
    implements $GoalCreationWizardStateCopyWith<$Res> {
  _$GoalCreationWizardStateCopyWithImpl(this._self, this._then);

  final GoalCreationWizardState _self;
  final $Res Function(GoalCreationWizardState) _then;

/// Create a copy of GoalCreationWizardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPage = null,Object? totalPages = null,Object? goalName = null,Object? goalDescription = null,Object? motivation = null,Object? desiredOutcome = null,Object? durationCount = null,Object? periodType = null,Object? startDate = freezed,Object? deadline = freezed,Object? milestoneSlots = null,Object? milestonesGenerated = null,Object? weeklyRetrospectionEnabled = null,Object? monthlyRetrospectionEnabled = null,Object? reflectionReminderMinuteOfDay = null,Object? showNotificationDeniedModal = null,Object? status = null,Object? createdGoalId = freezed,}) {
  return _then(_self.copyWith(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,goalName: null == goalName ? _self.goalName : goalName // ignore: cast_nullable_to_non_nullable
as String,goalDescription: null == goalDescription ? _self.goalDescription : goalDescription // ignore: cast_nullable_to_non_nullable
as String,motivation: null == motivation ? _self.motivation : motivation // ignore: cast_nullable_to_non_nullable
as String,desiredOutcome: null == desiredOutcome ? _self.desiredOutcome : desiredOutcome // ignore: cast_nullable_to_non_nullable
as String,durationCount: null == durationCount ? _self.durationCount : durationCount // ignore: cast_nullable_to_non_nullable
as int,periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,milestoneSlots: null == milestoneSlots ? _self.milestoneSlots : milestoneSlots // ignore: cast_nullable_to_non_nullable
as List<MilestoneSlot>,milestonesGenerated: null == milestonesGenerated ? _self.milestonesGenerated : milestonesGenerated // ignore: cast_nullable_to_non_nullable
as bool,weeklyRetrospectionEnabled: null == weeklyRetrospectionEnabled ? _self.weeklyRetrospectionEnabled : weeklyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthlyRetrospectionEnabled: null == monthlyRetrospectionEnabled ? _self.monthlyRetrospectionEnabled : monthlyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,reflectionReminderMinuteOfDay: null == reflectionReminderMinuteOfDay ? _self.reflectionReminderMinuteOfDay : reflectionReminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int,showNotificationDeniedModal: null == showNotificationDeniedModal ? _self.showNotificationDeniedModal : showNotificationDeniedModal // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GoalCreationWizardStatus,createdGoalId: freezed == createdGoalId ? _self.createdGoalId : createdGoalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GoalCreationWizardState].
extension GoalCreationWizardStatePatterns on GoalCreationWizardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoalCreationWizardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoalCreationWizardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoalCreationWizardState value)  $default,){
final _that = this;
switch (_that) {
case _GoalCreationWizardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoalCreationWizardState value)?  $default,){
final _that = this;
switch (_that) {
case _GoalCreationWizardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentPage,  int totalPages,  String goalName,  String goalDescription,  String motivation,  String desiredOutcome,  int durationCount,  TimePeriodType periodType,  DateTime? startDate,  DateTime? deadline,  List<MilestoneSlot> milestoneSlots,  bool milestonesGenerated,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int reflectionReminderMinuteOfDay,  bool showNotificationDeniedModal,  GoalCreationWizardStatus status,  String? createdGoalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoalCreationWizardState() when $default != null:
return $default(_that.currentPage,_that.totalPages,_that.goalName,_that.goalDescription,_that.motivation,_that.desiredOutcome,_that.durationCount,_that.periodType,_that.startDate,_that.deadline,_that.milestoneSlots,_that.milestonesGenerated,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.showNotificationDeniedModal,_that.status,_that.createdGoalId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentPage,  int totalPages,  String goalName,  String goalDescription,  String motivation,  String desiredOutcome,  int durationCount,  TimePeriodType periodType,  DateTime? startDate,  DateTime? deadline,  List<MilestoneSlot> milestoneSlots,  bool milestonesGenerated,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int reflectionReminderMinuteOfDay,  bool showNotificationDeniedModal,  GoalCreationWizardStatus status,  String? createdGoalId)  $default,) {final _that = this;
switch (_that) {
case _GoalCreationWizardState():
return $default(_that.currentPage,_that.totalPages,_that.goalName,_that.goalDescription,_that.motivation,_that.desiredOutcome,_that.durationCount,_that.periodType,_that.startDate,_that.deadline,_that.milestoneSlots,_that.milestonesGenerated,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.showNotificationDeniedModal,_that.status,_that.createdGoalId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentPage,  int totalPages,  String goalName,  String goalDescription,  String motivation,  String desiredOutcome,  int durationCount,  TimePeriodType periodType,  DateTime? startDate,  DateTime? deadline,  List<MilestoneSlot> milestoneSlots,  bool milestonesGenerated,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int reflectionReminderMinuteOfDay,  bool showNotificationDeniedModal,  GoalCreationWizardStatus status,  String? createdGoalId)?  $default,) {final _that = this;
switch (_that) {
case _GoalCreationWizardState() when $default != null:
return $default(_that.currentPage,_that.totalPages,_that.goalName,_that.goalDescription,_that.motivation,_that.desiredOutcome,_that.durationCount,_that.periodType,_that.startDate,_that.deadline,_that.milestoneSlots,_that.milestonesGenerated,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.showNotificationDeniedModal,_that.status,_that.createdGoalId);case _:
  return null;

}
}

}

/// @nodoc


class _GoalCreationWizardState implements GoalCreationWizardState {
  const _GoalCreationWizardState({this.currentPage = 0, this.totalPages = 7, this.goalName = '', this.goalDescription = '', this.motivation = '', this.desiredOutcome = '', this.durationCount = 1, this.periodType = TimePeriodType.month, this.startDate, this.deadline, final  List<MilestoneSlot> milestoneSlots = const [], this.milestonesGenerated = false, this.weeklyRetrospectionEnabled = true, this.monthlyRetrospectionEnabled = true, this.reflectionReminderMinuteOfDay = 1200, this.showNotificationDeniedModal = false, this.status = GoalCreationWizardStatus.idle, this.createdGoalId}): _milestoneSlots = milestoneSlots;
  

@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPages;
// Step 1: Goal Idea
@override@JsonKey() final  String goalName;
@override@JsonKey() final  String goalDescription;
// Step 2: Motivation
@override@JsonKey() final  String motivation;
// Step 3: Desired Outcome
@override@JsonKey() final  String desiredOutcome;
// Step 4: Time Horizon
@override@JsonKey() final  int durationCount;
@override@JsonKey() final  TimePeriodType periodType;
@override final  DateTime? startDate;
@override final  DateTime? deadline;
// Step 5: Milestones
 final  List<MilestoneSlot> _milestoneSlots;
// Step 5: Milestones
@override@JsonKey() List<MilestoneSlot> get milestoneSlots {
  if (_milestoneSlots is EqualUnmodifiableListView) return _milestoneSlots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_milestoneSlots);
}

@override@JsonKey() final  bool milestonesGenerated;
// Step 6: Retrospection Reminders (default: enabled)
@override@JsonKey() final  bool weeklyRetrospectionEnabled;
@override@JsonKey() final  bool monthlyRetrospectionEnabled;
@override@JsonKey() final  int reflectionReminderMinuteOfDay;
@override@JsonKey() final  bool showNotificationDeniedModal;
// Meta
@override@JsonKey() final  GoalCreationWizardStatus status;
@override final  String? createdGoalId;

/// Create a copy of GoalCreationWizardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalCreationWizardStateCopyWith<_GoalCreationWizardState> get copyWith => __$GoalCreationWizardStateCopyWithImpl<_GoalCreationWizardState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalCreationWizardState&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.goalName, goalName) || other.goalName == goalName)&&(identical(other.goalDescription, goalDescription) || other.goalDescription == goalDescription)&&(identical(other.motivation, motivation) || other.motivation == motivation)&&(identical(other.desiredOutcome, desiredOutcome) || other.desiredOutcome == desiredOutcome)&&(identical(other.durationCount, durationCount) || other.durationCount == durationCount)&&(identical(other.periodType, periodType) || other.periodType == periodType)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&const DeepCollectionEquality().equals(other._milestoneSlots, _milestoneSlots)&&(identical(other.milestonesGenerated, milestonesGenerated) || other.milestonesGenerated == milestonesGenerated)&&(identical(other.weeklyRetrospectionEnabled, weeklyRetrospectionEnabled) || other.weeklyRetrospectionEnabled == weeklyRetrospectionEnabled)&&(identical(other.monthlyRetrospectionEnabled, monthlyRetrospectionEnabled) || other.monthlyRetrospectionEnabled == monthlyRetrospectionEnabled)&&(identical(other.reflectionReminderMinuteOfDay, reflectionReminderMinuteOfDay) || other.reflectionReminderMinuteOfDay == reflectionReminderMinuteOfDay)&&(identical(other.showNotificationDeniedModal, showNotificationDeniedModal) || other.showNotificationDeniedModal == showNotificationDeniedModal)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdGoalId, createdGoalId) || other.createdGoalId == createdGoalId));
}


@override
int get hashCode => Object.hash(runtimeType,currentPage,totalPages,goalName,goalDescription,motivation,desiredOutcome,durationCount,periodType,startDate,deadline,const DeepCollectionEquality().hash(_milestoneSlots),milestonesGenerated,weeklyRetrospectionEnabled,monthlyRetrospectionEnabled,reflectionReminderMinuteOfDay,showNotificationDeniedModal,status,createdGoalId);

@override
String toString() {
  return 'GoalCreationWizardState(currentPage: $currentPage, totalPages: $totalPages, goalName: $goalName, goalDescription: $goalDescription, motivation: $motivation, desiredOutcome: $desiredOutcome, durationCount: $durationCount, periodType: $periodType, startDate: $startDate, deadline: $deadline, milestoneSlots: $milestoneSlots, milestonesGenerated: $milestonesGenerated, weeklyRetrospectionEnabled: $weeklyRetrospectionEnabled, monthlyRetrospectionEnabled: $monthlyRetrospectionEnabled, reflectionReminderMinuteOfDay: $reflectionReminderMinuteOfDay, showNotificationDeniedModal: $showNotificationDeniedModal, status: $status, createdGoalId: $createdGoalId)';
}


}

/// @nodoc
abstract mixin class _$GoalCreationWizardStateCopyWith<$Res> implements $GoalCreationWizardStateCopyWith<$Res> {
  factory _$GoalCreationWizardStateCopyWith(_GoalCreationWizardState value, $Res Function(_GoalCreationWizardState) _then) = __$GoalCreationWizardStateCopyWithImpl;
@override @useResult
$Res call({
 int currentPage, int totalPages, String goalName, String goalDescription, String motivation, String desiredOutcome, int durationCount, TimePeriodType periodType, DateTime? startDate, DateTime? deadline, List<MilestoneSlot> milestoneSlots, bool milestonesGenerated, bool weeklyRetrospectionEnabled, bool monthlyRetrospectionEnabled, int reflectionReminderMinuteOfDay, bool showNotificationDeniedModal, GoalCreationWizardStatus status, String? createdGoalId
});




}
/// @nodoc
class __$GoalCreationWizardStateCopyWithImpl<$Res>
    implements _$GoalCreationWizardStateCopyWith<$Res> {
  __$GoalCreationWizardStateCopyWithImpl(this._self, this._then);

  final _GoalCreationWizardState _self;
  final $Res Function(_GoalCreationWizardState) _then;

/// Create a copy of GoalCreationWizardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPage = null,Object? totalPages = null,Object? goalName = null,Object? goalDescription = null,Object? motivation = null,Object? desiredOutcome = null,Object? durationCount = null,Object? periodType = null,Object? startDate = freezed,Object? deadline = freezed,Object? milestoneSlots = null,Object? milestonesGenerated = null,Object? weeklyRetrospectionEnabled = null,Object? monthlyRetrospectionEnabled = null,Object? reflectionReminderMinuteOfDay = null,Object? showNotificationDeniedModal = null,Object? status = null,Object? createdGoalId = freezed,}) {
  return _then(_GoalCreationWizardState(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,goalName: null == goalName ? _self.goalName : goalName // ignore: cast_nullable_to_non_nullable
as String,goalDescription: null == goalDescription ? _self.goalDescription : goalDescription // ignore: cast_nullable_to_non_nullable
as String,motivation: null == motivation ? _self.motivation : motivation // ignore: cast_nullable_to_non_nullable
as String,desiredOutcome: null == desiredOutcome ? _self.desiredOutcome : desiredOutcome // ignore: cast_nullable_to_non_nullable
as String,durationCount: null == durationCount ? _self.durationCount : durationCount // ignore: cast_nullable_to_non_nullable
as int,periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,milestoneSlots: null == milestoneSlots ? _self._milestoneSlots : milestoneSlots // ignore: cast_nullable_to_non_nullable
as List<MilestoneSlot>,milestonesGenerated: null == milestonesGenerated ? _self.milestonesGenerated : milestonesGenerated // ignore: cast_nullable_to_non_nullable
as bool,weeklyRetrospectionEnabled: null == weeklyRetrospectionEnabled ? _self.weeklyRetrospectionEnabled : weeklyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthlyRetrospectionEnabled: null == monthlyRetrospectionEnabled ? _self.monthlyRetrospectionEnabled : monthlyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,reflectionReminderMinuteOfDay: null == reflectionReminderMinuteOfDay ? _self.reflectionReminderMinuteOfDay : reflectionReminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int,showNotificationDeniedModal: null == showNotificationDeniedModal ? _self.showNotificationDeniedModal : showNotificationDeniedModal // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GoalCreationWizardStatus,createdGoalId: freezed == createdGoalId ? _self.createdGoalId : createdGoalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
