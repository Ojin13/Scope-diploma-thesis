// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tasks_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TasksBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TasksBlocEvent()';
}


}

/// @nodoc
class $TasksBlocEventCopyWith<$Res>  {
$TasksBlocEventCopyWith(TasksBlocEvent _, $Res Function(TasksBlocEvent) __);
}


/// Adds pattern-matching-related methods to [TasksBlocEvent].
extension TasksBlocEventPatterns on TasksBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchTasksEvent value)?  watchTasks,TResult Function( _WatchTasksInTimePeriodsEvent value)?  watchTasksInTimePeriods,TResult Function( _WatchJournalEntriesEvent value)?  watchJournalEntries,TResult Function( _WatchGoalsEvent value)?  watchGoals,TResult Function( _TriggerTaskCompletionEvent value)?  triggerTaskCompletion,TResult Function( _CreateTaskEvent value)?  createTask,TResult Function( _DeleteTaskEvent value)?  deleteTask,TResult Function( _UpdateTaskEvent value)?  updateTask,TResult Function( _SelectDateEvent value)?  selectDate,TResult Function( _ChangeTaskDeadlineEvent value)?  changeTaskDeadline,TResult Function( _ChangeParentTaskEvent value)?  changeParentTask,TResult Function( _UndoTaskDeletionEvent value)?  undoTaskDeletion,TResult Function( _SwitchTimePeriodWithSyncEvent value)?  switchTimePeriodWithSync,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchTasksEvent() when watchTasks != null:
return watchTasks(_that);case _WatchTasksInTimePeriodsEvent() when watchTasksInTimePeriods != null:
return watchTasksInTimePeriods(_that);case _WatchJournalEntriesEvent() when watchJournalEntries != null:
return watchJournalEntries(_that);case _WatchGoalsEvent() when watchGoals != null:
return watchGoals(_that);case _TriggerTaskCompletionEvent() when triggerTaskCompletion != null:
return triggerTaskCompletion(_that);case _CreateTaskEvent() when createTask != null:
return createTask(_that);case _DeleteTaskEvent() when deleteTask != null:
return deleteTask(_that);case _UpdateTaskEvent() when updateTask != null:
return updateTask(_that);case _SelectDateEvent() when selectDate != null:
return selectDate(_that);case _ChangeTaskDeadlineEvent() when changeTaskDeadline != null:
return changeTaskDeadline(_that);case _ChangeParentTaskEvent() when changeParentTask != null:
return changeParentTask(_that);case _UndoTaskDeletionEvent() when undoTaskDeletion != null:
return undoTaskDeletion(_that);case _SwitchTimePeriodWithSyncEvent() when switchTimePeriodWithSync != null:
return switchTimePeriodWithSync(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchTasksEvent value)  watchTasks,required TResult Function( _WatchTasksInTimePeriodsEvent value)  watchTasksInTimePeriods,required TResult Function( _WatchJournalEntriesEvent value)  watchJournalEntries,required TResult Function( _WatchGoalsEvent value)  watchGoals,required TResult Function( _TriggerTaskCompletionEvent value)  triggerTaskCompletion,required TResult Function( _CreateTaskEvent value)  createTask,required TResult Function( _DeleteTaskEvent value)  deleteTask,required TResult Function( _UpdateTaskEvent value)  updateTask,required TResult Function( _SelectDateEvent value)  selectDate,required TResult Function( _ChangeTaskDeadlineEvent value)  changeTaskDeadline,required TResult Function( _ChangeParentTaskEvent value)  changeParentTask,required TResult Function( _UndoTaskDeletionEvent value)  undoTaskDeletion,required TResult Function( _SwitchTimePeriodWithSyncEvent value)  switchTimePeriodWithSync,}){
final _that = this;
switch (_that) {
case _WatchTasksEvent():
return watchTasks(_that);case _WatchTasksInTimePeriodsEvent():
return watchTasksInTimePeriods(_that);case _WatchJournalEntriesEvent():
return watchJournalEntries(_that);case _WatchGoalsEvent():
return watchGoals(_that);case _TriggerTaskCompletionEvent():
return triggerTaskCompletion(_that);case _CreateTaskEvent():
return createTask(_that);case _DeleteTaskEvent():
return deleteTask(_that);case _UpdateTaskEvent():
return updateTask(_that);case _SelectDateEvent():
return selectDate(_that);case _ChangeTaskDeadlineEvent():
return changeTaskDeadline(_that);case _ChangeParentTaskEvent():
return changeParentTask(_that);case _UndoTaskDeletionEvent():
return undoTaskDeletion(_that);case _SwitchTimePeriodWithSyncEvent():
return switchTimePeriodWithSync(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchTasksEvent value)?  watchTasks,TResult? Function( _WatchTasksInTimePeriodsEvent value)?  watchTasksInTimePeriods,TResult? Function( _WatchJournalEntriesEvent value)?  watchJournalEntries,TResult? Function( _WatchGoalsEvent value)?  watchGoals,TResult? Function( _TriggerTaskCompletionEvent value)?  triggerTaskCompletion,TResult? Function( _CreateTaskEvent value)?  createTask,TResult? Function( _DeleteTaskEvent value)?  deleteTask,TResult? Function( _UpdateTaskEvent value)?  updateTask,TResult? Function( _SelectDateEvent value)?  selectDate,TResult? Function( _ChangeTaskDeadlineEvent value)?  changeTaskDeadline,TResult? Function( _ChangeParentTaskEvent value)?  changeParentTask,TResult? Function( _UndoTaskDeletionEvent value)?  undoTaskDeletion,TResult? Function( _SwitchTimePeriodWithSyncEvent value)?  switchTimePeriodWithSync,}){
final _that = this;
switch (_that) {
case _WatchTasksEvent() when watchTasks != null:
return watchTasks(_that);case _WatchTasksInTimePeriodsEvent() when watchTasksInTimePeriods != null:
return watchTasksInTimePeriods(_that);case _WatchJournalEntriesEvent() when watchJournalEntries != null:
return watchJournalEntries(_that);case _WatchGoalsEvent() when watchGoals != null:
return watchGoals(_that);case _TriggerTaskCompletionEvent() when triggerTaskCompletion != null:
return triggerTaskCompletion(_that);case _CreateTaskEvent() when createTask != null:
return createTask(_that);case _DeleteTaskEvent() when deleteTask != null:
return deleteTask(_that);case _UpdateTaskEvent() when updateTask != null:
return updateTask(_that);case _SelectDateEvent() when selectDate != null:
return selectDate(_that);case _ChangeTaskDeadlineEvent() when changeTaskDeadline != null:
return changeTaskDeadline(_that);case _ChangeParentTaskEvent() when changeParentTask != null:
return changeParentTask(_that);case _UndoTaskDeletionEvent() when undoTaskDeletion != null:
return undoTaskDeletion(_that);case _SwitchTimePeriodWithSyncEvent() when switchTimePeriodWithSync != null:
return switchTimePeriodWithSync(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchTasks,TResult Function()?  watchTasksInTimePeriods,TResult Function()?  watchJournalEntries,TResult Function()?  watchGoals,TResult Function( TaskCompletionDto dto)?  triggerTaskCompletion,TResult Function( TaskCreationDto dto)?  createTask,TResult Function( DeleteTaskDto dto)?  deleteTask,TResult Function( TaskModificationDto dto)?  updateTask,TResult Function( DateTime date)?  selectDate,TResult Function( ChangeTaskDeadlineDto dto)?  changeTaskDeadline,TResult Function( ChangeParentTaskDto dto)?  changeParentTask,TResult Function( Task task)?  undoTaskDeletion,TResult Function( TimePeriodType newPeriodType,  TimePeriodType previousPeriodType)?  switchTimePeriodWithSync,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchTasksEvent() when watchTasks != null:
return watchTasks();case _WatchTasksInTimePeriodsEvent() when watchTasksInTimePeriods != null:
return watchTasksInTimePeriods();case _WatchJournalEntriesEvent() when watchJournalEntries != null:
return watchJournalEntries();case _WatchGoalsEvent() when watchGoals != null:
return watchGoals();case _TriggerTaskCompletionEvent() when triggerTaskCompletion != null:
return triggerTaskCompletion(_that.dto);case _CreateTaskEvent() when createTask != null:
return createTask(_that.dto);case _DeleteTaskEvent() when deleteTask != null:
return deleteTask(_that.dto);case _UpdateTaskEvent() when updateTask != null:
return updateTask(_that.dto);case _SelectDateEvent() when selectDate != null:
return selectDate(_that.date);case _ChangeTaskDeadlineEvent() when changeTaskDeadline != null:
return changeTaskDeadline(_that.dto);case _ChangeParentTaskEvent() when changeParentTask != null:
return changeParentTask(_that.dto);case _UndoTaskDeletionEvent() when undoTaskDeletion != null:
return undoTaskDeletion(_that.task);case _SwitchTimePeriodWithSyncEvent() when switchTimePeriodWithSync != null:
return switchTimePeriodWithSync(_that.newPeriodType,_that.previousPeriodType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchTasks,required TResult Function()  watchTasksInTimePeriods,required TResult Function()  watchJournalEntries,required TResult Function()  watchGoals,required TResult Function( TaskCompletionDto dto)  triggerTaskCompletion,required TResult Function( TaskCreationDto dto)  createTask,required TResult Function( DeleteTaskDto dto)  deleteTask,required TResult Function( TaskModificationDto dto)  updateTask,required TResult Function( DateTime date)  selectDate,required TResult Function( ChangeTaskDeadlineDto dto)  changeTaskDeadline,required TResult Function( ChangeParentTaskDto dto)  changeParentTask,required TResult Function( Task task)  undoTaskDeletion,required TResult Function( TimePeriodType newPeriodType,  TimePeriodType previousPeriodType)  switchTimePeriodWithSync,}) {final _that = this;
switch (_that) {
case _WatchTasksEvent():
return watchTasks();case _WatchTasksInTimePeriodsEvent():
return watchTasksInTimePeriods();case _WatchJournalEntriesEvent():
return watchJournalEntries();case _WatchGoalsEvent():
return watchGoals();case _TriggerTaskCompletionEvent():
return triggerTaskCompletion(_that.dto);case _CreateTaskEvent():
return createTask(_that.dto);case _DeleteTaskEvent():
return deleteTask(_that.dto);case _UpdateTaskEvent():
return updateTask(_that.dto);case _SelectDateEvent():
return selectDate(_that.date);case _ChangeTaskDeadlineEvent():
return changeTaskDeadline(_that.dto);case _ChangeParentTaskEvent():
return changeParentTask(_that.dto);case _UndoTaskDeletionEvent():
return undoTaskDeletion(_that.task);case _SwitchTimePeriodWithSyncEvent():
return switchTimePeriodWithSync(_that.newPeriodType,_that.previousPeriodType);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchTasks,TResult? Function()?  watchTasksInTimePeriods,TResult? Function()?  watchJournalEntries,TResult? Function()?  watchGoals,TResult? Function( TaskCompletionDto dto)?  triggerTaskCompletion,TResult? Function( TaskCreationDto dto)?  createTask,TResult? Function( DeleteTaskDto dto)?  deleteTask,TResult? Function( TaskModificationDto dto)?  updateTask,TResult? Function( DateTime date)?  selectDate,TResult? Function( ChangeTaskDeadlineDto dto)?  changeTaskDeadline,TResult? Function( ChangeParentTaskDto dto)?  changeParentTask,TResult? Function( Task task)?  undoTaskDeletion,TResult? Function( TimePeriodType newPeriodType,  TimePeriodType previousPeriodType)?  switchTimePeriodWithSync,}) {final _that = this;
switch (_that) {
case _WatchTasksEvent() when watchTasks != null:
return watchTasks();case _WatchTasksInTimePeriodsEvent() when watchTasksInTimePeriods != null:
return watchTasksInTimePeriods();case _WatchJournalEntriesEvent() when watchJournalEntries != null:
return watchJournalEntries();case _WatchGoalsEvent() when watchGoals != null:
return watchGoals();case _TriggerTaskCompletionEvent() when triggerTaskCompletion != null:
return triggerTaskCompletion(_that.dto);case _CreateTaskEvent() when createTask != null:
return createTask(_that.dto);case _DeleteTaskEvent() when deleteTask != null:
return deleteTask(_that.dto);case _UpdateTaskEvent() when updateTask != null:
return updateTask(_that.dto);case _SelectDateEvent() when selectDate != null:
return selectDate(_that.date);case _ChangeTaskDeadlineEvent() when changeTaskDeadline != null:
return changeTaskDeadline(_that.dto);case _ChangeParentTaskEvent() when changeParentTask != null:
return changeParentTask(_that.dto);case _UndoTaskDeletionEvent() when undoTaskDeletion != null:
return undoTaskDeletion(_that.task);case _SwitchTimePeriodWithSyncEvent() when switchTimePeriodWithSync != null:
return switchTimePeriodWithSync(_that.newPeriodType,_that.previousPeriodType);case _:
  return null;

}
}

}

/// @nodoc


class _WatchTasksEvent implements TasksBlocEvent {
  const _WatchTasksEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchTasksEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TasksBlocEvent.watchTasks()';
}


}




/// @nodoc


class _WatchTasksInTimePeriodsEvent implements TasksBlocEvent {
  const _WatchTasksInTimePeriodsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchTasksInTimePeriodsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TasksBlocEvent.watchTasksInTimePeriods()';
}


}




/// @nodoc


class _WatchJournalEntriesEvent implements TasksBlocEvent {
  const _WatchJournalEntriesEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchJournalEntriesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TasksBlocEvent.watchJournalEntries()';
}


}




/// @nodoc


class _WatchGoalsEvent implements TasksBlocEvent {
  const _WatchGoalsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchGoalsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TasksBlocEvent.watchGoals()';
}


}




/// @nodoc


class _TriggerTaskCompletionEvent implements TasksBlocEvent {
  const _TriggerTaskCompletionEvent(this.dto);
  

 final  TaskCompletionDto dto;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriggerTaskCompletionEventCopyWith<_TriggerTaskCompletionEvent> get copyWith => __$TriggerTaskCompletionEventCopyWithImpl<_TriggerTaskCompletionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TriggerTaskCompletionEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'TasksBlocEvent.triggerTaskCompletion(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$TriggerTaskCompletionEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$TriggerTaskCompletionEventCopyWith(_TriggerTaskCompletionEvent value, $Res Function(_TriggerTaskCompletionEvent) _then) = __$TriggerTaskCompletionEventCopyWithImpl;
@useResult
$Res call({
 TaskCompletionDto dto
});




}
/// @nodoc
class __$TriggerTaskCompletionEventCopyWithImpl<$Res>
    implements _$TriggerTaskCompletionEventCopyWith<$Res> {
  __$TriggerTaskCompletionEventCopyWithImpl(this._self, this._then);

  final _TriggerTaskCompletionEvent _self;
  final $Res Function(_TriggerTaskCompletionEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_TriggerTaskCompletionEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as TaskCompletionDto,
  ));
}


}

/// @nodoc


class _CreateTaskEvent implements TasksBlocEvent {
  const _CreateTaskEvent(this.dto);
  

 final  TaskCreationDto dto;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateTaskEventCopyWith<_CreateTaskEvent> get copyWith => __$CreateTaskEventCopyWithImpl<_CreateTaskEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateTaskEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'TasksBlocEvent.createTask(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$CreateTaskEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$CreateTaskEventCopyWith(_CreateTaskEvent value, $Res Function(_CreateTaskEvent) _then) = __$CreateTaskEventCopyWithImpl;
@useResult
$Res call({
 TaskCreationDto dto
});




}
/// @nodoc
class __$CreateTaskEventCopyWithImpl<$Res>
    implements _$CreateTaskEventCopyWith<$Res> {
  __$CreateTaskEventCopyWithImpl(this._self, this._then);

  final _CreateTaskEvent _self;
  final $Res Function(_CreateTaskEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_CreateTaskEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as TaskCreationDto,
  ));
}


}

/// @nodoc


class _DeleteTaskEvent implements TasksBlocEvent {
  const _DeleteTaskEvent(this.dto);
  

 final  DeleteTaskDto dto;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteTaskEventCopyWith<_DeleteTaskEvent> get copyWith => __$DeleteTaskEventCopyWithImpl<_DeleteTaskEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteTaskEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'TasksBlocEvent.deleteTask(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$DeleteTaskEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$DeleteTaskEventCopyWith(_DeleteTaskEvent value, $Res Function(_DeleteTaskEvent) _then) = __$DeleteTaskEventCopyWithImpl;
@useResult
$Res call({
 DeleteTaskDto dto
});




}
/// @nodoc
class __$DeleteTaskEventCopyWithImpl<$Res>
    implements _$DeleteTaskEventCopyWith<$Res> {
  __$DeleteTaskEventCopyWithImpl(this._self, this._then);

  final _DeleteTaskEvent _self;
  final $Res Function(_DeleteTaskEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_DeleteTaskEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as DeleteTaskDto,
  ));
}


}

/// @nodoc


class _UpdateTaskEvent implements TasksBlocEvent {
  const _UpdateTaskEvent(this.dto);
  

 final  TaskModificationDto dto;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateTaskEventCopyWith<_UpdateTaskEvent> get copyWith => __$UpdateTaskEventCopyWithImpl<_UpdateTaskEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateTaskEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'TasksBlocEvent.updateTask(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UpdateTaskEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$UpdateTaskEventCopyWith(_UpdateTaskEvent value, $Res Function(_UpdateTaskEvent) _then) = __$UpdateTaskEventCopyWithImpl;
@useResult
$Res call({
 TaskModificationDto dto
});




}
/// @nodoc
class __$UpdateTaskEventCopyWithImpl<$Res>
    implements _$UpdateTaskEventCopyWith<$Res> {
  __$UpdateTaskEventCopyWithImpl(this._self, this._then);

  final _UpdateTaskEvent _self;
  final $Res Function(_UpdateTaskEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UpdateTaskEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as TaskModificationDto,
  ));
}


}

/// @nodoc


class _SelectDateEvent implements TasksBlocEvent {
  const _SelectDateEvent(this.date);
  

 final  DateTime date;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectDateEventCopyWith<_SelectDateEvent> get copyWith => __$SelectDateEventCopyWithImpl<_SelectDateEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectDateEvent&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode => Object.hash(runtimeType,date);

@override
String toString() {
  return 'TasksBlocEvent.selectDate(date: $date)';
}


}

/// @nodoc
abstract mixin class _$SelectDateEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$SelectDateEventCopyWith(_SelectDateEvent value, $Res Function(_SelectDateEvent) _then) = __$SelectDateEventCopyWithImpl;
@useResult
$Res call({
 DateTime date
});




}
/// @nodoc
class __$SelectDateEventCopyWithImpl<$Res>
    implements _$SelectDateEventCopyWith<$Res> {
  __$SelectDateEventCopyWithImpl(this._self, this._then);

  final _SelectDateEvent _self;
  final $Res Function(_SelectDateEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(_SelectDateEvent(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class _ChangeTaskDeadlineEvent implements TasksBlocEvent {
  const _ChangeTaskDeadlineEvent(this.dto);
  

 final  ChangeTaskDeadlineDto dto;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeTaskDeadlineEventCopyWith<_ChangeTaskDeadlineEvent> get copyWith => __$ChangeTaskDeadlineEventCopyWithImpl<_ChangeTaskDeadlineEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeTaskDeadlineEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'TasksBlocEvent.changeTaskDeadline(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$ChangeTaskDeadlineEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$ChangeTaskDeadlineEventCopyWith(_ChangeTaskDeadlineEvent value, $Res Function(_ChangeTaskDeadlineEvent) _then) = __$ChangeTaskDeadlineEventCopyWithImpl;
@useResult
$Res call({
 ChangeTaskDeadlineDto dto
});




}
/// @nodoc
class __$ChangeTaskDeadlineEventCopyWithImpl<$Res>
    implements _$ChangeTaskDeadlineEventCopyWith<$Res> {
  __$ChangeTaskDeadlineEventCopyWithImpl(this._self, this._then);

  final _ChangeTaskDeadlineEvent _self;
  final $Res Function(_ChangeTaskDeadlineEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_ChangeTaskDeadlineEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as ChangeTaskDeadlineDto,
  ));
}


}

/// @nodoc


class _ChangeParentTaskEvent implements TasksBlocEvent {
  const _ChangeParentTaskEvent(this.dto);
  

 final  ChangeParentTaskDto dto;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeParentTaskEventCopyWith<_ChangeParentTaskEvent> get copyWith => __$ChangeParentTaskEventCopyWithImpl<_ChangeParentTaskEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeParentTaskEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'TasksBlocEvent.changeParentTask(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$ChangeParentTaskEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$ChangeParentTaskEventCopyWith(_ChangeParentTaskEvent value, $Res Function(_ChangeParentTaskEvent) _then) = __$ChangeParentTaskEventCopyWithImpl;
@useResult
$Res call({
 ChangeParentTaskDto dto
});




}
/// @nodoc
class __$ChangeParentTaskEventCopyWithImpl<$Res>
    implements _$ChangeParentTaskEventCopyWith<$Res> {
  __$ChangeParentTaskEventCopyWithImpl(this._self, this._then);

  final _ChangeParentTaskEvent _self;
  final $Res Function(_ChangeParentTaskEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_ChangeParentTaskEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as ChangeParentTaskDto,
  ));
}


}

/// @nodoc


class _UndoTaskDeletionEvent implements TasksBlocEvent {
  const _UndoTaskDeletionEvent(this.task);
  

 final  Task task;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UndoTaskDeletionEventCopyWith<_UndoTaskDeletionEvent> get copyWith => __$UndoTaskDeletionEventCopyWithImpl<_UndoTaskDeletionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UndoTaskDeletionEvent&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'TasksBlocEvent.undoTaskDeletion(task: $task)';
}


}

/// @nodoc
abstract mixin class _$UndoTaskDeletionEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$UndoTaskDeletionEventCopyWith(_UndoTaskDeletionEvent value, $Res Function(_UndoTaskDeletionEvent) _then) = __$UndoTaskDeletionEventCopyWithImpl;
@useResult
$Res call({
 Task task
});


$TaskCopyWith<$Res> get task;

}
/// @nodoc
class __$UndoTaskDeletionEventCopyWithImpl<$Res>
    implements _$UndoTaskDeletionEventCopyWith<$Res> {
  __$UndoTaskDeletionEventCopyWithImpl(this._self, this._then);

  final _UndoTaskDeletionEvent _self;
  final $Res Function(_UndoTaskDeletionEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(_UndoTaskDeletionEvent(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as Task,
  ));
}

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskCopyWith<$Res> get task {
  
  return $TaskCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

/// @nodoc


class _SwitchTimePeriodWithSyncEvent implements TasksBlocEvent {
  const _SwitchTimePeriodWithSyncEvent(this.newPeriodType, this.previousPeriodType);
  

 final  TimePeriodType newPeriodType;
 final  TimePeriodType previousPeriodType;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SwitchTimePeriodWithSyncEventCopyWith<_SwitchTimePeriodWithSyncEvent> get copyWith => __$SwitchTimePeriodWithSyncEventCopyWithImpl<_SwitchTimePeriodWithSyncEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SwitchTimePeriodWithSyncEvent&&(identical(other.newPeriodType, newPeriodType) || other.newPeriodType == newPeriodType)&&(identical(other.previousPeriodType, previousPeriodType) || other.previousPeriodType == previousPeriodType));
}


@override
int get hashCode => Object.hash(runtimeType,newPeriodType,previousPeriodType);

@override
String toString() {
  return 'TasksBlocEvent.switchTimePeriodWithSync(newPeriodType: $newPeriodType, previousPeriodType: $previousPeriodType)';
}


}

/// @nodoc
abstract mixin class _$SwitchTimePeriodWithSyncEventCopyWith<$Res> implements $TasksBlocEventCopyWith<$Res> {
  factory _$SwitchTimePeriodWithSyncEventCopyWith(_SwitchTimePeriodWithSyncEvent value, $Res Function(_SwitchTimePeriodWithSyncEvent) _then) = __$SwitchTimePeriodWithSyncEventCopyWithImpl;
@useResult
$Res call({
 TimePeriodType newPeriodType, TimePeriodType previousPeriodType
});




}
/// @nodoc
class __$SwitchTimePeriodWithSyncEventCopyWithImpl<$Res>
    implements _$SwitchTimePeriodWithSyncEventCopyWith<$Res> {
  __$SwitchTimePeriodWithSyncEventCopyWithImpl(this._self, this._then);

  final _SwitchTimePeriodWithSyncEvent _self;
  final $Res Function(_SwitchTimePeriodWithSyncEvent) _then;

/// Create a copy of TasksBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newPeriodType = null,Object? previousPeriodType = null,}) {
  return _then(_SwitchTimePeriodWithSyncEvent(
null == newPeriodType ? _self.newPeriodType : newPeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,null == previousPeriodType ? _self.previousPeriodType : previousPeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,
  ));
}


}

/// @nodoc
mixin _$TasksBlocState {

 DateTime get selectedDate; List<Task> get allTasks; Map<TimePeriodType, Map<String, List<Task>>> get tasksForTimePeriod; TasksBlocStatus get blocStatus; TimePeriodType get selectedTimePeriod;// last viewed date per period type, so dropping back to a smaller
// period restores position when the containing period has not changed.
 Map<TimePeriodType, DateTime> get lastViewedDates; List<JournalEntry> get journalEntries; List<Goal> get allGoals;
/// Create a copy of TasksBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasksBlocStateCopyWith<TasksBlocState> get copyWith => _$TasksBlocStateCopyWithImpl<TasksBlocState>(this as TasksBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksBlocState&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&const DeepCollectionEquality().equals(other.allTasks, allTasks)&&const DeepCollectionEquality().equals(other.tasksForTimePeriod, tasksForTimePeriod)&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.selectedTimePeriod, selectedTimePeriod) || other.selectedTimePeriod == selectedTimePeriod)&&const DeepCollectionEquality().equals(other.lastViewedDates, lastViewedDates)&&const DeepCollectionEquality().equals(other.journalEntries, journalEntries)&&const DeepCollectionEquality().equals(other.allGoals, allGoals));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDate,const DeepCollectionEquality().hash(allTasks),const DeepCollectionEquality().hash(tasksForTimePeriod),blocStatus,selectedTimePeriod,const DeepCollectionEquality().hash(lastViewedDates),const DeepCollectionEquality().hash(journalEntries),const DeepCollectionEquality().hash(allGoals));

@override
String toString() {
  return 'TasksBlocState(selectedDate: $selectedDate, allTasks: $allTasks, tasksForTimePeriod: $tasksForTimePeriod, blocStatus: $blocStatus, selectedTimePeriod: $selectedTimePeriod, lastViewedDates: $lastViewedDates, journalEntries: $journalEntries, allGoals: $allGoals)';
}


}

/// @nodoc
abstract mixin class $TasksBlocStateCopyWith<$Res>  {
  factory $TasksBlocStateCopyWith(TasksBlocState value, $Res Function(TasksBlocState) _then) = _$TasksBlocStateCopyWithImpl;
@useResult
$Res call({
 DateTime selectedDate, List<Task> allTasks, Map<TimePeriodType, Map<String, List<Task>>> tasksForTimePeriod, TasksBlocStatus blocStatus, TimePeriodType selectedTimePeriod, Map<TimePeriodType, DateTime> lastViewedDates, List<JournalEntry> journalEntries, List<Goal> allGoals
});




}
/// @nodoc
class _$TasksBlocStateCopyWithImpl<$Res>
    implements $TasksBlocStateCopyWith<$Res> {
  _$TasksBlocStateCopyWithImpl(this._self, this._then);

  final TasksBlocState _self;
  final $Res Function(TasksBlocState) _then;

/// Create a copy of TasksBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedDate = null,Object? allTasks = null,Object? tasksForTimePeriod = null,Object? blocStatus = null,Object? selectedTimePeriod = null,Object? lastViewedDates = null,Object? journalEntries = null,Object? allGoals = null,}) {
  return _then(_self.copyWith(
selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,allTasks: null == allTasks ? _self.allTasks : allTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,tasksForTimePeriod: null == tasksForTimePeriod ? _self.tasksForTimePeriod : tasksForTimePeriod // ignore: cast_nullable_to_non_nullable
as Map<TimePeriodType, Map<String, List<Task>>>,blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as TasksBlocStatus,selectedTimePeriod: null == selectedTimePeriod ? _self.selectedTimePeriod : selectedTimePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriodType,lastViewedDates: null == lastViewedDates ? _self.lastViewedDates : lastViewedDates // ignore: cast_nullable_to_non_nullable
as Map<TimePeriodType, DateTime>,journalEntries: null == journalEntries ? _self.journalEntries : journalEntries // ignore: cast_nullable_to_non_nullable
as List<JournalEntry>,allGoals: null == allGoals ? _self.allGoals : allGoals // ignore: cast_nullable_to_non_nullable
as List<Goal>,
  ));
}

}


/// Adds pattern-matching-related methods to [TasksBlocState].
extension TasksBlocStatePatterns on TasksBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TasksBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TasksBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TasksBlocState value)  $default,){
final _that = this;
switch (_that) {
case _TasksBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TasksBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _TasksBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime selectedDate,  List<Task> allTasks,  Map<TimePeriodType, Map<String, List<Task>>> tasksForTimePeriod,  TasksBlocStatus blocStatus,  TimePeriodType selectedTimePeriod,  Map<TimePeriodType, DateTime> lastViewedDates,  List<JournalEntry> journalEntries,  List<Goal> allGoals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TasksBlocState() when $default != null:
return $default(_that.selectedDate,_that.allTasks,_that.tasksForTimePeriod,_that.blocStatus,_that.selectedTimePeriod,_that.lastViewedDates,_that.journalEntries,_that.allGoals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime selectedDate,  List<Task> allTasks,  Map<TimePeriodType, Map<String, List<Task>>> tasksForTimePeriod,  TasksBlocStatus blocStatus,  TimePeriodType selectedTimePeriod,  Map<TimePeriodType, DateTime> lastViewedDates,  List<JournalEntry> journalEntries,  List<Goal> allGoals)  $default,) {final _that = this;
switch (_that) {
case _TasksBlocState():
return $default(_that.selectedDate,_that.allTasks,_that.tasksForTimePeriod,_that.blocStatus,_that.selectedTimePeriod,_that.lastViewedDates,_that.journalEntries,_that.allGoals);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime selectedDate,  List<Task> allTasks,  Map<TimePeriodType, Map<String, List<Task>>> tasksForTimePeriod,  TasksBlocStatus blocStatus,  TimePeriodType selectedTimePeriod,  Map<TimePeriodType, DateTime> lastViewedDates,  List<JournalEntry> journalEntries,  List<Goal> allGoals)?  $default,) {final _that = this;
switch (_that) {
case _TasksBlocState() when $default != null:
return $default(_that.selectedDate,_that.allTasks,_that.tasksForTimePeriod,_that.blocStatus,_that.selectedTimePeriod,_that.lastViewedDates,_that.journalEntries,_that.allGoals);case _:
  return null;

}
}

}

/// @nodoc


class _TasksBlocState implements TasksBlocState {
  const _TasksBlocState({required this.selectedDate, final  List<Task> allTasks = const [], final  Map<TimePeriodType, Map<String, List<Task>>> tasksForTimePeriod = const {}, this.blocStatus = TasksBlocStatus.loading, this.selectedTimePeriod = TimePeriodType.day, final  Map<TimePeriodType, DateTime> lastViewedDates = const {}, final  List<JournalEntry> journalEntries = const [], final  List<Goal> allGoals = const []}): _allTasks = allTasks,_tasksForTimePeriod = tasksForTimePeriod,_lastViewedDates = lastViewedDates,_journalEntries = journalEntries,_allGoals = allGoals;
  

@override final  DateTime selectedDate;
 final  List<Task> _allTasks;
@override@JsonKey() List<Task> get allTasks {
  if (_allTasks is EqualUnmodifiableListView) return _allTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allTasks);
}

 final  Map<TimePeriodType, Map<String, List<Task>>> _tasksForTimePeriod;
@override@JsonKey() Map<TimePeriodType, Map<String, List<Task>>> get tasksForTimePeriod {
  if (_tasksForTimePeriod is EqualUnmodifiableMapView) return _tasksForTimePeriod;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tasksForTimePeriod);
}

@override@JsonKey() final  TasksBlocStatus blocStatus;
@override@JsonKey() final  TimePeriodType selectedTimePeriod;
// last viewed date per period type, so dropping back to a smaller
// period restores position when the containing period has not changed.
 final  Map<TimePeriodType, DateTime> _lastViewedDates;
// last viewed date per period type, so dropping back to a smaller
// period restores position when the containing period has not changed.
@override@JsonKey() Map<TimePeriodType, DateTime> get lastViewedDates {
  if (_lastViewedDates is EqualUnmodifiableMapView) return _lastViewedDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_lastViewedDates);
}

 final  List<JournalEntry> _journalEntries;
@override@JsonKey() List<JournalEntry> get journalEntries {
  if (_journalEntries is EqualUnmodifiableListView) return _journalEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_journalEntries);
}

 final  List<Goal> _allGoals;
@override@JsonKey() List<Goal> get allGoals {
  if (_allGoals is EqualUnmodifiableListView) return _allGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allGoals);
}


/// Create a copy of TasksBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TasksBlocStateCopyWith<_TasksBlocState> get copyWith => __$TasksBlocStateCopyWithImpl<_TasksBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TasksBlocState&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&const DeepCollectionEquality().equals(other._allTasks, _allTasks)&&const DeepCollectionEquality().equals(other._tasksForTimePeriod, _tasksForTimePeriod)&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.selectedTimePeriod, selectedTimePeriod) || other.selectedTimePeriod == selectedTimePeriod)&&const DeepCollectionEquality().equals(other._lastViewedDates, _lastViewedDates)&&const DeepCollectionEquality().equals(other._journalEntries, _journalEntries)&&const DeepCollectionEquality().equals(other._allGoals, _allGoals));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDate,const DeepCollectionEquality().hash(_allTasks),const DeepCollectionEquality().hash(_tasksForTimePeriod),blocStatus,selectedTimePeriod,const DeepCollectionEquality().hash(_lastViewedDates),const DeepCollectionEquality().hash(_journalEntries),const DeepCollectionEquality().hash(_allGoals));

@override
String toString() {
  return 'TasksBlocState(selectedDate: $selectedDate, allTasks: $allTasks, tasksForTimePeriod: $tasksForTimePeriod, blocStatus: $blocStatus, selectedTimePeriod: $selectedTimePeriod, lastViewedDates: $lastViewedDates, journalEntries: $journalEntries, allGoals: $allGoals)';
}


}

/// @nodoc
abstract mixin class _$TasksBlocStateCopyWith<$Res> implements $TasksBlocStateCopyWith<$Res> {
  factory _$TasksBlocStateCopyWith(_TasksBlocState value, $Res Function(_TasksBlocState) _then) = __$TasksBlocStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime selectedDate, List<Task> allTasks, Map<TimePeriodType, Map<String, List<Task>>> tasksForTimePeriod, TasksBlocStatus blocStatus, TimePeriodType selectedTimePeriod, Map<TimePeriodType, DateTime> lastViewedDates, List<JournalEntry> journalEntries, List<Goal> allGoals
});




}
/// @nodoc
class __$TasksBlocStateCopyWithImpl<$Res>
    implements _$TasksBlocStateCopyWith<$Res> {
  __$TasksBlocStateCopyWithImpl(this._self, this._then);

  final _TasksBlocState _self;
  final $Res Function(_TasksBlocState) _then;

/// Create a copy of TasksBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedDate = null,Object? allTasks = null,Object? tasksForTimePeriod = null,Object? blocStatus = null,Object? selectedTimePeriod = null,Object? lastViewedDates = null,Object? journalEntries = null,Object? allGoals = null,}) {
  return _then(_TasksBlocState(
selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,allTasks: null == allTasks ? _self._allTasks : allTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,tasksForTimePeriod: null == tasksForTimePeriod ? _self._tasksForTimePeriod : tasksForTimePeriod // ignore: cast_nullable_to_non_nullable
as Map<TimePeriodType, Map<String, List<Task>>>,blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as TasksBlocStatus,selectedTimePeriod: null == selectedTimePeriod ? _self.selectedTimePeriod : selectedTimePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriodType,lastViewedDates: null == lastViewedDates ? _self._lastViewedDates : lastViewedDates // ignore: cast_nullable_to_non_nullable
as Map<TimePeriodType, DateTime>,journalEntries: null == journalEntries ? _self._journalEntries : journalEntries // ignore: cast_nullable_to_non_nullable
as List<JournalEntry>,allGoals: null == allGoals ? _self._allGoals : allGoals // ignore: cast_nullable_to_non_nullable
as List<Goal>,
  ));
}


}

// dart format on
