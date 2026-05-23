// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_log_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitLogListBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitLogListBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitLogListBlocEvent()';
}


}

/// @nodoc
class $HabitLogListBlocEventCopyWith<$Res>  {
$HabitLogListBlocEventCopyWith(HabitLogListBlocEvent _, $Res Function(HabitLogListBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitLogListBlocEvent].
extension HabitLogListBlocEventPatterns on HabitLogListBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchHabitEvent value)?  watchHabit,TResult Function( _DeleteLogEvent value)?  deleteLog,TResult Function( _UndoLogDeletionEvent value)?  undoLogDeletion,TResult Function( _ChangeSortOrderEvent value)?  changeSortOrder,TResult Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult Function( _ResetHabitEvent value)?  resetHabit,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that);case _DeleteLogEvent() when deleteLog != null:
return deleteLog(_that);case _UndoLogDeletionEvent() when undoLogDeletion != null:
return undoLogDeletion(_that);case _ChangeSortOrderEvent() when changeSortOrder != null:
return changeSortOrder(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchHabitEvent value)  watchHabit,required TResult Function( _DeleteLogEvent value)  deleteLog,required TResult Function( _UndoLogDeletionEvent value)  undoLogDeletion,required TResult Function( _ChangeSortOrderEvent value)  changeSortOrder,required TResult Function( _UpdateSearchQueryEvent value)  updateSearchQuery,required TResult Function( _ResetHabitEvent value)  resetHabit,}){
final _that = this;
switch (_that) {
case _WatchHabitEvent():
return watchHabit(_that);case _DeleteLogEvent():
return deleteLog(_that);case _UndoLogDeletionEvent():
return undoLogDeletion(_that);case _ChangeSortOrderEvent():
return changeSortOrder(_that);case _UpdateSearchQueryEvent():
return updateSearchQuery(_that);case _ResetHabitEvent():
return resetHabit(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchHabitEvent value)?  watchHabit,TResult? Function( _DeleteLogEvent value)?  deleteLog,TResult? Function( _UndoLogDeletionEvent value)?  undoLogDeletion,TResult? Function( _ChangeSortOrderEvent value)?  changeSortOrder,TResult? Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult? Function( _ResetHabitEvent value)?  resetHabit,}){
final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that);case _DeleteLogEvent() when deleteLog != null:
return deleteLog(_that);case _UndoLogDeletionEvent() when undoLogDeletion != null:
return undoLogDeletion(_that);case _ChangeSortOrderEvent() when changeSortOrder != null:
return changeSortOrder(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String habitId)?  watchHabit,TResult Function( String logId)?  deleteLog,TResult Function( String logId,  bool isBadHabit)?  undoLogDeletion,TResult Function( LogSortOrder sortOrder)?  changeSortOrder,TResult Function( String query)?  updateSearchQuery,TResult Function( Habit habit)?  resetHabit,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that.habitId);case _DeleteLogEvent() when deleteLog != null:
return deleteLog(_that.logId);case _UndoLogDeletionEvent() when undoLogDeletion != null:
return undoLogDeletion(_that.logId,_that.isBadHabit);case _ChangeSortOrderEvent() when changeSortOrder != null:
return changeSortOrder(_that.sortOrder);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that.habit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String habitId)  watchHabit,required TResult Function( String logId)  deleteLog,required TResult Function( String logId,  bool isBadHabit)  undoLogDeletion,required TResult Function( LogSortOrder sortOrder)  changeSortOrder,required TResult Function( String query)  updateSearchQuery,required TResult Function( Habit habit)  resetHabit,}) {final _that = this;
switch (_that) {
case _WatchHabitEvent():
return watchHabit(_that.habitId);case _DeleteLogEvent():
return deleteLog(_that.logId);case _UndoLogDeletionEvent():
return undoLogDeletion(_that.logId,_that.isBadHabit);case _ChangeSortOrderEvent():
return changeSortOrder(_that.sortOrder);case _UpdateSearchQueryEvent():
return updateSearchQuery(_that.query);case _ResetHabitEvent():
return resetHabit(_that.habit);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String habitId)?  watchHabit,TResult? Function( String logId)?  deleteLog,TResult? Function( String logId,  bool isBadHabit)?  undoLogDeletion,TResult? Function( LogSortOrder sortOrder)?  changeSortOrder,TResult? Function( String query)?  updateSearchQuery,TResult? Function( Habit habit)?  resetHabit,}) {final _that = this;
switch (_that) {
case _WatchHabitEvent() when watchHabit != null:
return watchHabit(_that.habitId);case _DeleteLogEvent() when deleteLog != null:
return deleteLog(_that.logId);case _UndoLogDeletionEvent() when undoLogDeletion != null:
return undoLogDeletion(_that.logId,_that.isBadHabit);case _ChangeSortOrderEvent() when changeSortOrder != null:
return changeSortOrder(_that.sortOrder);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that.habit);case _:
  return null;

}
}

}

/// @nodoc


class _WatchHabitEvent implements HabitLogListBlocEvent {
  const _WatchHabitEvent(this.habitId);
  

 final  String habitId;

/// Create a copy of HabitLogListBlocEvent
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
  return 'HabitLogListBlocEvent.watchHabit(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$WatchHabitEventCopyWith<$Res> implements $HabitLogListBlocEventCopyWith<$Res> {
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

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_WatchHabitEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteLogEvent implements HabitLogListBlocEvent {
  const _DeleteLogEvent(this.logId);
  

 final  String logId;

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteLogEventCopyWith<_DeleteLogEvent> get copyWith => __$DeleteLogEventCopyWithImpl<_DeleteLogEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteLogEvent&&(identical(other.logId, logId) || other.logId == logId));
}


@override
int get hashCode => Object.hash(runtimeType,logId);

@override
String toString() {
  return 'HabitLogListBlocEvent.deleteLog(logId: $logId)';
}


}

/// @nodoc
abstract mixin class _$DeleteLogEventCopyWith<$Res> implements $HabitLogListBlocEventCopyWith<$Res> {
  factory _$DeleteLogEventCopyWith(_DeleteLogEvent value, $Res Function(_DeleteLogEvent) _then) = __$DeleteLogEventCopyWithImpl;
@useResult
$Res call({
 String logId
});




}
/// @nodoc
class __$DeleteLogEventCopyWithImpl<$Res>
    implements _$DeleteLogEventCopyWith<$Res> {
  __$DeleteLogEventCopyWithImpl(this._self, this._then);

  final _DeleteLogEvent _self;
  final $Res Function(_DeleteLogEvent) _then;

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? logId = null,}) {
  return _then(_DeleteLogEvent(
null == logId ? _self.logId : logId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UndoLogDeletionEvent implements HabitLogListBlocEvent {
  const _UndoLogDeletionEvent(this.logId, {required this.isBadHabit});
  

 final  String logId;
 final  bool isBadHabit;

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UndoLogDeletionEventCopyWith<_UndoLogDeletionEvent> get copyWith => __$UndoLogDeletionEventCopyWithImpl<_UndoLogDeletionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UndoLogDeletionEvent&&(identical(other.logId, logId) || other.logId == logId)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit));
}


@override
int get hashCode => Object.hash(runtimeType,logId,isBadHabit);

@override
String toString() {
  return 'HabitLogListBlocEvent.undoLogDeletion(logId: $logId, isBadHabit: $isBadHabit)';
}


}

/// @nodoc
abstract mixin class _$UndoLogDeletionEventCopyWith<$Res> implements $HabitLogListBlocEventCopyWith<$Res> {
  factory _$UndoLogDeletionEventCopyWith(_UndoLogDeletionEvent value, $Res Function(_UndoLogDeletionEvent) _then) = __$UndoLogDeletionEventCopyWithImpl;
@useResult
$Res call({
 String logId, bool isBadHabit
});




}
/// @nodoc
class __$UndoLogDeletionEventCopyWithImpl<$Res>
    implements _$UndoLogDeletionEventCopyWith<$Res> {
  __$UndoLogDeletionEventCopyWithImpl(this._self, this._then);

  final _UndoLogDeletionEvent _self;
  final $Res Function(_UndoLogDeletionEvent) _then;

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? logId = null,Object? isBadHabit = null,}) {
  return _then(_UndoLogDeletionEvent(
null == logId ? _self.logId : logId // ignore: cast_nullable_to_non_nullable
as String,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ChangeSortOrderEvent implements HabitLogListBlocEvent {
  const _ChangeSortOrderEvent(this.sortOrder);
  

 final  LogSortOrder sortOrder;

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSortOrderEventCopyWith<_ChangeSortOrderEvent> get copyWith => __$ChangeSortOrderEventCopyWithImpl<_ChangeSortOrderEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSortOrderEvent&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,sortOrder);

@override
String toString() {
  return 'HabitLogListBlocEvent.changeSortOrder(sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$ChangeSortOrderEventCopyWith<$Res> implements $HabitLogListBlocEventCopyWith<$Res> {
  factory _$ChangeSortOrderEventCopyWith(_ChangeSortOrderEvent value, $Res Function(_ChangeSortOrderEvent) _then) = __$ChangeSortOrderEventCopyWithImpl;
@useResult
$Res call({
 LogSortOrder sortOrder
});




}
/// @nodoc
class __$ChangeSortOrderEventCopyWithImpl<$Res>
    implements _$ChangeSortOrderEventCopyWith<$Res> {
  __$ChangeSortOrderEventCopyWithImpl(this._self, this._then);

  final _ChangeSortOrderEvent _self;
  final $Res Function(_ChangeSortOrderEvent) _then;

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortOrder = null,}) {
  return _then(_ChangeSortOrderEvent(
null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as LogSortOrder,
  ));
}


}

/// @nodoc


class _UpdateSearchQueryEvent implements HabitLogListBlocEvent {
  const _UpdateSearchQueryEvent(this.query);
  

 final  String query;

/// Create a copy of HabitLogListBlocEvent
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
  return 'HabitLogListBlocEvent.updateSearchQuery(query: $query)';
}


}

/// @nodoc
abstract mixin class _$UpdateSearchQueryEventCopyWith<$Res> implements $HabitLogListBlocEventCopyWith<$Res> {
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

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_UpdateSearchQueryEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ResetHabitEvent implements HabitLogListBlocEvent {
  const _ResetHabitEvent(this.habit);
  

 final  Habit habit;

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetHabitEventCopyWith<_ResetHabitEvent> get copyWith => __$ResetHabitEventCopyWithImpl<_ResetHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetHabitEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'HabitLogListBlocEvent.resetHabit(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$ResetHabitEventCopyWith<$Res> implements $HabitLogListBlocEventCopyWith<$Res> {
  factory _$ResetHabitEventCopyWith(_ResetHabitEvent value, $Res Function(_ResetHabitEvent) _then) = __$ResetHabitEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$ResetHabitEventCopyWithImpl<$Res>
    implements _$ResetHabitEventCopyWith<$Res> {
  __$ResetHabitEventCopyWithImpl(this._self, this._then);

  final _ResetHabitEvent _self;
  final $Res Function(_ResetHabitEvent) _then;

/// Create a copy of HabitLogListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_ResetHabitEvent(
null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of HabitLogListBlocEvent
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
mixin _$HabitLogListBlocState {

 HabitLogListBlocStatus get blocStatus; Habit? get habit; List<HabitCompletionLog> get completionLogs; LogSortOrder get sortOrder; String get searchQuery; bool get hasAnyLogs;
/// Create a copy of HabitLogListBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitLogListBlocStateCopyWith<HabitLogListBlocState> get copyWith => _$HabitLogListBlocStateCopyWithImpl<HabitLogListBlocState>(this as HabitLogListBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitLogListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.habit, habit) || other.habit == habit)&&const DeepCollectionEquality().equals(other.completionLogs, completionLogs)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.hasAnyLogs, hasAnyLogs) || other.hasAnyLogs == hasAnyLogs));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,habit,const DeepCollectionEquality().hash(completionLogs),sortOrder,searchQuery,hasAnyLogs);

@override
String toString() {
  return 'HabitLogListBlocState(blocStatus: $blocStatus, habit: $habit, completionLogs: $completionLogs, sortOrder: $sortOrder, searchQuery: $searchQuery, hasAnyLogs: $hasAnyLogs)';
}


}

/// @nodoc
abstract mixin class $HabitLogListBlocStateCopyWith<$Res>  {
  factory $HabitLogListBlocStateCopyWith(HabitLogListBlocState value, $Res Function(HabitLogListBlocState) _then) = _$HabitLogListBlocStateCopyWithImpl;
@useResult
$Res call({
 HabitLogListBlocStatus blocStatus, Habit? habit, List<HabitCompletionLog> completionLogs, LogSortOrder sortOrder, String searchQuery, bool hasAnyLogs
});


$HabitCopyWith<$Res>? get habit;

}
/// @nodoc
class _$HabitLogListBlocStateCopyWithImpl<$Res>
    implements $HabitLogListBlocStateCopyWith<$Res> {
  _$HabitLogListBlocStateCopyWithImpl(this._self, this._then);

  final HabitLogListBlocState _self;
  final $Res Function(HabitLogListBlocState) _then;

/// Create a copy of HabitLogListBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? habit = freezed,Object? completionLogs = null,Object? sortOrder = null,Object? searchQuery = null,Object? hasAnyLogs = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitLogListBlocStatus,habit: freezed == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit?,completionLogs: null == completionLogs ? _self.completionLogs : completionLogs // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionLog>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as LogSortOrder,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,hasAnyLogs: null == hasAnyLogs ? _self.hasAnyLogs : hasAnyLogs // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HabitLogListBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get habit {
    if (_self.habit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.habit!, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}


/// Adds pattern-matching-related methods to [HabitLogListBlocState].
extension HabitLogListBlocStatePatterns on HabitLogListBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitLogListBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitLogListBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitLogListBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitLogListBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitLogListBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitLogListBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HabitLogListBlocStatus blocStatus,  Habit? habit,  List<HabitCompletionLog> completionLogs,  LogSortOrder sortOrder,  String searchQuery,  bool hasAnyLogs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitLogListBlocState() when $default != null:
return $default(_that.blocStatus,_that.habit,_that.completionLogs,_that.sortOrder,_that.searchQuery,_that.hasAnyLogs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HabitLogListBlocStatus blocStatus,  Habit? habit,  List<HabitCompletionLog> completionLogs,  LogSortOrder sortOrder,  String searchQuery,  bool hasAnyLogs)  $default,) {final _that = this;
switch (_that) {
case _HabitLogListBlocState():
return $default(_that.blocStatus,_that.habit,_that.completionLogs,_that.sortOrder,_that.searchQuery,_that.hasAnyLogs);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HabitLogListBlocStatus blocStatus,  Habit? habit,  List<HabitCompletionLog> completionLogs,  LogSortOrder sortOrder,  String searchQuery,  bool hasAnyLogs)?  $default,) {final _that = this;
switch (_that) {
case _HabitLogListBlocState() when $default != null:
return $default(_that.blocStatus,_that.habit,_that.completionLogs,_that.sortOrder,_that.searchQuery,_that.hasAnyLogs);case _:
  return null;

}
}

}

/// @nodoc


class _HabitLogListBlocState implements HabitLogListBlocState {
  const _HabitLogListBlocState({this.blocStatus = HabitLogListBlocStatus.loading, this.habit, final  List<HabitCompletionLog> completionLogs = const [], this.sortOrder = LogSortOrder.newestFirst, this.searchQuery = '', this.hasAnyLogs = false}): _completionLogs = completionLogs;
  

@override@JsonKey() final  HabitLogListBlocStatus blocStatus;
@override final  Habit? habit;
 final  List<HabitCompletionLog> _completionLogs;
@override@JsonKey() List<HabitCompletionLog> get completionLogs {
  if (_completionLogs is EqualUnmodifiableListView) return _completionLogs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completionLogs);
}

@override@JsonKey() final  LogSortOrder sortOrder;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool hasAnyLogs;

/// Create a copy of HabitLogListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitLogListBlocStateCopyWith<_HabitLogListBlocState> get copyWith => __$HabitLogListBlocStateCopyWithImpl<_HabitLogListBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitLogListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.habit, habit) || other.habit == habit)&&const DeepCollectionEquality().equals(other._completionLogs, _completionLogs)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.hasAnyLogs, hasAnyLogs) || other.hasAnyLogs == hasAnyLogs));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,habit,const DeepCollectionEquality().hash(_completionLogs),sortOrder,searchQuery,hasAnyLogs);

@override
String toString() {
  return 'HabitLogListBlocState(blocStatus: $blocStatus, habit: $habit, completionLogs: $completionLogs, sortOrder: $sortOrder, searchQuery: $searchQuery, hasAnyLogs: $hasAnyLogs)';
}


}

/// @nodoc
abstract mixin class _$HabitLogListBlocStateCopyWith<$Res> implements $HabitLogListBlocStateCopyWith<$Res> {
  factory _$HabitLogListBlocStateCopyWith(_HabitLogListBlocState value, $Res Function(_HabitLogListBlocState) _then) = __$HabitLogListBlocStateCopyWithImpl;
@override @useResult
$Res call({
 HabitLogListBlocStatus blocStatus, Habit? habit, List<HabitCompletionLog> completionLogs, LogSortOrder sortOrder, String searchQuery, bool hasAnyLogs
});


@override $HabitCopyWith<$Res>? get habit;

}
/// @nodoc
class __$HabitLogListBlocStateCopyWithImpl<$Res>
    implements _$HabitLogListBlocStateCopyWith<$Res> {
  __$HabitLogListBlocStateCopyWithImpl(this._self, this._then);

  final _HabitLogListBlocState _self;
  final $Res Function(_HabitLogListBlocState) _then;

/// Create a copy of HabitLogListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? habit = freezed,Object? completionLogs = null,Object? sortOrder = null,Object? searchQuery = null,Object? hasAnyLogs = null,}) {
  return _then(_HabitLogListBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitLogListBlocStatus,habit: freezed == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit?,completionLogs: null == completionLogs ? _self._completionLogs : completionLogs // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionLog>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as LogSortOrder,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,hasAnyLogs: null == hasAnyLogs ? _self.hasAnyLogs : hasAnyLogs // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HabitLogListBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get habit {
    if (_self.habit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.habit!, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

// dart format on
