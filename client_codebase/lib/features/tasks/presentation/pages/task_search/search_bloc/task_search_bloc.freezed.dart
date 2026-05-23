// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskSearchBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskSearchBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskSearchBlocEvent()';
}


}

/// @nodoc
class $TaskSearchBlocEventCopyWith<$Res>  {
$TaskSearchBlocEventCopyWith(TaskSearchBlocEvent _, $Res Function(TaskSearchBlocEvent) __);
}


/// Adds pattern-matching-related methods to [TaskSearchBlocEvent].
extension TaskSearchBlocEventPatterns on TaskSearchBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchTasksEvent value)?  watchTasks,TResult Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult Function( _UpdatePriorityFilterEvent value)?  updatePriorityFilter,TResult Function( _UpdateCompletionFilterEvent value)?  updateCompletionFilter,TResult Function( _UpdateDifficultyFilterEvent value)?  updateDifficultyFilter,TResult Function( _ChangeSortFieldEvent value)?  changeSortField,TResult Function( _UpdateTimePeriodFilterEvent value)?  updateTimePeriodFilter,TResult Function( _SelectTaskEvent value)?  selectTask,TResult Function( _SetCustomFilterEvent value)?  setCustomFilter,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchTasksEvent() when watchTasks != null:
return watchTasks(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that);case _UpdatePriorityFilterEvent() when updatePriorityFilter != null:
return updatePriorityFilter(_that);case _UpdateCompletionFilterEvent() when updateCompletionFilter != null:
return updateCompletionFilter(_that);case _UpdateDifficultyFilterEvent() when updateDifficultyFilter != null:
return updateDifficultyFilter(_that);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that);case _UpdateTimePeriodFilterEvent() when updateTimePeriodFilter != null:
return updateTimePeriodFilter(_that);case _SelectTaskEvent() when selectTask != null:
return selectTask(_that);case _SetCustomFilterEvent() when setCustomFilter != null:
return setCustomFilter(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchTasksEvent value)  watchTasks,required TResult Function( _UpdateSearchQueryEvent value)  updateSearchQuery,required TResult Function( _UpdatePriorityFilterEvent value)  updatePriorityFilter,required TResult Function( _UpdateCompletionFilterEvent value)  updateCompletionFilter,required TResult Function( _UpdateDifficultyFilterEvent value)  updateDifficultyFilter,required TResult Function( _ChangeSortFieldEvent value)  changeSortField,required TResult Function( _UpdateTimePeriodFilterEvent value)  updateTimePeriodFilter,required TResult Function( _SelectTaskEvent value)  selectTask,required TResult Function( _SetCustomFilterEvent value)  setCustomFilter,}){
final _that = this;
switch (_that) {
case _WatchTasksEvent():
return watchTasks(_that);case _UpdateSearchQueryEvent():
return updateSearchQuery(_that);case _UpdatePriorityFilterEvent():
return updatePriorityFilter(_that);case _UpdateCompletionFilterEvent():
return updateCompletionFilter(_that);case _UpdateDifficultyFilterEvent():
return updateDifficultyFilter(_that);case _ChangeSortFieldEvent():
return changeSortField(_that);case _UpdateTimePeriodFilterEvent():
return updateTimePeriodFilter(_that);case _SelectTaskEvent():
return selectTask(_that);case _SetCustomFilterEvent():
return setCustomFilter(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchTasksEvent value)?  watchTasks,TResult? Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult? Function( _UpdatePriorityFilterEvent value)?  updatePriorityFilter,TResult? Function( _UpdateCompletionFilterEvent value)?  updateCompletionFilter,TResult? Function( _UpdateDifficultyFilterEvent value)?  updateDifficultyFilter,TResult? Function( _ChangeSortFieldEvent value)?  changeSortField,TResult? Function( _UpdateTimePeriodFilterEvent value)?  updateTimePeriodFilter,TResult? Function( _SelectTaskEvent value)?  selectTask,TResult? Function( _SetCustomFilterEvent value)?  setCustomFilter,}){
final _that = this;
switch (_that) {
case _WatchTasksEvent() when watchTasks != null:
return watchTasks(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that);case _UpdatePriorityFilterEvent() when updatePriorityFilter != null:
return updatePriorityFilter(_that);case _UpdateCompletionFilterEvent() when updateCompletionFilter != null:
return updateCompletionFilter(_that);case _UpdateDifficultyFilterEvent() when updateDifficultyFilter != null:
return updateDifficultyFilter(_that);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that);case _UpdateTimePeriodFilterEvent() when updateTimePeriodFilter != null:
return updateTimePeriodFilter(_that);case _SelectTaskEvent() when selectTask != null:
return selectTask(_that);case _SetCustomFilterEvent() when setCustomFilter != null:
return setCustomFilter(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchTasks,TResult Function( String query)?  updateSearchQuery,TResult Function( TaskPriorityType? priority)?  updatePriorityFilter,TResult Function( TaskCompletionFilter filter)?  updateCompletionFilter,TResult Function( int? difficulty)?  updateDifficultyFilter,TResult Function( TaskSortField sortField)?  changeSortField,TResult Function( TimePeriodType? timePeriodType)?  updateTimePeriodFilter,TResult Function( String? taskId)?  selectTask,TResult Function( TaskFilterPredicate? filter)?  setCustomFilter,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchTasksEvent() when watchTasks != null:
return watchTasks();case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdatePriorityFilterEvent() when updatePriorityFilter != null:
return updatePriorityFilter(_that.priority);case _UpdateCompletionFilterEvent() when updateCompletionFilter != null:
return updateCompletionFilter(_that.filter);case _UpdateDifficultyFilterEvent() when updateDifficultyFilter != null:
return updateDifficultyFilter(_that.difficulty);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that.sortField);case _UpdateTimePeriodFilterEvent() when updateTimePeriodFilter != null:
return updateTimePeriodFilter(_that.timePeriodType);case _SelectTaskEvent() when selectTask != null:
return selectTask(_that.taskId);case _SetCustomFilterEvent() when setCustomFilter != null:
return setCustomFilter(_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchTasks,required TResult Function( String query)  updateSearchQuery,required TResult Function( TaskPriorityType? priority)  updatePriorityFilter,required TResult Function( TaskCompletionFilter filter)  updateCompletionFilter,required TResult Function( int? difficulty)  updateDifficultyFilter,required TResult Function( TaskSortField sortField)  changeSortField,required TResult Function( TimePeriodType? timePeriodType)  updateTimePeriodFilter,required TResult Function( String? taskId)  selectTask,required TResult Function( TaskFilterPredicate? filter)  setCustomFilter,}) {final _that = this;
switch (_that) {
case _WatchTasksEvent():
return watchTasks();case _UpdateSearchQueryEvent():
return updateSearchQuery(_that.query);case _UpdatePriorityFilterEvent():
return updatePriorityFilter(_that.priority);case _UpdateCompletionFilterEvent():
return updateCompletionFilter(_that.filter);case _UpdateDifficultyFilterEvent():
return updateDifficultyFilter(_that.difficulty);case _ChangeSortFieldEvent():
return changeSortField(_that.sortField);case _UpdateTimePeriodFilterEvent():
return updateTimePeriodFilter(_that.timePeriodType);case _SelectTaskEvent():
return selectTask(_that.taskId);case _SetCustomFilterEvent():
return setCustomFilter(_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchTasks,TResult? Function( String query)?  updateSearchQuery,TResult? Function( TaskPriorityType? priority)?  updatePriorityFilter,TResult? Function( TaskCompletionFilter filter)?  updateCompletionFilter,TResult? Function( int? difficulty)?  updateDifficultyFilter,TResult? Function( TaskSortField sortField)?  changeSortField,TResult? Function( TimePeriodType? timePeriodType)?  updateTimePeriodFilter,TResult? Function( String? taskId)?  selectTask,TResult? Function( TaskFilterPredicate? filter)?  setCustomFilter,}) {final _that = this;
switch (_that) {
case _WatchTasksEvent() when watchTasks != null:
return watchTasks();case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdatePriorityFilterEvent() when updatePriorityFilter != null:
return updatePriorityFilter(_that.priority);case _UpdateCompletionFilterEvent() when updateCompletionFilter != null:
return updateCompletionFilter(_that.filter);case _UpdateDifficultyFilterEvent() when updateDifficultyFilter != null:
return updateDifficultyFilter(_that.difficulty);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that.sortField);case _UpdateTimePeriodFilterEvent() when updateTimePeriodFilter != null:
return updateTimePeriodFilter(_that.timePeriodType);case _SelectTaskEvent() when selectTask != null:
return selectTask(_that.taskId);case _SetCustomFilterEvent() when setCustomFilter != null:
return setCustomFilter(_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class _WatchTasksEvent implements TaskSearchBlocEvent {
  const _WatchTasksEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchTasksEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskSearchBlocEvent.watchTasks()';
}


}




/// @nodoc


class _UpdateSearchQueryEvent implements TaskSearchBlocEvent {
  const _UpdateSearchQueryEvent(this.query);
  

 final  String query;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateSearchQueryEventCopyWith<_UpdateSearchQueryEvent> get copyWith => __$UpdateSearchQueryEventCopyWithImpl<_UpdateSearchQueryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateSearchQueryEvent&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'TaskSearchBlocEvent.updateSearchQuery(query: $query)';
}


}

/// @nodoc
abstract mixin class _$UpdateSearchQueryEventCopyWith<$Res> implements $TaskSearchBlocEventCopyWith<$Res> {
  factory _$UpdateSearchQueryEventCopyWith(_UpdateSearchQueryEvent value, $Res Function(_UpdateSearchQueryEvent) _then) = __$UpdateSearchQueryEventCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$UpdateSearchQueryEventCopyWithImpl<$Res>
    implements _$UpdateSearchQueryEventCopyWith<$Res> {
  __$UpdateSearchQueryEventCopyWithImpl(this._self, this._then);

  final _UpdateSearchQueryEvent _self;
  final $Res Function(_UpdateSearchQueryEvent) _then;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_UpdateSearchQueryEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdatePriorityFilterEvent implements TaskSearchBlocEvent {
  const _UpdatePriorityFilterEvent(this.priority);
  

 final  TaskPriorityType? priority;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePriorityFilterEventCopyWith<_UpdatePriorityFilterEvent> get copyWith => __$UpdatePriorityFilterEventCopyWithImpl<_UpdatePriorityFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePriorityFilterEvent&&(identical(other.priority, priority) || other.priority == priority));
}


@override
int get hashCode => Object.hash(runtimeType,priority);

@override
String toString() {
  return 'TaskSearchBlocEvent.updatePriorityFilter(priority: $priority)';
}


}

/// @nodoc
abstract mixin class _$UpdatePriorityFilterEventCopyWith<$Res> implements $TaskSearchBlocEventCopyWith<$Res> {
  factory _$UpdatePriorityFilterEventCopyWith(_UpdatePriorityFilterEvent value, $Res Function(_UpdatePriorityFilterEvent) _then) = __$UpdatePriorityFilterEventCopyWithImpl;
@useResult
$Res call({
 TaskPriorityType? priority
});




}
/// @nodoc
class __$UpdatePriorityFilterEventCopyWithImpl<$Res>
    implements _$UpdatePriorityFilterEventCopyWith<$Res> {
  __$UpdatePriorityFilterEventCopyWithImpl(this._self, this._then);

  final _UpdatePriorityFilterEvent _self;
  final $Res Function(_UpdatePriorityFilterEvent) _then;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? priority = freezed,}) {
  return _then(_UpdatePriorityFilterEvent(
freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriorityType?,
  ));
}


}

/// @nodoc


class _UpdateCompletionFilterEvent implements TaskSearchBlocEvent {
  const _UpdateCompletionFilterEvent(this.filter);
  

 final  TaskCompletionFilter filter;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCompletionFilterEventCopyWith<_UpdateCompletionFilterEvent> get copyWith => __$UpdateCompletionFilterEventCopyWithImpl<_UpdateCompletionFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCompletionFilterEvent&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'TaskSearchBlocEvent.updateCompletionFilter(filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$UpdateCompletionFilterEventCopyWith<$Res> implements $TaskSearchBlocEventCopyWith<$Res> {
  factory _$UpdateCompletionFilterEventCopyWith(_UpdateCompletionFilterEvent value, $Res Function(_UpdateCompletionFilterEvent) _then) = __$UpdateCompletionFilterEventCopyWithImpl;
@useResult
$Res call({
 TaskCompletionFilter filter
});




}
/// @nodoc
class __$UpdateCompletionFilterEventCopyWithImpl<$Res>
    implements _$UpdateCompletionFilterEventCopyWith<$Res> {
  __$UpdateCompletionFilterEventCopyWithImpl(this._self, this._then);

  final _UpdateCompletionFilterEvent _self;
  final $Res Function(_UpdateCompletionFilterEvent) _then;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(_UpdateCompletionFilterEvent(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskCompletionFilter,
  ));
}


}

/// @nodoc


class _UpdateDifficultyFilterEvent implements TaskSearchBlocEvent {
  const _UpdateDifficultyFilterEvent(this.difficulty);
  

 final  int? difficulty;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateDifficultyFilterEventCopyWith<_UpdateDifficultyFilterEvent> get copyWith => __$UpdateDifficultyFilterEventCopyWithImpl<_UpdateDifficultyFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateDifficultyFilterEvent&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty));
}


@override
int get hashCode => Object.hash(runtimeType,difficulty);

@override
String toString() {
  return 'TaskSearchBlocEvent.updateDifficultyFilter(difficulty: $difficulty)';
}


}

/// @nodoc
abstract mixin class _$UpdateDifficultyFilterEventCopyWith<$Res> implements $TaskSearchBlocEventCopyWith<$Res> {
  factory _$UpdateDifficultyFilterEventCopyWith(_UpdateDifficultyFilterEvent value, $Res Function(_UpdateDifficultyFilterEvent) _then) = __$UpdateDifficultyFilterEventCopyWithImpl;
@useResult
$Res call({
 int? difficulty
});




}
/// @nodoc
class __$UpdateDifficultyFilterEventCopyWithImpl<$Res>
    implements _$UpdateDifficultyFilterEventCopyWith<$Res> {
  __$UpdateDifficultyFilterEventCopyWithImpl(this._self, this._then);

  final _UpdateDifficultyFilterEvent _self;
  final $Res Function(_UpdateDifficultyFilterEvent) _then;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? difficulty = freezed,}) {
  return _then(_UpdateDifficultyFilterEvent(
freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class _ChangeSortFieldEvent implements TaskSearchBlocEvent {
  const _ChangeSortFieldEvent(this.sortField);
  

 final  TaskSortField sortField;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSortFieldEventCopyWith<_ChangeSortFieldEvent> get copyWith => __$ChangeSortFieldEventCopyWithImpl<_ChangeSortFieldEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSortFieldEvent&&(identical(other.sortField, sortField) || other.sortField == sortField));
}


@override
int get hashCode => Object.hash(runtimeType,sortField);

@override
String toString() {
  return 'TaskSearchBlocEvent.changeSortField(sortField: $sortField)';
}


}

/// @nodoc
abstract mixin class _$ChangeSortFieldEventCopyWith<$Res> implements $TaskSearchBlocEventCopyWith<$Res> {
  factory _$ChangeSortFieldEventCopyWith(_ChangeSortFieldEvent value, $Res Function(_ChangeSortFieldEvent) _then) = __$ChangeSortFieldEventCopyWithImpl;
@useResult
$Res call({
 TaskSortField sortField
});




}
/// @nodoc
class __$ChangeSortFieldEventCopyWithImpl<$Res>
    implements _$ChangeSortFieldEventCopyWith<$Res> {
  __$ChangeSortFieldEventCopyWithImpl(this._self, this._then);

  final _ChangeSortFieldEvent _self;
  final $Res Function(_ChangeSortFieldEvent) _then;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortField = null,}) {
  return _then(_ChangeSortFieldEvent(
null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as TaskSortField,
  ));
}


}

/// @nodoc


class _UpdateTimePeriodFilterEvent implements TaskSearchBlocEvent {
  const _UpdateTimePeriodFilterEvent(this.timePeriodType);
  

 final  TimePeriodType? timePeriodType;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateTimePeriodFilterEventCopyWith<_UpdateTimePeriodFilterEvent> get copyWith => __$UpdateTimePeriodFilterEventCopyWithImpl<_UpdateTimePeriodFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateTimePeriodFilterEvent&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType));
}


@override
int get hashCode => Object.hash(runtimeType,timePeriodType);

@override
String toString() {
  return 'TaskSearchBlocEvent.updateTimePeriodFilter(timePeriodType: $timePeriodType)';
}


}

/// @nodoc
abstract mixin class _$UpdateTimePeriodFilterEventCopyWith<$Res> implements $TaskSearchBlocEventCopyWith<$Res> {
  factory _$UpdateTimePeriodFilterEventCopyWith(_UpdateTimePeriodFilterEvent value, $Res Function(_UpdateTimePeriodFilterEvent) _then) = __$UpdateTimePeriodFilterEventCopyWithImpl;
@useResult
$Res call({
 TimePeriodType? timePeriodType
});




}
/// @nodoc
class __$UpdateTimePeriodFilterEventCopyWithImpl<$Res>
    implements _$UpdateTimePeriodFilterEventCopyWith<$Res> {
  __$UpdateTimePeriodFilterEventCopyWithImpl(this._self, this._then);

  final _UpdateTimePeriodFilterEvent _self;
  final $Res Function(_UpdateTimePeriodFilterEvent) _then;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? timePeriodType = freezed,}) {
  return _then(_UpdateTimePeriodFilterEvent(
freezed == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType?,
  ));
}


}

/// @nodoc


class _SelectTaskEvent implements TaskSearchBlocEvent {
  const _SelectTaskEvent(this.taskId);
  

 final  String? taskId;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectTaskEventCopyWith<_SelectTaskEvent> get copyWith => __$SelectTaskEventCopyWithImpl<_SelectTaskEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectTaskEvent&&(identical(other.taskId, taskId) || other.taskId == taskId));
}


@override
int get hashCode => Object.hash(runtimeType,taskId);

@override
String toString() {
  return 'TaskSearchBlocEvent.selectTask(taskId: $taskId)';
}


}

/// @nodoc
abstract mixin class _$SelectTaskEventCopyWith<$Res> implements $TaskSearchBlocEventCopyWith<$Res> {
  factory _$SelectTaskEventCopyWith(_SelectTaskEvent value, $Res Function(_SelectTaskEvent) _then) = __$SelectTaskEventCopyWithImpl;
@useResult
$Res call({
 String? taskId
});




}
/// @nodoc
class __$SelectTaskEventCopyWithImpl<$Res>
    implements _$SelectTaskEventCopyWith<$Res> {
  __$SelectTaskEventCopyWithImpl(this._self, this._then);

  final _SelectTaskEvent _self;
  final $Res Function(_SelectTaskEvent) _then;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = freezed,}) {
  return _then(_SelectTaskEvent(
freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _SetCustomFilterEvent implements TaskSearchBlocEvent {
  const _SetCustomFilterEvent(this.filter);
  

 final  TaskFilterPredicate? filter;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetCustomFilterEventCopyWith<_SetCustomFilterEvent> get copyWith => __$SetCustomFilterEventCopyWithImpl<_SetCustomFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetCustomFilterEvent&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'TaskSearchBlocEvent.setCustomFilter(filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$SetCustomFilterEventCopyWith<$Res> implements $TaskSearchBlocEventCopyWith<$Res> {
  factory _$SetCustomFilterEventCopyWith(_SetCustomFilterEvent value, $Res Function(_SetCustomFilterEvent) _then) = __$SetCustomFilterEventCopyWithImpl;
@useResult
$Res call({
 TaskFilterPredicate? filter
});




}
/// @nodoc
class __$SetCustomFilterEventCopyWithImpl<$Res>
    implements _$SetCustomFilterEventCopyWith<$Res> {
  __$SetCustomFilterEventCopyWithImpl(this._self, this._then);

  final _SetCustomFilterEvent _self;
  final $Res Function(_SetCustomFilterEvent) _then;

/// Create a copy of TaskSearchBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = freezed,}) {
  return _then(_SetCustomFilterEvent(
freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskFilterPredicate?,
  ));
}


}

/// @nodoc
mixin _$TaskSearchBlocState {

 TaskSearchBlocStatus get blocStatus; List<Task> get allTasks; List<Task> get filteredTasks; String get searchQuery; TaskPriorityType? get priorityFilter; TaskCompletionFilter get completionFilter; int? get difficultyFilter; TaskSortField get sortField; TimePeriodType? get timePeriodFilter; String? get selectedTaskId;// extra predicate, useful for hiding descendants when picking a parent
 TaskFilterPredicate? get customFilter;
/// Create a copy of TaskSearchBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskSearchBlocStateCopyWith<TaskSearchBlocState> get copyWith => _$TaskSearchBlocStateCopyWithImpl<TaskSearchBlocState>(this as TaskSearchBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskSearchBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.allTasks, allTasks)&&const DeepCollectionEquality().equals(other.filteredTasks, filteredTasks)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.priorityFilter, priorityFilter) || other.priorityFilter == priorityFilter)&&(identical(other.completionFilter, completionFilter) || other.completionFilter == completionFilter)&&(identical(other.difficultyFilter, difficultyFilter) || other.difficultyFilter == difficultyFilter)&&(identical(other.sortField, sortField) || other.sortField == sortField)&&(identical(other.timePeriodFilter, timePeriodFilter) || other.timePeriodFilter == timePeriodFilter)&&(identical(other.selectedTaskId, selectedTaskId) || other.selectedTaskId == selectedTaskId)&&(identical(other.customFilter, customFilter) || other.customFilter == customFilter));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(allTasks),const DeepCollectionEquality().hash(filteredTasks),searchQuery,priorityFilter,completionFilter,difficultyFilter,sortField,timePeriodFilter,selectedTaskId,customFilter);

@override
String toString() {
  return 'TaskSearchBlocState(blocStatus: $blocStatus, allTasks: $allTasks, filteredTasks: $filteredTasks, searchQuery: $searchQuery, priorityFilter: $priorityFilter, completionFilter: $completionFilter, difficultyFilter: $difficultyFilter, sortField: $sortField, timePeriodFilter: $timePeriodFilter, selectedTaskId: $selectedTaskId, customFilter: $customFilter)';
}


}

/// @nodoc
abstract mixin class $TaskSearchBlocStateCopyWith<$Res>  {
  factory $TaskSearchBlocStateCopyWith(TaskSearchBlocState value, $Res Function(TaskSearchBlocState) _then) = _$TaskSearchBlocStateCopyWithImpl;
@useResult
$Res call({
 TaskSearchBlocStatus blocStatus, List<Task> allTasks, List<Task> filteredTasks, String searchQuery, TaskPriorityType? priorityFilter, TaskCompletionFilter completionFilter, int? difficultyFilter, TaskSortField sortField, TimePeriodType? timePeriodFilter, String? selectedTaskId, TaskFilterPredicate? customFilter
});




}
/// @nodoc
class _$TaskSearchBlocStateCopyWithImpl<$Res>
    implements $TaskSearchBlocStateCopyWith<$Res> {
  _$TaskSearchBlocStateCopyWithImpl(this._self, this._then);

  final TaskSearchBlocState _self;
  final $Res Function(TaskSearchBlocState) _then;

/// Create a copy of TaskSearchBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? allTasks = null,Object? filteredTasks = null,Object? searchQuery = null,Object? priorityFilter = freezed,Object? completionFilter = null,Object? difficultyFilter = freezed,Object? sortField = null,Object? timePeriodFilter = freezed,Object? selectedTaskId = freezed,Object? customFilter = freezed,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as TaskSearchBlocStatus,allTasks: null == allTasks ? _self.allTasks : allTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,filteredTasks: null == filteredTasks ? _self.filteredTasks : filteredTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,priorityFilter: freezed == priorityFilter ? _self.priorityFilter : priorityFilter // ignore: cast_nullable_to_non_nullable
as TaskPriorityType?,completionFilter: null == completionFilter ? _self.completionFilter : completionFilter // ignore: cast_nullable_to_non_nullable
as TaskCompletionFilter,difficultyFilter: freezed == difficultyFilter ? _self.difficultyFilter : difficultyFilter // ignore: cast_nullable_to_non_nullable
as int?,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as TaskSortField,timePeriodFilter: freezed == timePeriodFilter ? _self.timePeriodFilter : timePeriodFilter // ignore: cast_nullable_to_non_nullable
as TimePeriodType?,selectedTaskId: freezed == selectedTaskId ? _self.selectedTaskId : selectedTaskId // ignore: cast_nullable_to_non_nullable
as String?,customFilter: freezed == customFilter ? _self.customFilter : customFilter // ignore: cast_nullable_to_non_nullable
as TaskFilterPredicate?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskSearchBlocState].
extension TaskSearchBlocStatePatterns on TaskSearchBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskSearchBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskSearchBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskSearchBlocState value)  $default,){
final _that = this;
switch (_that) {
case _TaskSearchBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskSearchBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _TaskSearchBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TaskSearchBlocStatus blocStatus,  List<Task> allTasks,  List<Task> filteredTasks,  String searchQuery,  TaskPriorityType? priorityFilter,  TaskCompletionFilter completionFilter,  int? difficultyFilter,  TaskSortField sortField,  TimePeriodType? timePeriodFilter,  String? selectedTaskId,  TaskFilterPredicate? customFilter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskSearchBlocState() when $default != null:
return $default(_that.blocStatus,_that.allTasks,_that.filteredTasks,_that.searchQuery,_that.priorityFilter,_that.completionFilter,_that.difficultyFilter,_that.sortField,_that.timePeriodFilter,_that.selectedTaskId,_that.customFilter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TaskSearchBlocStatus blocStatus,  List<Task> allTasks,  List<Task> filteredTasks,  String searchQuery,  TaskPriorityType? priorityFilter,  TaskCompletionFilter completionFilter,  int? difficultyFilter,  TaskSortField sortField,  TimePeriodType? timePeriodFilter,  String? selectedTaskId,  TaskFilterPredicate? customFilter)  $default,) {final _that = this;
switch (_that) {
case _TaskSearchBlocState():
return $default(_that.blocStatus,_that.allTasks,_that.filteredTasks,_that.searchQuery,_that.priorityFilter,_that.completionFilter,_that.difficultyFilter,_that.sortField,_that.timePeriodFilter,_that.selectedTaskId,_that.customFilter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TaskSearchBlocStatus blocStatus,  List<Task> allTasks,  List<Task> filteredTasks,  String searchQuery,  TaskPriorityType? priorityFilter,  TaskCompletionFilter completionFilter,  int? difficultyFilter,  TaskSortField sortField,  TimePeriodType? timePeriodFilter,  String? selectedTaskId,  TaskFilterPredicate? customFilter)?  $default,) {final _that = this;
switch (_that) {
case _TaskSearchBlocState() when $default != null:
return $default(_that.blocStatus,_that.allTasks,_that.filteredTasks,_that.searchQuery,_that.priorityFilter,_that.completionFilter,_that.difficultyFilter,_that.sortField,_that.timePeriodFilter,_that.selectedTaskId,_that.customFilter);case _:
  return null;

}
}

}

/// @nodoc


class _TaskSearchBlocState implements TaskSearchBlocState {
  const _TaskSearchBlocState({this.blocStatus = TaskSearchBlocStatus.loading, final  List<Task> allTasks = const [], final  List<Task> filteredTasks = const [], this.searchQuery = '', this.priorityFilter, this.completionFilter = TaskCompletionFilter.all, this.difficultyFilter, this.sortField = TaskSortField.deadline, this.timePeriodFilter, this.selectedTaskId, this.customFilter = null}): _allTasks = allTasks,_filteredTasks = filteredTasks;
  

@override@JsonKey() final  TaskSearchBlocStatus blocStatus;
 final  List<Task> _allTasks;
@override@JsonKey() List<Task> get allTasks {
  if (_allTasks is EqualUnmodifiableListView) return _allTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allTasks);
}

 final  List<Task> _filteredTasks;
@override@JsonKey() List<Task> get filteredTasks {
  if (_filteredTasks is EqualUnmodifiableListView) return _filteredTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredTasks);
}

@override@JsonKey() final  String searchQuery;
@override final  TaskPriorityType? priorityFilter;
@override@JsonKey() final  TaskCompletionFilter completionFilter;
@override final  int? difficultyFilter;
@override@JsonKey() final  TaskSortField sortField;
@override final  TimePeriodType? timePeriodFilter;
@override final  String? selectedTaskId;
// extra predicate, useful for hiding descendants when picking a parent
@override@JsonKey() final  TaskFilterPredicate? customFilter;

/// Create a copy of TaskSearchBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskSearchBlocStateCopyWith<_TaskSearchBlocState> get copyWith => __$TaskSearchBlocStateCopyWithImpl<_TaskSearchBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskSearchBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._allTasks, _allTasks)&&const DeepCollectionEquality().equals(other._filteredTasks, _filteredTasks)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.priorityFilter, priorityFilter) || other.priorityFilter == priorityFilter)&&(identical(other.completionFilter, completionFilter) || other.completionFilter == completionFilter)&&(identical(other.difficultyFilter, difficultyFilter) || other.difficultyFilter == difficultyFilter)&&(identical(other.sortField, sortField) || other.sortField == sortField)&&(identical(other.timePeriodFilter, timePeriodFilter) || other.timePeriodFilter == timePeriodFilter)&&(identical(other.selectedTaskId, selectedTaskId) || other.selectedTaskId == selectedTaskId)&&(identical(other.customFilter, customFilter) || other.customFilter == customFilter));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_allTasks),const DeepCollectionEquality().hash(_filteredTasks),searchQuery,priorityFilter,completionFilter,difficultyFilter,sortField,timePeriodFilter,selectedTaskId,customFilter);

@override
String toString() {
  return 'TaskSearchBlocState(blocStatus: $blocStatus, allTasks: $allTasks, filteredTasks: $filteredTasks, searchQuery: $searchQuery, priorityFilter: $priorityFilter, completionFilter: $completionFilter, difficultyFilter: $difficultyFilter, sortField: $sortField, timePeriodFilter: $timePeriodFilter, selectedTaskId: $selectedTaskId, customFilter: $customFilter)';
}


}

/// @nodoc
abstract mixin class _$TaskSearchBlocStateCopyWith<$Res> implements $TaskSearchBlocStateCopyWith<$Res> {
  factory _$TaskSearchBlocStateCopyWith(_TaskSearchBlocState value, $Res Function(_TaskSearchBlocState) _then) = __$TaskSearchBlocStateCopyWithImpl;
@override @useResult
$Res call({
 TaskSearchBlocStatus blocStatus, List<Task> allTasks, List<Task> filteredTasks, String searchQuery, TaskPriorityType? priorityFilter, TaskCompletionFilter completionFilter, int? difficultyFilter, TaskSortField sortField, TimePeriodType? timePeriodFilter, String? selectedTaskId, TaskFilterPredicate? customFilter
});




}
/// @nodoc
class __$TaskSearchBlocStateCopyWithImpl<$Res>
    implements _$TaskSearchBlocStateCopyWith<$Res> {
  __$TaskSearchBlocStateCopyWithImpl(this._self, this._then);

  final _TaskSearchBlocState _self;
  final $Res Function(_TaskSearchBlocState) _then;

/// Create a copy of TaskSearchBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? allTasks = null,Object? filteredTasks = null,Object? searchQuery = null,Object? priorityFilter = freezed,Object? completionFilter = null,Object? difficultyFilter = freezed,Object? sortField = null,Object? timePeriodFilter = freezed,Object? selectedTaskId = freezed,Object? customFilter = freezed,}) {
  return _then(_TaskSearchBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as TaskSearchBlocStatus,allTasks: null == allTasks ? _self._allTasks : allTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,filteredTasks: null == filteredTasks ? _self._filteredTasks : filteredTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,priorityFilter: freezed == priorityFilter ? _self.priorityFilter : priorityFilter // ignore: cast_nullable_to_non_nullable
as TaskPriorityType?,completionFilter: null == completionFilter ? _self.completionFilter : completionFilter // ignore: cast_nullable_to_non_nullable
as TaskCompletionFilter,difficultyFilter: freezed == difficultyFilter ? _self.difficultyFilter : difficultyFilter // ignore: cast_nullable_to_non_nullable
as int?,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as TaskSortField,timePeriodFilter: freezed == timePeriodFilter ? _self.timePeriodFilter : timePeriodFilter // ignore: cast_nullable_to_non_nullable
as TimePeriodType?,selectedTaskId: freezed == selectedTaskId ? _self.selectedTaskId : selectedTaskId // ignore: cast_nullable_to_non_nullable
as String?,customFilter: freezed == customFilter ? _self.customFilter : customFilter // ignore: cast_nullable_to_non_nullable
as TaskFilterPredicate?,
  ));
}


}

// dart format on
