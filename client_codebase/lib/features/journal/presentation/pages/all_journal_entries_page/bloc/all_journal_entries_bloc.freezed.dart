// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'all_journal_entries_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AllJournalEntriesBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllJournalEntriesBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AllJournalEntriesBlocEvent()';
}


}

/// @nodoc
class $AllJournalEntriesBlocEventCopyWith<$Res>  {
$AllJournalEntriesBlocEventCopyWith(AllJournalEntriesBlocEvent _, $Res Function(AllJournalEntriesBlocEvent) __);
}


/// Adds pattern-matching-related methods to [AllJournalEntriesBlocEvent].
extension AllJournalEntriesBlocEventPatterns on AllJournalEntriesBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchEntriesEvent value)?  watchEntries,TResult Function( _WatchGlobalQuestionSetsEvent value)?  watchGlobalQuestionSets,TResult Function( _DeleteEntryEvent value)?  deleteEntry,TResult Function( _UndoDeletionEvent value)?  undoDeletion,TResult Function( _AnalyzeEntryWithAiEvent value)?  analyzeEntryWithAi,TResult Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult Function( _UpdatePeriodTypeFilterEvent value)?  updatePeriodTypeFilter,TResult Function( _UpdateEntryTypeFilterEvent value)?  updateEntryTypeFilter,TResult Function( _UpdateGoalFilterEvent value)?  updateGoalFilter,TResult Function( _ChangeSortFieldEvent value)?  changeSortField,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchEntriesEvent() when watchEntries != null:
return watchEntries(_that);case _WatchGlobalQuestionSetsEvent() when watchGlobalQuestionSets != null:
return watchGlobalQuestionSets(_that);case _DeleteEntryEvent() when deleteEntry != null:
return deleteEntry(_that);case _UndoDeletionEvent() when undoDeletion != null:
return undoDeletion(_that);case _AnalyzeEntryWithAiEvent() when analyzeEntryWithAi != null:
return analyzeEntryWithAi(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that);case _UpdatePeriodTypeFilterEvent() when updatePeriodTypeFilter != null:
return updatePeriodTypeFilter(_that);case _UpdateEntryTypeFilterEvent() when updateEntryTypeFilter != null:
return updateEntryTypeFilter(_that);case _UpdateGoalFilterEvent() when updateGoalFilter != null:
return updateGoalFilter(_that);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchEntriesEvent value)  watchEntries,required TResult Function( _WatchGlobalQuestionSetsEvent value)  watchGlobalQuestionSets,required TResult Function( _DeleteEntryEvent value)  deleteEntry,required TResult Function( _UndoDeletionEvent value)  undoDeletion,required TResult Function( _AnalyzeEntryWithAiEvent value)  analyzeEntryWithAi,required TResult Function( _UpdateSearchQueryEvent value)  updateSearchQuery,required TResult Function( _UpdatePeriodTypeFilterEvent value)  updatePeriodTypeFilter,required TResult Function( _UpdateEntryTypeFilterEvent value)  updateEntryTypeFilter,required TResult Function( _UpdateGoalFilterEvent value)  updateGoalFilter,required TResult Function( _ChangeSortFieldEvent value)  changeSortField,}){
final _that = this;
switch (_that) {
case _WatchEntriesEvent():
return watchEntries(_that);case _WatchGlobalQuestionSetsEvent():
return watchGlobalQuestionSets(_that);case _DeleteEntryEvent():
return deleteEntry(_that);case _UndoDeletionEvent():
return undoDeletion(_that);case _AnalyzeEntryWithAiEvent():
return analyzeEntryWithAi(_that);case _UpdateSearchQueryEvent():
return updateSearchQuery(_that);case _UpdatePeriodTypeFilterEvent():
return updatePeriodTypeFilter(_that);case _UpdateEntryTypeFilterEvent():
return updateEntryTypeFilter(_that);case _UpdateGoalFilterEvent():
return updateGoalFilter(_that);case _ChangeSortFieldEvent():
return changeSortField(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchEntriesEvent value)?  watchEntries,TResult? Function( _WatchGlobalQuestionSetsEvent value)?  watchGlobalQuestionSets,TResult? Function( _DeleteEntryEvent value)?  deleteEntry,TResult? Function( _UndoDeletionEvent value)?  undoDeletion,TResult? Function( _AnalyzeEntryWithAiEvent value)?  analyzeEntryWithAi,TResult? Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult? Function( _UpdatePeriodTypeFilterEvent value)?  updatePeriodTypeFilter,TResult? Function( _UpdateEntryTypeFilterEvent value)?  updateEntryTypeFilter,TResult? Function( _UpdateGoalFilterEvent value)?  updateGoalFilter,TResult? Function( _ChangeSortFieldEvent value)?  changeSortField,}){
final _that = this;
switch (_that) {
case _WatchEntriesEvent() when watchEntries != null:
return watchEntries(_that);case _WatchGlobalQuestionSetsEvent() when watchGlobalQuestionSets != null:
return watchGlobalQuestionSets(_that);case _DeleteEntryEvent() when deleteEntry != null:
return deleteEntry(_that);case _UndoDeletionEvent() when undoDeletion != null:
return undoDeletion(_that);case _AnalyzeEntryWithAiEvent() when analyzeEntryWithAi != null:
return analyzeEntryWithAi(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that);case _UpdatePeriodTypeFilterEvent() when updatePeriodTypeFilter != null:
return updatePeriodTypeFilter(_that);case _UpdateEntryTypeFilterEvent() when updateEntryTypeFilter != null:
return updateEntryTypeFilter(_that);case _UpdateGoalFilterEvent() when updateGoalFilter != null:
return updateGoalFilter(_that);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchEntries,TResult Function()?  watchGlobalQuestionSets,TResult Function( JournalEntry entry)?  deleteEntry,TResult Function( JournalEntry entry)?  undoDeletion,TResult Function( JournalEntry entry)?  analyzeEntryWithAi,TResult Function( String query)?  updateSearchQuery,TResult Function( TimePeriodType? periodType)?  updatePeriodTypeFilter,TResult Function( JournalEntryTypeFilter filter)?  updateEntryTypeFilter,TResult Function( JournalGoalFilter filter)?  updateGoalFilter,TResult Function( JournalSortField field)?  changeSortField,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchEntriesEvent() when watchEntries != null:
return watchEntries();case _WatchGlobalQuestionSetsEvent() when watchGlobalQuestionSets != null:
return watchGlobalQuestionSets();case _DeleteEntryEvent() when deleteEntry != null:
return deleteEntry(_that.entry);case _UndoDeletionEvent() when undoDeletion != null:
return undoDeletion(_that.entry);case _AnalyzeEntryWithAiEvent() when analyzeEntryWithAi != null:
return analyzeEntryWithAi(_that.entry);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdatePeriodTypeFilterEvent() when updatePeriodTypeFilter != null:
return updatePeriodTypeFilter(_that.periodType);case _UpdateEntryTypeFilterEvent() when updateEntryTypeFilter != null:
return updateEntryTypeFilter(_that.filter);case _UpdateGoalFilterEvent() when updateGoalFilter != null:
return updateGoalFilter(_that.filter);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that.field);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchEntries,required TResult Function()  watchGlobalQuestionSets,required TResult Function( JournalEntry entry)  deleteEntry,required TResult Function( JournalEntry entry)  undoDeletion,required TResult Function( JournalEntry entry)  analyzeEntryWithAi,required TResult Function( String query)  updateSearchQuery,required TResult Function( TimePeriodType? periodType)  updatePeriodTypeFilter,required TResult Function( JournalEntryTypeFilter filter)  updateEntryTypeFilter,required TResult Function( JournalGoalFilter filter)  updateGoalFilter,required TResult Function( JournalSortField field)  changeSortField,}) {final _that = this;
switch (_that) {
case _WatchEntriesEvent():
return watchEntries();case _WatchGlobalQuestionSetsEvent():
return watchGlobalQuestionSets();case _DeleteEntryEvent():
return deleteEntry(_that.entry);case _UndoDeletionEvent():
return undoDeletion(_that.entry);case _AnalyzeEntryWithAiEvent():
return analyzeEntryWithAi(_that.entry);case _UpdateSearchQueryEvent():
return updateSearchQuery(_that.query);case _UpdatePeriodTypeFilterEvent():
return updatePeriodTypeFilter(_that.periodType);case _UpdateEntryTypeFilterEvent():
return updateEntryTypeFilter(_that.filter);case _UpdateGoalFilterEvent():
return updateGoalFilter(_that.filter);case _ChangeSortFieldEvent():
return changeSortField(_that.field);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchEntries,TResult? Function()?  watchGlobalQuestionSets,TResult? Function( JournalEntry entry)?  deleteEntry,TResult? Function( JournalEntry entry)?  undoDeletion,TResult? Function( JournalEntry entry)?  analyzeEntryWithAi,TResult? Function( String query)?  updateSearchQuery,TResult? Function( TimePeriodType? periodType)?  updatePeriodTypeFilter,TResult? Function( JournalEntryTypeFilter filter)?  updateEntryTypeFilter,TResult? Function( JournalGoalFilter filter)?  updateGoalFilter,TResult? Function( JournalSortField field)?  changeSortField,}) {final _that = this;
switch (_that) {
case _WatchEntriesEvent() when watchEntries != null:
return watchEntries();case _WatchGlobalQuestionSetsEvent() when watchGlobalQuestionSets != null:
return watchGlobalQuestionSets();case _DeleteEntryEvent() when deleteEntry != null:
return deleteEntry(_that.entry);case _UndoDeletionEvent() when undoDeletion != null:
return undoDeletion(_that.entry);case _AnalyzeEntryWithAiEvent() when analyzeEntryWithAi != null:
return analyzeEntryWithAi(_that.entry);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdatePeriodTypeFilterEvent() when updatePeriodTypeFilter != null:
return updatePeriodTypeFilter(_that.periodType);case _UpdateEntryTypeFilterEvent() when updateEntryTypeFilter != null:
return updateEntryTypeFilter(_that.filter);case _UpdateGoalFilterEvent() when updateGoalFilter != null:
return updateGoalFilter(_that.filter);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that.field);case _:
  return null;

}
}

}

/// @nodoc


class _WatchEntriesEvent implements AllJournalEntriesBlocEvent {
  const _WatchEntriesEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchEntriesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.watchEntries()';
}


}




/// @nodoc


class _WatchGlobalQuestionSetsEvent implements AllJournalEntriesBlocEvent {
  const _WatchGlobalQuestionSetsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchGlobalQuestionSetsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.watchGlobalQuestionSets()';
}


}




/// @nodoc


class _DeleteEntryEvent implements AllJournalEntriesBlocEvent {
  const _DeleteEntryEvent(this.entry);
  

 final  JournalEntry entry;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteEntryEventCopyWith<_DeleteEntryEvent> get copyWith => __$DeleteEntryEventCopyWithImpl<_DeleteEntryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteEntryEvent&&(identical(other.entry, entry) || other.entry == entry));
}


@override
int get hashCode => Object.hash(runtimeType,entry);

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.deleteEntry(entry: $entry)';
}


}

/// @nodoc
abstract mixin class _$DeleteEntryEventCopyWith<$Res> implements $AllJournalEntriesBlocEventCopyWith<$Res> {
  factory _$DeleteEntryEventCopyWith(_DeleteEntryEvent value, $Res Function(_DeleteEntryEvent) _then) = __$DeleteEntryEventCopyWithImpl;
@useResult
$Res call({
 JournalEntry entry
});


$JournalEntryCopyWith<$Res> get entry;

}
/// @nodoc
class __$DeleteEntryEventCopyWithImpl<$Res>
    implements _$DeleteEntryEventCopyWith<$Res> {
  __$DeleteEntryEventCopyWithImpl(this._self, this._then);

  final _DeleteEntryEvent _self;
  final $Res Function(_DeleteEntryEvent) _then;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,}) {
  return _then(_DeleteEntryEvent(
null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as JournalEntry,
  ));
}

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<$Res> get entry {
  
  return $JournalEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class _UndoDeletionEvent implements AllJournalEntriesBlocEvent {
  const _UndoDeletionEvent(this.entry);
  

 final  JournalEntry entry;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UndoDeletionEventCopyWith<_UndoDeletionEvent> get copyWith => __$UndoDeletionEventCopyWithImpl<_UndoDeletionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UndoDeletionEvent&&(identical(other.entry, entry) || other.entry == entry));
}


@override
int get hashCode => Object.hash(runtimeType,entry);

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.undoDeletion(entry: $entry)';
}


}

/// @nodoc
abstract mixin class _$UndoDeletionEventCopyWith<$Res> implements $AllJournalEntriesBlocEventCopyWith<$Res> {
  factory _$UndoDeletionEventCopyWith(_UndoDeletionEvent value, $Res Function(_UndoDeletionEvent) _then) = __$UndoDeletionEventCopyWithImpl;
@useResult
$Res call({
 JournalEntry entry
});


$JournalEntryCopyWith<$Res> get entry;

}
/// @nodoc
class __$UndoDeletionEventCopyWithImpl<$Res>
    implements _$UndoDeletionEventCopyWith<$Res> {
  __$UndoDeletionEventCopyWithImpl(this._self, this._then);

  final _UndoDeletionEvent _self;
  final $Res Function(_UndoDeletionEvent) _then;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,}) {
  return _then(_UndoDeletionEvent(
null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as JournalEntry,
  ));
}

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<$Res> get entry {
  
  return $JournalEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class _AnalyzeEntryWithAiEvent implements AllJournalEntriesBlocEvent {
  const _AnalyzeEntryWithAiEvent(this.entry);
  

 final  JournalEntry entry;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalyzeEntryWithAiEventCopyWith<_AnalyzeEntryWithAiEvent> get copyWith => __$AnalyzeEntryWithAiEventCopyWithImpl<_AnalyzeEntryWithAiEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyzeEntryWithAiEvent&&(identical(other.entry, entry) || other.entry == entry));
}


@override
int get hashCode => Object.hash(runtimeType,entry);

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.analyzeEntryWithAi(entry: $entry)';
}


}

/// @nodoc
abstract mixin class _$AnalyzeEntryWithAiEventCopyWith<$Res> implements $AllJournalEntriesBlocEventCopyWith<$Res> {
  factory _$AnalyzeEntryWithAiEventCopyWith(_AnalyzeEntryWithAiEvent value, $Res Function(_AnalyzeEntryWithAiEvent) _then) = __$AnalyzeEntryWithAiEventCopyWithImpl;
@useResult
$Res call({
 JournalEntry entry
});


$JournalEntryCopyWith<$Res> get entry;

}
/// @nodoc
class __$AnalyzeEntryWithAiEventCopyWithImpl<$Res>
    implements _$AnalyzeEntryWithAiEventCopyWith<$Res> {
  __$AnalyzeEntryWithAiEventCopyWithImpl(this._self, this._then);

  final _AnalyzeEntryWithAiEvent _self;
  final $Res Function(_AnalyzeEntryWithAiEvent) _then;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,}) {
  return _then(_AnalyzeEntryWithAiEvent(
null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as JournalEntry,
  ));
}

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<$Res> get entry {
  
  return $JournalEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class _UpdateSearchQueryEvent implements AllJournalEntriesBlocEvent {
  const _UpdateSearchQueryEvent(this.query);
  

 final  String query;

/// Create a copy of AllJournalEntriesBlocEvent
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
  return 'AllJournalEntriesBlocEvent.updateSearchQuery(query: $query)';
}


}

/// @nodoc
abstract mixin class _$UpdateSearchQueryEventCopyWith<$Res> implements $AllJournalEntriesBlocEventCopyWith<$Res> {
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

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_UpdateSearchQueryEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdatePeriodTypeFilterEvent implements AllJournalEntriesBlocEvent {
  const _UpdatePeriodTypeFilterEvent(this.periodType);
  

 final  TimePeriodType? periodType;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePeriodTypeFilterEventCopyWith<_UpdatePeriodTypeFilterEvent> get copyWith => __$UpdatePeriodTypeFilterEventCopyWithImpl<_UpdatePeriodTypeFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePeriodTypeFilterEvent&&(identical(other.periodType, periodType) || other.periodType == periodType));
}


@override
int get hashCode => Object.hash(runtimeType,periodType);

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.updatePeriodTypeFilter(periodType: $periodType)';
}


}

/// @nodoc
abstract mixin class _$UpdatePeriodTypeFilterEventCopyWith<$Res> implements $AllJournalEntriesBlocEventCopyWith<$Res> {
  factory _$UpdatePeriodTypeFilterEventCopyWith(_UpdatePeriodTypeFilterEvent value, $Res Function(_UpdatePeriodTypeFilterEvent) _then) = __$UpdatePeriodTypeFilterEventCopyWithImpl;
@useResult
$Res call({
 TimePeriodType? periodType
});




}
/// @nodoc
class __$UpdatePeriodTypeFilterEventCopyWithImpl<$Res>
    implements _$UpdatePeriodTypeFilterEventCopyWith<$Res> {
  __$UpdatePeriodTypeFilterEventCopyWithImpl(this._self, this._then);

  final _UpdatePeriodTypeFilterEvent _self;
  final $Res Function(_UpdatePeriodTypeFilterEvent) _then;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? periodType = freezed,}) {
  return _then(_UpdatePeriodTypeFilterEvent(
freezed == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType?,
  ));
}


}

/// @nodoc


class _UpdateEntryTypeFilterEvent implements AllJournalEntriesBlocEvent {
  const _UpdateEntryTypeFilterEvent(this.filter);
  

 final  JournalEntryTypeFilter filter;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateEntryTypeFilterEventCopyWith<_UpdateEntryTypeFilterEvent> get copyWith => __$UpdateEntryTypeFilterEventCopyWithImpl<_UpdateEntryTypeFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateEntryTypeFilterEvent&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.updateEntryTypeFilter(filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$UpdateEntryTypeFilterEventCopyWith<$Res> implements $AllJournalEntriesBlocEventCopyWith<$Res> {
  factory _$UpdateEntryTypeFilterEventCopyWith(_UpdateEntryTypeFilterEvent value, $Res Function(_UpdateEntryTypeFilterEvent) _then) = __$UpdateEntryTypeFilterEventCopyWithImpl;
@useResult
$Res call({
 JournalEntryTypeFilter filter
});




}
/// @nodoc
class __$UpdateEntryTypeFilterEventCopyWithImpl<$Res>
    implements _$UpdateEntryTypeFilterEventCopyWith<$Res> {
  __$UpdateEntryTypeFilterEventCopyWithImpl(this._self, this._then);

  final _UpdateEntryTypeFilterEvent _self;
  final $Res Function(_UpdateEntryTypeFilterEvent) _then;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(_UpdateEntryTypeFilterEvent(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as JournalEntryTypeFilter,
  ));
}


}

/// @nodoc


class _UpdateGoalFilterEvent implements AllJournalEntriesBlocEvent {
  const _UpdateGoalFilterEvent(this.filter);
  

 final  JournalGoalFilter filter;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateGoalFilterEventCopyWith<_UpdateGoalFilterEvent> get copyWith => __$UpdateGoalFilterEventCopyWithImpl<_UpdateGoalFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateGoalFilterEvent&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.updateGoalFilter(filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$UpdateGoalFilterEventCopyWith<$Res> implements $AllJournalEntriesBlocEventCopyWith<$Res> {
  factory _$UpdateGoalFilterEventCopyWith(_UpdateGoalFilterEvent value, $Res Function(_UpdateGoalFilterEvent) _then) = __$UpdateGoalFilterEventCopyWithImpl;
@useResult
$Res call({
 JournalGoalFilter filter
});




}
/// @nodoc
class __$UpdateGoalFilterEventCopyWithImpl<$Res>
    implements _$UpdateGoalFilterEventCopyWith<$Res> {
  __$UpdateGoalFilterEventCopyWithImpl(this._self, this._then);

  final _UpdateGoalFilterEvent _self;
  final $Res Function(_UpdateGoalFilterEvent) _then;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(_UpdateGoalFilterEvent(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as JournalGoalFilter,
  ));
}


}

/// @nodoc


class _ChangeSortFieldEvent implements AllJournalEntriesBlocEvent {
  const _ChangeSortFieldEvent(this.field);
  

 final  JournalSortField field;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSortFieldEventCopyWith<_ChangeSortFieldEvent> get copyWith => __$ChangeSortFieldEventCopyWithImpl<_ChangeSortFieldEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSortFieldEvent&&(identical(other.field, field) || other.field == field));
}


@override
int get hashCode => Object.hash(runtimeType,field);

@override
String toString() {
  return 'AllJournalEntriesBlocEvent.changeSortField(field: $field)';
}


}

/// @nodoc
abstract mixin class _$ChangeSortFieldEventCopyWith<$Res> implements $AllJournalEntriesBlocEventCopyWith<$Res> {
  factory _$ChangeSortFieldEventCopyWith(_ChangeSortFieldEvent value, $Res Function(_ChangeSortFieldEvent) _then) = __$ChangeSortFieldEventCopyWithImpl;
@useResult
$Res call({
 JournalSortField field
});




}
/// @nodoc
class __$ChangeSortFieldEventCopyWithImpl<$Res>
    implements _$ChangeSortFieldEventCopyWith<$Res> {
  __$ChangeSortFieldEventCopyWithImpl(this._self, this._then);

  final _ChangeSortFieldEvent _self;
  final $Res Function(_ChangeSortFieldEvent) _then;

/// Create a copy of AllJournalEntriesBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field = null,}) {
  return _then(_ChangeSortFieldEvent(
null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as JournalSortField,
  ));
}


}

/// @nodoc
mixin _$AllJournalEntriesBlocState {

 AllJournalEntriesBlocStatus get blocStatus;// raw stream output before filtering
 List<JournalEntry> get allEntries;// after filters and sort
 List<JournalEntry> get entries; List<String> get analyzingEntryIds; String get searchQuery;// null means all period types
 TimePeriodType? get selectedPeriodType; JournalEntryTypeFilter get entryTypeFilter; JournalGoalFilter get goalFilter; JournalSortField get sortField;// question sets not tied to any premade goal
 List<GuidedJournalQuestionSet> get globalQuestionSets;
/// Create a copy of AllJournalEntriesBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllJournalEntriesBlocStateCopyWith<AllJournalEntriesBlocState> get copyWith => _$AllJournalEntriesBlocStateCopyWithImpl<AllJournalEntriesBlocState>(this as AllJournalEntriesBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllJournalEntriesBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.allEntries, allEntries)&&const DeepCollectionEquality().equals(other.entries, entries)&&const DeepCollectionEquality().equals(other.analyzingEntryIds, analyzingEntryIds)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.selectedPeriodType, selectedPeriodType) || other.selectedPeriodType == selectedPeriodType)&&(identical(other.entryTypeFilter, entryTypeFilter) || other.entryTypeFilter == entryTypeFilter)&&(identical(other.goalFilter, goalFilter) || other.goalFilter == goalFilter)&&(identical(other.sortField, sortField) || other.sortField == sortField)&&const DeepCollectionEquality().equals(other.globalQuestionSets, globalQuestionSets));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(allEntries),const DeepCollectionEquality().hash(entries),const DeepCollectionEquality().hash(analyzingEntryIds),searchQuery,selectedPeriodType,entryTypeFilter,goalFilter,sortField,const DeepCollectionEquality().hash(globalQuestionSets));

@override
String toString() {
  return 'AllJournalEntriesBlocState(blocStatus: $blocStatus, allEntries: $allEntries, entries: $entries, analyzingEntryIds: $analyzingEntryIds, searchQuery: $searchQuery, selectedPeriodType: $selectedPeriodType, entryTypeFilter: $entryTypeFilter, goalFilter: $goalFilter, sortField: $sortField, globalQuestionSets: $globalQuestionSets)';
}


}

/// @nodoc
abstract mixin class $AllJournalEntriesBlocStateCopyWith<$Res>  {
  factory $AllJournalEntriesBlocStateCopyWith(AllJournalEntriesBlocState value, $Res Function(AllJournalEntriesBlocState) _then) = _$AllJournalEntriesBlocStateCopyWithImpl;
@useResult
$Res call({
 AllJournalEntriesBlocStatus blocStatus, List<JournalEntry> allEntries, List<JournalEntry> entries, List<String> analyzingEntryIds, String searchQuery, TimePeriodType? selectedPeriodType, JournalEntryTypeFilter entryTypeFilter, JournalGoalFilter goalFilter, JournalSortField sortField, List<GuidedJournalQuestionSet> globalQuestionSets
});




}
/// @nodoc
class _$AllJournalEntriesBlocStateCopyWithImpl<$Res>
    implements $AllJournalEntriesBlocStateCopyWith<$Res> {
  _$AllJournalEntriesBlocStateCopyWithImpl(this._self, this._then);

  final AllJournalEntriesBlocState _self;
  final $Res Function(AllJournalEntriesBlocState) _then;

/// Create a copy of AllJournalEntriesBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? allEntries = null,Object? entries = null,Object? analyzingEntryIds = null,Object? searchQuery = null,Object? selectedPeriodType = freezed,Object? entryTypeFilter = null,Object? goalFilter = null,Object? sortField = null,Object? globalQuestionSets = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as AllJournalEntriesBlocStatus,allEntries: null == allEntries ? _self.allEntries : allEntries // ignore: cast_nullable_to_non_nullable
as List<JournalEntry>,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<JournalEntry>,analyzingEntryIds: null == analyzingEntryIds ? _self.analyzingEntryIds : analyzingEntryIds // ignore: cast_nullable_to_non_nullable
as List<String>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,selectedPeriodType: freezed == selectedPeriodType ? _self.selectedPeriodType : selectedPeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType?,entryTypeFilter: null == entryTypeFilter ? _self.entryTypeFilter : entryTypeFilter // ignore: cast_nullable_to_non_nullable
as JournalEntryTypeFilter,goalFilter: null == goalFilter ? _self.goalFilter : goalFilter // ignore: cast_nullable_to_non_nullable
as JournalGoalFilter,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as JournalSortField,globalQuestionSets: null == globalQuestionSets ? _self.globalQuestionSets : globalQuestionSets // ignore: cast_nullable_to_non_nullable
as List<GuidedJournalQuestionSet>,
  ));
}

}


/// Adds pattern-matching-related methods to [AllJournalEntriesBlocState].
extension AllJournalEntriesBlocStatePatterns on AllJournalEntriesBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllJournalEntriesBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllJournalEntriesBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllJournalEntriesBlocState value)  $default,){
final _that = this;
switch (_that) {
case _AllJournalEntriesBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllJournalEntriesBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _AllJournalEntriesBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AllJournalEntriesBlocStatus blocStatus,  List<JournalEntry> allEntries,  List<JournalEntry> entries,  List<String> analyzingEntryIds,  String searchQuery,  TimePeriodType? selectedPeriodType,  JournalEntryTypeFilter entryTypeFilter,  JournalGoalFilter goalFilter,  JournalSortField sortField,  List<GuidedJournalQuestionSet> globalQuestionSets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllJournalEntriesBlocState() when $default != null:
return $default(_that.blocStatus,_that.allEntries,_that.entries,_that.analyzingEntryIds,_that.searchQuery,_that.selectedPeriodType,_that.entryTypeFilter,_that.goalFilter,_that.sortField,_that.globalQuestionSets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AllJournalEntriesBlocStatus blocStatus,  List<JournalEntry> allEntries,  List<JournalEntry> entries,  List<String> analyzingEntryIds,  String searchQuery,  TimePeriodType? selectedPeriodType,  JournalEntryTypeFilter entryTypeFilter,  JournalGoalFilter goalFilter,  JournalSortField sortField,  List<GuidedJournalQuestionSet> globalQuestionSets)  $default,) {final _that = this;
switch (_that) {
case _AllJournalEntriesBlocState():
return $default(_that.blocStatus,_that.allEntries,_that.entries,_that.analyzingEntryIds,_that.searchQuery,_that.selectedPeriodType,_that.entryTypeFilter,_that.goalFilter,_that.sortField,_that.globalQuestionSets);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AllJournalEntriesBlocStatus blocStatus,  List<JournalEntry> allEntries,  List<JournalEntry> entries,  List<String> analyzingEntryIds,  String searchQuery,  TimePeriodType? selectedPeriodType,  JournalEntryTypeFilter entryTypeFilter,  JournalGoalFilter goalFilter,  JournalSortField sortField,  List<GuidedJournalQuestionSet> globalQuestionSets)?  $default,) {final _that = this;
switch (_that) {
case _AllJournalEntriesBlocState() when $default != null:
return $default(_that.blocStatus,_that.allEntries,_that.entries,_that.analyzingEntryIds,_that.searchQuery,_that.selectedPeriodType,_that.entryTypeFilter,_that.goalFilter,_that.sortField,_that.globalQuestionSets);case _:
  return null;

}
}

}

/// @nodoc


class _AllJournalEntriesBlocState implements AllJournalEntriesBlocState {
  const _AllJournalEntriesBlocState({this.blocStatus = AllJournalEntriesBlocStatus.loading, final  List<JournalEntry> allEntries = const [], final  List<JournalEntry> entries = const [], final  List<String> analyzingEntryIds = const [], this.searchQuery = '', this.selectedPeriodType, this.entryTypeFilter = JournalEntryTypeFilter.all, this.goalFilter = JournalGoalFilter.all, this.sortField = JournalSortField.date, final  List<GuidedJournalQuestionSet> globalQuestionSets = const []}): _allEntries = allEntries,_entries = entries,_analyzingEntryIds = analyzingEntryIds,_globalQuestionSets = globalQuestionSets;
  

@override@JsonKey() final  AllJournalEntriesBlocStatus blocStatus;
// raw stream output before filtering
 final  List<JournalEntry> _allEntries;
// raw stream output before filtering
@override@JsonKey() List<JournalEntry> get allEntries {
  if (_allEntries is EqualUnmodifiableListView) return _allEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allEntries);
}

// after filters and sort
 final  List<JournalEntry> _entries;
// after filters and sort
@override@JsonKey() List<JournalEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

 final  List<String> _analyzingEntryIds;
@override@JsonKey() List<String> get analyzingEntryIds {
  if (_analyzingEntryIds is EqualUnmodifiableListView) return _analyzingEntryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_analyzingEntryIds);
}

@override@JsonKey() final  String searchQuery;
// null means all period types
@override final  TimePeriodType? selectedPeriodType;
@override@JsonKey() final  JournalEntryTypeFilter entryTypeFilter;
@override@JsonKey() final  JournalGoalFilter goalFilter;
@override@JsonKey() final  JournalSortField sortField;
// question sets not tied to any premade goal
 final  List<GuidedJournalQuestionSet> _globalQuestionSets;
// question sets not tied to any premade goal
@override@JsonKey() List<GuidedJournalQuestionSet> get globalQuestionSets {
  if (_globalQuestionSets is EqualUnmodifiableListView) return _globalQuestionSets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_globalQuestionSets);
}


/// Create a copy of AllJournalEntriesBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllJournalEntriesBlocStateCopyWith<_AllJournalEntriesBlocState> get copyWith => __$AllJournalEntriesBlocStateCopyWithImpl<_AllJournalEntriesBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllJournalEntriesBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._allEntries, _allEntries)&&const DeepCollectionEquality().equals(other._entries, _entries)&&const DeepCollectionEquality().equals(other._analyzingEntryIds, _analyzingEntryIds)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.selectedPeriodType, selectedPeriodType) || other.selectedPeriodType == selectedPeriodType)&&(identical(other.entryTypeFilter, entryTypeFilter) || other.entryTypeFilter == entryTypeFilter)&&(identical(other.goalFilter, goalFilter) || other.goalFilter == goalFilter)&&(identical(other.sortField, sortField) || other.sortField == sortField)&&const DeepCollectionEquality().equals(other._globalQuestionSets, _globalQuestionSets));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_allEntries),const DeepCollectionEquality().hash(_entries),const DeepCollectionEquality().hash(_analyzingEntryIds),searchQuery,selectedPeriodType,entryTypeFilter,goalFilter,sortField,const DeepCollectionEquality().hash(_globalQuestionSets));

@override
String toString() {
  return 'AllJournalEntriesBlocState(blocStatus: $blocStatus, allEntries: $allEntries, entries: $entries, analyzingEntryIds: $analyzingEntryIds, searchQuery: $searchQuery, selectedPeriodType: $selectedPeriodType, entryTypeFilter: $entryTypeFilter, goalFilter: $goalFilter, sortField: $sortField, globalQuestionSets: $globalQuestionSets)';
}


}

/// @nodoc
abstract mixin class _$AllJournalEntriesBlocStateCopyWith<$Res> implements $AllJournalEntriesBlocStateCopyWith<$Res> {
  factory _$AllJournalEntriesBlocStateCopyWith(_AllJournalEntriesBlocState value, $Res Function(_AllJournalEntriesBlocState) _then) = __$AllJournalEntriesBlocStateCopyWithImpl;
@override @useResult
$Res call({
 AllJournalEntriesBlocStatus blocStatus, List<JournalEntry> allEntries, List<JournalEntry> entries, List<String> analyzingEntryIds, String searchQuery, TimePeriodType? selectedPeriodType, JournalEntryTypeFilter entryTypeFilter, JournalGoalFilter goalFilter, JournalSortField sortField, List<GuidedJournalQuestionSet> globalQuestionSets
});




}
/// @nodoc
class __$AllJournalEntriesBlocStateCopyWithImpl<$Res>
    implements _$AllJournalEntriesBlocStateCopyWith<$Res> {
  __$AllJournalEntriesBlocStateCopyWithImpl(this._self, this._then);

  final _AllJournalEntriesBlocState _self;
  final $Res Function(_AllJournalEntriesBlocState) _then;

/// Create a copy of AllJournalEntriesBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? allEntries = null,Object? entries = null,Object? analyzingEntryIds = null,Object? searchQuery = null,Object? selectedPeriodType = freezed,Object? entryTypeFilter = null,Object? goalFilter = null,Object? sortField = null,Object? globalQuestionSets = null,}) {
  return _then(_AllJournalEntriesBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as AllJournalEntriesBlocStatus,allEntries: null == allEntries ? _self._allEntries : allEntries // ignore: cast_nullable_to_non_nullable
as List<JournalEntry>,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<JournalEntry>,analyzingEntryIds: null == analyzingEntryIds ? _self._analyzingEntryIds : analyzingEntryIds // ignore: cast_nullable_to_non_nullable
as List<String>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,selectedPeriodType: freezed == selectedPeriodType ? _self.selectedPeriodType : selectedPeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType?,entryTypeFilter: null == entryTypeFilter ? _self.entryTypeFilter : entryTypeFilter // ignore: cast_nullable_to_non_nullable
as JournalEntryTypeFilter,goalFilter: null == goalFilter ? _self.goalFilter : goalFilter // ignore: cast_nullable_to_non_nullable
as JournalGoalFilter,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as JournalSortField,globalQuestionSets: null == globalQuestionSets ? _self._globalQuestionSets : globalQuestionSets // ignore: cast_nullable_to_non_nullable
as List<GuidedJournalQuestionSet>,
  ));
}


}

// dart format on
