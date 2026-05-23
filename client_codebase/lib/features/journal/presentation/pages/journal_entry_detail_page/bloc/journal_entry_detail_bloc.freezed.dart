// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JournalEntryDetailBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalEntryDetailBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JournalEntryDetailBlocEvent()';
}


}

/// @nodoc
class $JournalEntryDetailBlocEventCopyWith<$Res>  {
$JournalEntryDetailBlocEventCopyWith(JournalEntryDetailBlocEvent _, $Res Function(JournalEntryDetailBlocEvent) __);
}


/// Adds pattern-matching-related methods to [JournalEntryDetailBlocEvent].
extension JournalEntryDetailBlocEventPatterns on JournalEntryDetailBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadEntryEvent value)?  loadEntry,TResult Function( _WatchSiblingEntriesEvent value)?  watchSiblingEntries,TResult Function( _ToggleEditModeEvent value)?  toggleEditMode,TResult Function( _SaveEditEvent value)?  saveEdit,TResult Function( _AnalyzeWithAiEvent value)?  analyzeWithAi,TResult Function( _DeleteEntryEvent value)?  deleteEntry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadEntryEvent() when loadEntry != null:
return loadEntry(_that);case _WatchSiblingEntriesEvent() when watchSiblingEntries != null:
return watchSiblingEntries(_that);case _ToggleEditModeEvent() when toggleEditMode != null:
return toggleEditMode(_that);case _SaveEditEvent() when saveEdit != null:
return saveEdit(_that);case _AnalyzeWithAiEvent() when analyzeWithAi != null:
return analyzeWithAi(_that);case _DeleteEntryEvent() when deleteEntry != null:
return deleteEntry(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadEntryEvent value)  loadEntry,required TResult Function( _WatchSiblingEntriesEvent value)  watchSiblingEntries,required TResult Function( _ToggleEditModeEvent value)  toggleEditMode,required TResult Function( _SaveEditEvent value)  saveEdit,required TResult Function( _AnalyzeWithAiEvent value)  analyzeWithAi,required TResult Function( _DeleteEntryEvent value)  deleteEntry,}){
final _that = this;
switch (_that) {
case _LoadEntryEvent():
return loadEntry(_that);case _WatchSiblingEntriesEvent():
return watchSiblingEntries(_that);case _ToggleEditModeEvent():
return toggleEditMode(_that);case _SaveEditEvent():
return saveEdit(_that);case _AnalyzeWithAiEvent():
return analyzeWithAi(_that);case _DeleteEntryEvent():
return deleteEntry(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadEntryEvent value)?  loadEntry,TResult? Function( _WatchSiblingEntriesEvent value)?  watchSiblingEntries,TResult? Function( _ToggleEditModeEvent value)?  toggleEditMode,TResult? Function( _SaveEditEvent value)?  saveEdit,TResult? Function( _AnalyzeWithAiEvent value)?  analyzeWithAi,TResult? Function( _DeleteEntryEvent value)?  deleteEntry,}){
final _that = this;
switch (_that) {
case _LoadEntryEvent() when loadEntry != null:
return loadEntry(_that);case _WatchSiblingEntriesEvent() when watchSiblingEntries != null:
return watchSiblingEntries(_that);case _ToggleEditModeEvent() when toggleEditMode != null:
return toggleEditMode(_that);case _SaveEditEvent() when saveEdit != null:
return saveEdit(_that);case _AnalyzeWithAiEvent() when analyzeWithAi != null:
return analyzeWithAi(_that);case _DeleteEntryEvent() when deleteEntry != null:
return deleteEntry(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String entryId)?  loadEntry,TResult Function()?  watchSiblingEntries,TResult Function()?  toggleEditMode,TResult Function( String headline,  String content)?  saveEdit,TResult Function()?  analyzeWithAi,TResult Function()?  deleteEntry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadEntryEvent() when loadEntry != null:
return loadEntry(_that.entryId);case _WatchSiblingEntriesEvent() when watchSiblingEntries != null:
return watchSiblingEntries();case _ToggleEditModeEvent() when toggleEditMode != null:
return toggleEditMode();case _SaveEditEvent() when saveEdit != null:
return saveEdit(_that.headline,_that.content);case _AnalyzeWithAiEvent() when analyzeWithAi != null:
return analyzeWithAi();case _DeleteEntryEvent() when deleteEntry != null:
return deleteEntry();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String entryId)  loadEntry,required TResult Function()  watchSiblingEntries,required TResult Function()  toggleEditMode,required TResult Function( String headline,  String content)  saveEdit,required TResult Function()  analyzeWithAi,required TResult Function()  deleteEntry,}) {final _that = this;
switch (_that) {
case _LoadEntryEvent():
return loadEntry(_that.entryId);case _WatchSiblingEntriesEvent():
return watchSiblingEntries();case _ToggleEditModeEvent():
return toggleEditMode();case _SaveEditEvent():
return saveEdit(_that.headline,_that.content);case _AnalyzeWithAiEvent():
return analyzeWithAi();case _DeleteEntryEvent():
return deleteEntry();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String entryId)?  loadEntry,TResult? Function()?  watchSiblingEntries,TResult? Function()?  toggleEditMode,TResult? Function( String headline,  String content)?  saveEdit,TResult? Function()?  analyzeWithAi,TResult? Function()?  deleteEntry,}) {final _that = this;
switch (_that) {
case _LoadEntryEvent() when loadEntry != null:
return loadEntry(_that.entryId);case _WatchSiblingEntriesEvent() when watchSiblingEntries != null:
return watchSiblingEntries();case _ToggleEditModeEvent() when toggleEditMode != null:
return toggleEditMode();case _SaveEditEvent() when saveEdit != null:
return saveEdit(_that.headline,_that.content);case _AnalyzeWithAiEvent() when analyzeWithAi != null:
return analyzeWithAi();case _DeleteEntryEvent() when deleteEntry != null:
return deleteEntry();case _:
  return null;

}
}

}

/// @nodoc


class _LoadEntryEvent implements JournalEntryDetailBlocEvent {
  const _LoadEntryEvent(this.entryId);
  

 final  String entryId;

/// Create a copy of JournalEntryDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadEntryEventCopyWith<_LoadEntryEvent> get copyWith => __$LoadEntryEventCopyWithImpl<_LoadEntryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadEntryEvent&&(identical(other.entryId, entryId) || other.entryId == entryId));
}


@override
int get hashCode => Object.hash(runtimeType,entryId);

@override
String toString() {
  return 'JournalEntryDetailBlocEvent.loadEntry(entryId: $entryId)';
}


}

/// @nodoc
abstract mixin class _$LoadEntryEventCopyWith<$Res> implements $JournalEntryDetailBlocEventCopyWith<$Res> {
  factory _$LoadEntryEventCopyWith(_LoadEntryEvent value, $Res Function(_LoadEntryEvent) _then) = __$LoadEntryEventCopyWithImpl;
@useResult
$Res call({
 String entryId
});




}
/// @nodoc
class __$LoadEntryEventCopyWithImpl<$Res>
    implements _$LoadEntryEventCopyWith<$Res> {
  __$LoadEntryEventCopyWithImpl(this._self, this._then);

  final _LoadEntryEvent _self;
  final $Res Function(_LoadEntryEvent) _then;

/// Create a copy of JournalEntryDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entryId = null,}) {
  return _then(_LoadEntryEvent(
null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _WatchSiblingEntriesEvent implements JournalEntryDetailBlocEvent {
  const _WatchSiblingEntriesEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchSiblingEntriesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JournalEntryDetailBlocEvent.watchSiblingEntries()';
}


}




/// @nodoc


class _ToggleEditModeEvent implements JournalEntryDetailBlocEvent {
  const _ToggleEditModeEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleEditModeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JournalEntryDetailBlocEvent.toggleEditMode()';
}


}




/// @nodoc


class _SaveEditEvent implements JournalEntryDetailBlocEvent {
  const _SaveEditEvent({required this.headline, required this.content});
  

 final  String headline;
 final  String content;

/// Create a copy of JournalEntryDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveEditEventCopyWith<_SaveEditEvent> get copyWith => __$SaveEditEventCopyWithImpl<_SaveEditEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveEditEvent&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,headline,content);

@override
String toString() {
  return 'JournalEntryDetailBlocEvent.saveEdit(headline: $headline, content: $content)';
}


}

/// @nodoc
abstract mixin class _$SaveEditEventCopyWith<$Res> implements $JournalEntryDetailBlocEventCopyWith<$Res> {
  factory _$SaveEditEventCopyWith(_SaveEditEvent value, $Res Function(_SaveEditEvent) _then) = __$SaveEditEventCopyWithImpl;
@useResult
$Res call({
 String headline, String content
});




}
/// @nodoc
class __$SaveEditEventCopyWithImpl<$Res>
    implements _$SaveEditEventCopyWith<$Res> {
  __$SaveEditEventCopyWithImpl(this._self, this._then);

  final _SaveEditEvent _self;
  final $Res Function(_SaveEditEvent) _then;

/// Create a copy of JournalEntryDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? headline = null,Object? content = null,}) {
  return _then(_SaveEditEvent(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AnalyzeWithAiEvent implements JournalEntryDetailBlocEvent {
  const _AnalyzeWithAiEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyzeWithAiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JournalEntryDetailBlocEvent.analyzeWithAi()';
}


}




/// @nodoc


class _DeleteEntryEvent implements JournalEntryDetailBlocEvent {
  const _DeleteEntryEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteEntryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JournalEntryDetailBlocEvent.deleteEntry()';
}


}




/// @nodoc
mixin _$JournalEntryDetailBlocState {

 JournalEntryDetailStatus get status; JournalEntry? get entry; Goal? get linkedGoal; bool get isEditing; bool get isAnalyzing; List<JournalEntry> get siblingEntries;
/// Create a copy of JournalEntryDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalEntryDetailBlocStateCopyWith<JournalEntryDetailBlocState> get copyWith => _$JournalEntryDetailBlocStateCopyWithImpl<JournalEntryDetailBlocState>(this as JournalEntryDetailBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalEntryDetailBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.linkedGoal, linkedGoal) || other.linkedGoal == linkedGoal)&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing)&&(identical(other.isAnalyzing, isAnalyzing) || other.isAnalyzing == isAnalyzing)&&const DeepCollectionEquality().equals(other.siblingEntries, siblingEntries));
}


@override
int get hashCode => Object.hash(runtimeType,status,entry,linkedGoal,isEditing,isAnalyzing,const DeepCollectionEquality().hash(siblingEntries));

@override
String toString() {
  return 'JournalEntryDetailBlocState(status: $status, entry: $entry, linkedGoal: $linkedGoal, isEditing: $isEditing, isAnalyzing: $isAnalyzing, siblingEntries: $siblingEntries)';
}


}

/// @nodoc
abstract mixin class $JournalEntryDetailBlocStateCopyWith<$Res>  {
  factory $JournalEntryDetailBlocStateCopyWith(JournalEntryDetailBlocState value, $Res Function(JournalEntryDetailBlocState) _then) = _$JournalEntryDetailBlocStateCopyWithImpl;
@useResult
$Res call({
 JournalEntryDetailStatus status, JournalEntry? entry, Goal? linkedGoal, bool isEditing, bool isAnalyzing, List<JournalEntry> siblingEntries
});


$JournalEntryCopyWith<$Res>? get entry;$GoalCopyWith<$Res>? get linkedGoal;

}
/// @nodoc
class _$JournalEntryDetailBlocStateCopyWithImpl<$Res>
    implements $JournalEntryDetailBlocStateCopyWith<$Res> {
  _$JournalEntryDetailBlocStateCopyWithImpl(this._self, this._then);

  final JournalEntryDetailBlocState _self;
  final $Res Function(JournalEntryDetailBlocState) _then;

/// Create a copy of JournalEntryDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? entry = freezed,Object? linkedGoal = freezed,Object? isEditing = null,Object? isAnalyzing = null,Object? siblingEntries = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JournalEntryDetailStatus,entry: freezed == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as JournalEntry?,linkedGoal: freezed == linkedGoal ? _self.linkedGoal : linkedGoal // ignore: cast_nullable_to_non_nullable
as Goal?,isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,isAnalyzing: null == isAnalyzing ? _self.isAnalyzing : isAnalyzing // ignore: cast_nullable_to_non_nullable
as bool,siblingEntries: null == siblingEntries ? _self.siblingEntries : siblingEntries // ignore: cast_nullable_to_non_nullable
as List<JournalEntry>,
  ));
}
/// Create a copy of JournalEntryDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<$Res>? get entry {
    if (_self.entry == null) {
    return null;
  }

  return $JournalEntryCopyWith<$Res>(_self.entry!, (value) {
    return _then(_self.copyWith(entry: value));
  });
}/// Create a copy of JournalEntryDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res>? get linkedGoal {
    if (_self.linkedGoal == null) {
    return null;
  }

  return $GoalCopyWith<$Res>(_self.linkedGoal!, (value) {
    return _then(_self.copyWith(linkedGoal: value));
  });
}
}


/// Adds pattern-matching-related methods to [JournalEntryDetailBlocState].
extension JournalEntryDetailBlocStatePatterns on JournalEntryDetailBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalEntryDetailBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalEntryDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalEntryDetailBlocState value)  $default,){
final _that = this;
switch (_that) {
case _JournalEntryDetailBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalEntryDetailBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _JournalEntryDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( JournalEntryDetailStatus status,  JournalEntry? entry,  Goal? linkedGoal,  bool isEditing,  bool isAnalyzing,  List<JournalEntry> siblingEntries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalEntryDetailBlocState() when $default != null:
return $default(_that.status,_that.entry,_that.linkedGoal,_that.isEditing,_that.isAnalyzing,_that.siblingEntries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( JournalEntryDetailStatus status,  JournalEntry? entry,  Goal? linkedGoal,  bool isEditing,  bool isAnalyzing,  List<JournalEntry> siblingEntries)  $default,) {final _that = this;
switch (_that) {
case _JournalEntryDetailBlocState():
return $default(_that.status,_that.entry,_that.linkedGoal,_that.isEditing,_that.isAnalyzing,_that.siblingEntries);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( JournalEntryDetailStatus status,  JournalEntry? entry,  Goal? linkedGoal,  bool isEditing,  bool isAnalyzing,  List<JournalEntry> siblingEntries)?  $default,) {final _that = this;
switch (_that) {
case _JournalEntryDetailBlocState() when $default != null:
return $default(_that.status,_that.entry,_that.linkedGoal,_that.isEditing,_that.isAnalyzing,_that.siblingEntries);case _:
  return null;

}
}

}

/// @nodoc


class _JournalEntryDetailBlocState implements JournalEntryDetailBlocState {
  const _JournalEntryDetailBlocState({this.status = JournalEntryDetailStatus.loading, this.entry, this.linkedGoal, this.isEditing = false, this.isAnalyzing = false, final  List<JournalEntry> siblingEntries = const []}): _siblingEntries = siblingEntries;
  

@override@JsonKey() final  JournalEntryDetailStatus status;
@override final  JournalEntry? entry;
@override final  Goal? linkedGoal;
@override@JsonKey() final  bool isEditing;
@override@JsonKey() final  bool isAnalyzing;
 final  List<JournalEntry> _siblingEntries;
@override@JsonKey() List<JournalEntry> get siblingEntries {
  if (_siblingEntries is EqualUnmodifiableListView) return _siblingEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_siblingEntries);
}


/// Create a copy of JournalEntryDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalEntryDetailBlocStateCopyWith<_JournalEntryDetailBlocState> get copyWith => __$JournalEntryDetailBlocStateCopyWithImpl<_JournalEntryDetailBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalEntryDetailBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.linkedGoal, linkedGoal) || other.linkedGoal == linkedGoal)&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing)&&(identical(other.isAnalyzing, isAnalyzing) || other.isAnalyzing == isAnalyzing)&&const DeepCollectionEquality().equals(other._siblingEntries, _siblingEntries));
}


@override
int get hashCode => Object.hash(runtimeType,status,entry,linkedGoal,isEditing,isAnalyzing,const DeepCollectionEquality().hash(_siblingEntries));

@override
String toString() {
  return 'JournalEntryDetailBlocState(status: $status, entry: $entry, linkedGoal: $linkedGoal, isEditing: $isEditing, isAnalyzing: $isAnalyzing, siblingEntries: $siblingEntries)';
}


}

/// @nodoc
abstract mixin class _$JournalEntryDetailBlocStateCopyWith<$Res> implements $JournalEntryDetailBlocStateCopyWith<$Res> {
  factory _$JournalEntryDetailBlocStateCopyWith(_JournalEntryDetailBlocState value, $Res Function(_JournalEntryDetailBlocState) _then) = __$JournalEntryDetailBlocStateCopyWithImpl;
@override @useResult
$Res call({
 JournalEntryDetailStatus status, JournalEntry? entry, Goal? linkedGoal, bool isEditing, bool isAnalyzing, List<JournalEntry> siblingEntries
});


@override $JournalEntryCopyWith<$Res>? get entry;@override $GoalCopyWith<$Res>? get linkedGoal;

}
/// @nodoc
class __$JournalEntryDetailBlocStateCopyWithImpl<$Res>
    implements _$JournalEntryDetailBlocStateCopyWith<$Res> {
  __$JournalEntryDetailBlocStateCopyWithImpl(this._self, this._then);

  final _JournalEntryDetailBlocState _self;
  final $Res Function(_JournalEntryDetailBlocState) _then;

/// Create a copy of JournalEntryDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? entry = freezed,Object? linkedGoal = freezed,Object? isEditing = null,Object? isAnalyzing = null,Object? siblingEntries = null,}) {
  return _then(_JournalEntryDetailBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JournalEntryDetailStatus,entry: freezed == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as JournalEntry?,linkedGoal: freezed == linkedGoal ? _self.linkedGoal : linkedGoal // ignore: cast_nullable_to_non_nullable
as Goal?,isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,isAnalyzing: null == isAnalyzing ? _self.isAnalyzing : isAnalyzing // ignore: cast_nullable_to_non_nullable
as bool,siblingEntries: null == siblingEntries ? _self._siblingEntries : siblingEntries // ignore: cast_nullable_to_non_nullable
as List<JournalEntry>,
  ));
}

/// Create a copy of JournalEntryDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<$Res>? get entry {
    if (_self.entry == null) {
    return null;
  }

  return $JournalEntryCopyWith<$Res>(_self.entry!, (value) {
    return _then(_self.copyWith(entry: value));
  });
}/// Create a copy of JournalEntryDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res>? get linkedGoal {
    if (_self.linkedGoal == null) {
    return null;
  }

  return $GoalCopyWith<$Res>(_self.linkedGoal!, (value) {
    return _then(_self.copyWith(linkedGoal: value));
  });
}
}

// dart format on
