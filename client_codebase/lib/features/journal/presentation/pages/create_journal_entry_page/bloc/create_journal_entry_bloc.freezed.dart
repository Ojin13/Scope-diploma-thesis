// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_journal_entry_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateJournalEntryBlocEvent {

 TimePeriod get timePeriod;
/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateJournalEntryBlocEventCopyWith<CreateJournalEntryBlocEvent> get copyWith => _$CreateJournalEntryBlocEventCopyWithImpl<CreateJournalEntryBlocEvent>(this as CreateJournalEntryBlocEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateJournalEntryBlocEvent&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod));
}


@override
int get hashCode => Object.hash(runtimeType,timePeriod);

@override
String toString() {
  return 'CreateJournalEntryBlocEvent(timePeriod: $timePeriod)';
}


}

/// @nodoc
abstract mixin class $CreateJournalEntryBlocEventCopyWith<$Res>  {
  factory $CreateJournalEntryBlocEventCopyWith(CreateJournalEntryBlocEvent value, $Res Function(CreateJournalEntryBlocEvent) _then) = _$CreateJournalEntryBlocEventCopyWithImpl;
@useResult
$Res call({
 TimePeriod timePeriod
});


$TimePeriodCopyWith<$Res> get timePeriod;

}
/// @nodoc
class _$CreateJournalEntryBlocEventCopyWithImpl<$Res>
    implements $CreateJournalEntryBlocEventCopyWith<$Res> {
  _$CreateJournalEntryBlocEventCopyWithImpl(this._self, this._then);

  final CreateJournalEntryBlocEvent _self;
  final $Res Function(CreateJournalEntryBlocEvent) _then;

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timePeriod = null,}) {
  return _then(_self.copyWith(
timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,
  ));
}
/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateJournalEntryBlocEvent].
extension CreateJournalEntryBlocEventPatterns on CreateJournalEntryBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreateEntryEvent value)?  createEntry,TResult Function( _WatchTaskSuggestionsEvent value)?  watchTaskSuggestions,TResult Function( _WatchHabitStatisticsEvent value)?  watchHabitStatistics,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateEntryEvent() when createEntry != null:
return createEntry(_that);case _WatchTaskSuggestionsEvent() when watchTaskSuggestions != null:
return watchTaskSuggestions(_that);case _WatchHabitStatisticsEvent() when watchHabitStatistics != null:
return watchHabitStatistics(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreateEntryEvent value)  createEntry,required TResult Function( _WatchTaskSuggestionsEvent value)  watchTaskSuggestions,required TResult Function( _WatchHabitStatisticsEvent value)  watchHabitStatistics,}){
final _that = this;
switch (_that) {
case _CreateEntryEvent():
return createEntry(_that);case _WatchTaskSuggestionsEvent():
return watchTaskSuggestions(_that);case _WatchHabitStatisticsEvent():
return watchHabitStatistics(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreateEntryEvent value)?  createEntry,TResult? Function( _WatchTaskSuggestionsEvent value)?  watchTaskSuggestions,TResult? Function( _WatchHabitStatisticsEvent value)?  watchHabitStatistics,}){
final _that = this;
switch (_that) {
case _CreateEntryEvent() when createEntry != null:
return createEntry(_that);case _WatchTaskSuggestionsEvent() when watchTaskSuggestions != null:
return watchTaskSuggestions(_that);case _WatchHabitStatisticsEvent() when watchHabitStatistics != null:
return watchHabitStatistics(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String headline,  String content,  TimePeriod timePeriod,  JournalEntryPurpose purpose,  String? goalId)?  createEntry,TResult Function( TimePeriod timePeriod)?  watchTaskSuggestions,TResult Function( TimePeriod timePeriod)?  watchHabitStatistics,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateEntryEvent() when createEntry != null:
return createEntry(_that.headline,_that.content,_that.timePeriod,_that.purpose,_that.goalId);case _WatchTaskSuggestionsEvent() when watchTaskSuggestions != null:
return watchTaskSuggestions(_that.timePeriod);case _WatchHabitStatisticsEvent() when watchHabitStatistics != null:
return watchHabitStatistics(_that.timePeriod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String headline,  String content,  TimePeriod timePeriod,  JournalEntryPurpose purpose,  String? goalId)  createEntry,required TResult Function( TimePeriod timePeriod)  watchTaskSuggestions,required TResult Function( TimePeriod timePeriod)  watchHabitStatistics,}) {final _that = this;
switch (_that) {
case _CreateEntryEvent():
return createEntry(_that.headline,_that.content,_that.timePeriod,_that.purpose,_that.goalId);case _WatchTaskSuggestionsEvent():
return watchTaskSuggestions(_that.timePeriod);case _WatchHabitStatisticsEvent():
return watchHabitStatistics(_that.timePeriod);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String headline,  String content,  TimePeriod timePeriod,  JournalEntryPurpose purpose,  String? goalId)?  createEntry,TResult? Function( TimePeriod timePeriod)?  watchTaskSuggestions,TResult? Function( TimePeriod timePeriod)?  watchHabitStatistics,}) {final _that = this;
switch (_that) {
case _CreateEntryEvent() when createEntry != null:
return createEntry(_that.headline,_that.content,_that.timePeriod,_that.purpose,_that.goalId);case _WatchTaskSuggestionsEvent() when watchTaskSuggestions != null:
return watchTaskSuggestions(_that.timePeriod);case _WatchHabitStatisticsEvent() when watchHabitStatistics != null:
return watchHabitStatistics(_that.timePeriod);case _:
  return null;

}
}

}

/// @nodoc


class _CreateEntryEvent implements CreateJournalEntryBlocEvent {
  const _CreateEntryEvent({required this.headline, required this.content, required this.timePeriod, this.purpose = JournalEntryPurpose.normalWrite, this.goalId});
  

 final  String headline;
 final  String content;
@override final  TimePeriod timePeriod;
@JsonKey() final  JournalEntryPurpose purpose;
 final  String? goalId;

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateEntryEventCopyWith<_CreateEntryEvent> get copyWith => __$CreateEntryEventCopyWithImpl<_CreateEntryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateEntryEvent&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.content, content) || other.content == content)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.goalId, goalId) || other.goalId == goalId));
}


@override
int get hashCode => Object.hash(runtimeType,headline,content,timePeriod,purpose,goalId);

@override
String toString() {
  return 'CreateJournalEntryBlocEvent.createEntry(headline: $headline, content: $content, timePeriod: $timePeriod, purpose: $purpose, goalId: $goalId)';
}


}

/// @nodoc
abstract mixin class _$CreateEntryEventCopyWith<$Res> implements $CreateJournalEntryBlocEventCopyWith<$Res> {
  factory _$CreateEntryEventCopyWith(_CreateEntryEvent value, $Res Function(_CreateEntryEvent) _then) = __$CreateEntryEventCopyWithImpl;
@override @useResult
$Res call({
 String headline, String content, TimePeriod timePeriod, JournalEntryPurpose purpose, String? goalId
});


@override $TimePeriodCopyWith<$Res> get timePeriod;

}
/// @nodoc
class __$CreateEntryEventCopyWithImpl<$Res>
    implements _$CreateEntryEventCopyWith<$Res> {
  __$CreateEntryEventCopyWithImpl(this._self, this._then);

  final _CreateEntryEvent _self;
  final $Res Function(_CreateEntryEvent) _then;

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? headline = null,Object? content = null,Object? timePeriod = null,Object? purpose = null,Object? goalId = freezed,}) {
  return _then(_CreateEntryEvent(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as JournalEntryPurpose,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}
}

/// @nodoc


class _WatchTaskSuggestionsEvent implements CreateJournalEntryBlocEvent {
  const _WatchTaskSuggestionsEvent({required this.timePeriod});
  

@override final  TimePeriod timePeriod;

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchTaskSuggestionsEventCopyWith<_WatchTaskSuggestionsEvent> get copyWith => __$WatchTaskSuggestionsEventCopyWithImpl<_WatchTaskSuggestionsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchTaskSuggestionsEvent&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod));
}


@override
int get hashCode => Object.hash(runtimeType,timePeriod);

@override
String toString() {
  return 'CreateJournalEntryBlocEvent.watchTaskSuggestions(timePeriod: $timePeriod)';
}


}

/// @nodoc
abstract mixin class _$WatchTaskSuggestionsEventCopyWith<$Res> implements $CreateJournalEntryBlocEventCopyWith<$Res> {
  factory _$WatchTaskSuggestionsEventCopyWith(_WatchTaskSuggestionsEvent value, $Res Function(_WatchTaskSuggestionsEvent) _then) = __$WatchTaskSuggestionsEventCopyWithImpl;
@override @useResult
$Res call({
 TimePeriod timePeriod
});


@override $TimePeriodCopyWith<$Res> get timePeriod;

}
/// @nodoc
class __$WatchTaskSuggestionsEventCopyWithImpl<$Res>
    implements _$WatchTaskSuggestionsEventCopyWith<$Res> {
  __$WatchTaskSuggestionsEventCopyWithImpl(this._self, this._then);

  final _WatchTaskSuggestionsEvent _self;
  final $Res Function(_WatchTaskSuggestionsEvent) _then;

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timePeriod = null,}) {
  return _then(_WatchTaskSuggestionsEvent(
timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,
  ));
}

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}
}

/// @nodoc


class _WatchHabitStatisticsEvent implements CreateJournalEntryBlocEvent {
  const _WatchHabitStatisticsEvent({required this.timePeriod});
  

@override final  TimePeriod timePeriod;

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchHabitStatisticsEventCopyWith<_WatchHabitStatisticsEvent> get copyWith => __$WatchHabitStatisticsEventCopyWithImpl<_WatchHabitStatisticsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchHabitStatisticsEvent&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod));
}


@override
int get hashCode => Object.hash(runtimeType,timePeriod);

@override
String toString() {
  return 'CreateJournalEntryBlocEvent.watchHabitStatistics(timePeriod: $timePeriod)';
}


}

/// @nodoc
abstract mixin class _$WatchHabitStatisticsEventCopyWith<$Res> implements $CreateJournalEntryBlocEventCopyWith<$Res> {
  factory _$WatchHabitStatisticsEventCopyWith(_WatchHabitStatisticsEvent value, $Res Function(_WatchHabitStatisticsEvent) _then) = __$WatchHabitStatisticsEventCopyWithImpl;
@override @useResult
$Res call({
 TimePeriod timePeriod
});


@override $TimePeriodCopyWith<$Res> get timePeriod;

}
/// @nodoc
class __$WatchHabitStatisticsEventCopyWithImpl<$Res>
    implements _$WatchHabitStatisticsEventCopyWith<$Res> {
  __$WatchHabitStatisticsEventCopyWithImpl(this._self, this._then);

  final _WatchHabitStatisticsEvent _self;
  final $Res Function(_WatchHabitStatisticsEvent) _then;

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timePeriod = null,}) {
  return _then(_WatchHabitStatisticsEvent(
timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,
  ));
}

/// Create a copy of CreateJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}
}

/// @nodoc
mixin _$CreateJournalEntryBlocState {

 CreateJournalEntryStatus get status; List<Task> get suggestedTasks; List<HabitCompletionStatistics> get habitStatistics; String? get createdEntryId;
/// Create a copy of CreateJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateJournalEntryBlocStateCopyWith<CreateJournalEntryBlocState> get copyWith => _$CreateJournalEntryBlocStateCopyWithImpl<CreateJournalEntryBlocState>(this as CreateJournalEntryBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateJournalEntryBlocState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.suggestedTasks, suggestedTasks)&&const DeepCollectionEquality().equals(other.habitStatistics, habitStatistics)&&(identical(other.createdEntryId, createdEntryId) || other.createdEntryId == createdEntryId));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(suggestedTasks),const DeepCollectionEquality().hash(habitStatistics),createdEntryId);

@override
String toString() {
  return 'CreateJournalEntryBlocState(status: $status, suggestedTasks: $suggestedTasks, habitStatistics: $habitStatistics, createdEntryId: $createdEntryId)';
}


}

/// @nodoc
abstract mixin class $CreateJournalEntryBlocStateCopyWith<$Res>  {
  factory $CreateJournalEntryBlocStateCopyWith(CreateJournalEntryBlocState value, $Res Function(CreateJournalEntryBlocState) _then) = _$CreateJournalEntryBlocStateCopyWithImpl;
@useResult
$Res call({
 CreateJournalEntryStatus status, List<Task> suggestedTasks, List<HabitCompletionStatistics> habitStatistics, String? createdEntryId
});




}
/// @nodoc
class _$CreateJournalEntryBlocStateCopyWithImpl<$Res>
    implements $CreateJournalEntryBlocStateCopyWith<$Res> {
  _$CreateJournalEntryBlocStateCopyWithImpl(this._self, this._then);

  final CreateJournalEntryBlocState _self;
  final $Res Function(CreateJournalEntryBlocState) _then;

/// Create a copy of CreateJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? suggestedTasks = null,Object? habitStatistics = null,Object? createdEntryId = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CreateJournalEntryStatus,suggestedTasks: null == suggestedTasks ? _self.suggestedTasks : suggestedTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,habitStatistics: null == habitStatistics ? _self.habitStatistics : habitStatistics // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionStatistics>,createdEntryId: freezed == createdEntryId ? _self.createdEntryId : createdEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateJournalEntryBlocState].
extension CreateJournalEntryBlocStatePatterns on CreateJournalEntryBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateJournalEntryBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateJournalEntryBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateJournalEntryBlocState value)  $default,){
final _that = this;
switch (_that) {
case _CreateJournalEntryBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateJournalEntryBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _CreateJournalEntryBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CreateJournalEntryStatus status,  List<Task> suggestedTasks,  List<HabitCompletionStatistics> habitStatistics,  String? createdEntryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateJournalEntryBlocState() when $default != null:
return $default(_that.status,_that.suggestedTasks,_that.habitStatistics,_that.createdEntryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CreateJournalEntryStatus status,  List<Task> suggestedTasks,  List<HabitCompletionStatistics> habitStatistics,  String? createdEntryId)  $default,) {final _that = this;
switch (_that) {
case _CreateJournalEntryBlocState():
return $default(_that.status,_that.suggestedTasks,_that.habitStatistics,_that.createdEntryId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CreateJournalEntryStatus status,  List<Task> suggestedTasks,  List<HabitCompletionStatistics> habitStatistics,  String? createdEntryId)?  $default,) {final _that = this;
switch (_that) {
case _CreateJournalEntryBlocState() when $default != null:
return $default(_that.status,_that.suggestedTasks,_that.habitStatistics,_that.createdEntryId);case _:
  return null;

}
}

}

/// @nodoc


class _CreateJournalEntryBlocState implements CreateJournalEntryBlocState {
  const _CreateJournalEntryBlocState({this.status = CreateJournalEntryStatus.idle, final  List<Task> suggestedTasks = const [], final  List<HabitCompletionStatistics> habitStatistics = const [], this.createdEntryId}): _suggestedTasks = suggestedTasks,_habitStatistics = habitStatistics;
  

@override@JsonKey() final  CreateJournalEntryStatus status;
 final  List<Task> _suggestedTasks;
@override@JsonKey() List<Task> get suggestedTasks {
  if (_suggestedTasks is EqualUnmodifiableListView) return _suggestedTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestedTasks);
}

 final  List<HabitCompletionStatistics> _habitStatistics;
@override@JsonKey() List<HabitCompletionStatistics> get habitStatistics {
  if (_habitStatistics is EqualUnmodifiableListView) return _habitStatistics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitStatistics);
}

@override final  String? createdEntryId;

/// Create a copy of CreateJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateJournalEntryBlocStateCopyWith<_CreateJournalEntryBlocState> get copyWith => __$CreateJournalEntryBlocStateCopyWithImpl<_CreateJournalEntryBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateJournalEntryBlocState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._suggestedTasks, _suggestedTasks)&&const DeepCollectionEquality().equals(other._habitStatistics, _habitStatistics)&&(identical(other.createdEntryId, createdEntryId) || other.createdEntryId == createdEntryId));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_suggestedTasks),const DeepCollectionEquality().hash(_habitStatistics),createdEntryId);

@override
String toString() {
  return 'CreateJournalEntryBlocState(status: $status, suggestedTasks: $suggestedTasks, habitStatistics: $habitStatistics, createdEntryId: $createdEntryId)';
}


}

/// @nodoc
abstract mixin class _$CreateJournalEntryBlocStateCopyWith<$Res> implements $CreateJournalEntryBlocStateCopyWith<$Res> {
  factory _$CreateJournalEntryBlocStateCopyWith(_CreateJournalEntryBlocState value, $Res Function(_CreateJournalEntryBlocState) _then) = __$CreateJournalEntryBlocStateCopyWithImpl;
@override @useResult
$Res call({
 CreateJournalEntryStatus status, List<Task> suggestedTasks, List<HabitCompletionStatistics> habitStatistics, String? createdEntryId
});




}
/// @nodoc
class __$CreateJournalEntryBlocStateCopyWithImpl<$Res>
    implements _$CreateJournalEntryBlocStateCopyWith<$Res> {
  __$CreateJournalEntryBlocStateCopyWithImpl(this._self, this._then);

  final _CreateJournalEntryBlocState _self;
  final $Res Function(_CreateJournalEntryBlocState) _then;

/// Create a copy of CreateJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? suggestedTasks = null,Object? habitStatistics = null,Object? createdEntryId = freezed,}) {
  return _then(_CreateJournalEntryBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CreateJournalEntryStatus,suggestedTasks: null == suggestedTasks ? _self._suggestedTasks : suggestedTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,habitStatistics: null == habitStatistics ? _self._habitStatistics : habitStatistics // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionStatistics>,createdEntryId: freezed == createdEntryId ? _self.createdEntryId : createdEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
