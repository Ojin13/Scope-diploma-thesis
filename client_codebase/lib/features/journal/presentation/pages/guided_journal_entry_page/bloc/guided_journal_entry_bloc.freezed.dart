// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guided_journal_entry_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GuidedJournalEntryBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedJournalEntryBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GuidedJournalEntryBlocEvent()';
}


}

/// @nodoc
class $GuidedJournalEntryBlocEventCopyWith<$Res>  {
$GuidedJournalEntryBlocEventCopyWith(GuidedJournalEntryBlocEvent _, $Res Function(GuidedJournalEntryBlocEvent) __);
}


/// Adds pattern-matching-related methods to [GuidedJournalEntryBlocEvent].
extension GuidedJournalEntryBlocEventPatterns on GuidedJournalEntryBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UpdateAnswerEvent value)?  updateAnswer,TResult Function( _NextQuestionEvent value)?  nextQuestion,TResult Function( _PreviousQuestionEvent value)?  previousQuestion,TResult Function( _SaveEntryEvent value)?  saveEntry,TResult Function( _LoadExistingEntryEvent value)?  loadExistingEntry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateAnswerEvent() when updateAnswer != null:
return updateAnswer(_that);case _NextQuestionEvent() when nextQuestion != null:
return nextQuestion(_that);case _PreviousQuestionEvent() when previousQuestion != null:
return previousQuestion(_that);case _SaveEntryEvent() when saveEntry != null:
return saveEntry(_that);case _LoadExistingEntryEvent() when loadExistingEntry != null:
return loadExistingEntry(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UpdateAnswerEvent value)  updateAnswer,required TResult Function( _NextQuestionEvent value)  nextQuestion,required TResult Function( _PreviousQuestionEvent value)  previousQuestion,required TResult Function( _SaveEntryEvent value)  saveEntry,required TResult Function( _LoadExistingEntryEvent value)  loadExistingEntry,}){
final _that = this;
switch (_that) {
case _UpdateAnswerEvent():
return updateAnswer(_that);case _NextQuestionEvent():
return nextQuestion(_that);case _PreviousQuestionEvent():
return previousQuestion(_that);case _SaveEntryEvent():
return saveEntry(_that);case _LoadExistingEntryEvent():
return loadExistingEntry(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UpdateAnswerEvent value)?  updateAnswer,TResult? Function( _NextQuestionEvent value)?  nextQuestion,TResult? Function( _PreviousQuestionEvent value)?  previousQuestion,TResult? Function( _SaveEntryEvent value)?  saveEntry,TResult? Function( _LoadExistingEntryEvent value)?  loadExistingEntry,}){
final _that = this;
switch (_that) {
case _UpdateAnswerEvent() when updateAnswer != null:
return updateAnswer(_that);case _NextQuestionEvent() when nextQuestion != null:
return nextQuestion(_that);case _PreviousQuestionEvent() when previousQuestion != null:
return previousQuestion(_that);case _SaveEntryEvent() when saveEntry != null:
return saveEntry(_that);case _LoadExistingEntryEvent() when loadExistingEntry != null:
return loadExistingEntry(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String answer,  int questionIndex)?  updateAnswer,TResult Function()?  nextQuestion,TResult Function()?  previousQuestion,TResult Function()?  saveEntry,TResult Function( String entryId)?  loadExistingEntry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateAnswerEvent() when updateAnswer != null:
return updateAnswer(_that.answer,_that.questionIndex);case _NextQuestionEvent() when nextQuestion != null:
return nextQuestion();case _PreviousQuestionEvent() when previousQuestion != null:
return previousQuestion();case _SaveEntryEvent() when saveEntry != null:
return saveEntry();case _LoadExistingEntryEvent() when loadExistingEntry != null:
return loadExistingEntry(_that.entryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String answer,  int questionIndex)  updateAnswer,required TResult Function()  nextQuestion,required TResult Function()  previousQuestion,required TResult Function()  saveEntry,required TResult Function( String entryId)  loadExistingEntry,}) {final _that = this;
switch (_that) {
case _UpdateAnswerEvent():
return updateAnswer(_that.answer,_that.questionIndex);case _NextQuestionEvent():
return nextQuestion();case _PreviousQuestionEvent():
return previousQuestion();case _SaveEntryEvent():
return saveEntry();case _LoadExistingEntryEvent():
return loadExistingEntry(_that.entryId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String answer,  int questionIndex)?  updateAnswer,TResult? Function()?  nextQuestion,TResult? Function()?  previousQuestion,TResult? Function()?  saveEntry,TResult? Function( String entryId)?  loadExistingEntry,}) {final _that = this;
switch (_that) {
case _UpdateAnswerEvent() when updateAnswer != null:
return updateAnswer(_that.answer,_that.questionIndex);case _NextQuestionEvent() when nextQuestion != null:
return nextQuestion();case _PreviousQuestionEvent() when previousQuestion != null:
return previousQuestion();case _SaveEntryEvent() when saveEntry != null:
return saveEntry();case _LoadExistingEntryEvent() when loadExistingEntry != null:
return loadExistingEntry(_that.entryId);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateAnswerEvent implements GuidedJournalEntryBlocEvent {
  const _UpdateAnswerEvent(this.answer, this.questionIndex);
  

 final  String answer;
 final  int questionIndex;

/// Create a copy of GuidedJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateAnswerEventCopyWith<_UpdateAnswerEvent> get copyWith => __$UpdateAnswerEventCopyWithImpl<_UpdateAnswerEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateAnswerEvent&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.questionIndex, questionIndex) || other.questionIndex == questionIndex));
}


@override
int get hashCode => Object.hash(runtimeType,answer,questionIndex);

@override
String toString() {
  return 'GuidedJournalEntryBlocEvent.updateAnswer(answer: $answer, questionIndex: $questionIndex)';
}


}

/// @nodoc
abstract mixin class _$UpdateAnswerEventCopyWith<$Res> implements $GuidedJournalEntryBlocEventCopyWith<$Res> {
  factory _$UpdateAnswerEventCopyWith(_UpdateAnswerEvent value, $Res Function(_UpdateAnswerEvent) _then) = __$UpdateAnswerEventCopyWithImpl;
@useResult
$Res call({
 String answer, int questionIndex
});




}
/// @nodoc
class __$UpdateAnswerEventCopyWithImpl<$Res>
    implements _$UpdateAnswerEventCopyWith<$Res> {
  __$UpdateAnswerEventCopyWithImpl(this._self, this._then);

  final _UpdateAnswerEvent _self;
  final $Res Function(_UpdateAnswerEvent) _then;

/// Create a copy of GuidedJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? answer = null,Object? questionIndex = null,}) {
  return _then(_UpdateAnswerEvent(
null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,null == questionIndex ? _self.questionIndex : questionIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _NextQuestionEvent implements GuidedJournalEntryBlocEvent {
  const _NextQuestionEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextQuestionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GuidedJournalEntryBlocEvent.nextQuestion()';
}


}




/// @nodoc


class _PreviousQuestionEvent implements GuidedJournalEntryBlocEvent {
  const _PreviousQuestionEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviousQuestionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GuidedJournalEntryBlocEvent.previousQuestion()';
}


}




/// @nodoc


class _SaveEntryEvent implements GuidedJournalEntryBlocEvent {
  const _SaveEntryEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveEntryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GuidedJournalEntryBlocEvent.saveEntry()';
}


}




/// @nodoc


class _LoadExistingEntryEvent implements GuidedJournalEntryBlocEvent {
  const _LoadExistingEntryEvent(this.entryId);
  

 final  String entryId;

/// Create a copy of GuidedJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadExistingEntryEventCopyWith<_LoadExistingEntryEvent> get copyWith => __$LoadExistingEntryEventCopyWithImpl<_LoadExistingEntryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadExistingEntryEvent&&(identical(other.entryId, entryId) || other.entryId == entryId));
}


@override
int get hashCode => Object.hash(runtimeType,entryId);

@override
String toString() {
  return 'GuidedJournalEntryBlocEvent.loadExistingEntry(entryId: $entryId)';
}


}

/// @nodoc
abstract mixin class _$LoadExistingEntryEventCopyWith<$Res> implements $GuidedJournalEntryBlocEventCopyWith<$Res> {
  factory _$LoadExistingEntryEventCopyWith(_LoadExistingEntryEvent value, $Res Function(_LoadExistingEntryEvent) _then) = __$LoadExistingEntryEventCopyWithImpl;
@useResult
$Res call({
 String entryId
});




}
/// @nodoc
class __$LoadExistingEntryEventCopyWithImpl<$Res>
    implements _$LoadExistingEntryEventCopyWith<$Res> {
  __$LoadExistingEntryEventCopyWithImpl(this._self, this._then);

  final _LoadExistingEntryEvent _self;
  final $Res Function(_LoadExistingEntryEvent) _then;

/// Create a copy of GuidedJournalEntryBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entryId = null,}) {
  return _then(_LoadExistingEntryEvent(
null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$GuidedJournalEntryBlocState {

 GuidedJournalQuestionSet get questionSet; TimePeriod get timePeriod; int get currentQuestionIndex; List<String> get answers; GuidedJournalEntryStatus get status; bool get isEditMode; JournalEntry? get existingEntry;// snapshot of answers from the loaded entry, used to detect edits
 List<String> get originalAnswers; String? get createdEntryId;
/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedJournalEntryBlocStateCopyWith<GuidedJournalEntryBlocState> get copyWith => _$GuidedJournalEntryBlocStateCopyWithImpl<GuidedJournalEntryBlocState>(this as GuidedJournalEntryBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedJournalEntryBlocState&&(identical(other.questionSet, questionSet) || other.questionSet == questionSet)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&const DeepCollectionEquality().equals(other.answers, answers)&&(identical(other.status, status) || other.status == status)&&(identical(other.isEditMode, isEditMode) || other.isEditMode == isEditMode)&&(identical(other.existingEntry, existingEntry) || other.existingEntry == existingEntry)&&const DeepCollectionEquality().equals(other.originalAnswers, originalAnswers)&&(identical(other.createdEntryId, createdEntryId) || other.createdEntryId == createdEntryId));
}


@override
int get hashCode => Object.hash(runtimeType,questionSet,timePeriod,currentQuestionIndex,const DeepCollectionEquality().hash(answers),status,isEditMode,existingEntry,const DeepCollectionEquality().hash(originalAnswers),createdEntryId);

@override
String toString() {
  return 'GuidedJournalEntryBlocState(questionSet: $questionSet, timePeriod: $timePeriod, currentQuestionIndex: $currentQuestionIndex, answers: $answers, status: $status, isEditMode: $isEditMode, existingEntry: $existingEntry, originalAnswers: $originalAnswers, createdEntryId: $createdEntryId)';
}


}

/// @nodoc
abstract mixin class $GuidedJournalEntryBlocStateCopyWith<$Res>  {
  factory $GuidedJournalEntryBlocStateCopyWith(GuidedJournalEntryBlocState value, $Res Function(GuidedJournalEntryBlocState) _then) = _$GuidedJournalEntryBlocStateCopyWithImpl;
@useResult
$Res call({
 GuidedJournalQuestionSet questionSet, TimePeriod timePeriod, int currentQuestionIndex, List<String> answers, GuidedJournalEntryStatus status, bool isEditMode, JournalEntry? existingEntry, List<String> originalAnswers, String? createdEntryId
});


$GuidedJournalQuestionSetCopyWith<$Res> get questionSet;$TimePeriodCopyWith<$Res> get timePeriod;$JournalEntryCopyWith<$Res>? get existingEntry;

}
/// @nodoc
class _$GuidedJournalEntryBlocStateCopyWithImpl<$Res>
    implements $GuidedJournalEntryBlocStateCopyWith<$Res> {
  _$GuidedJournalEntryBlocStateCopyWithImpl(this._self, this._then);

  final GuidedJournalEntryBlocState _self;
  final $Res Function(GuidedJournalEntryBlocState) _then;

/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionSet = null,Object? timePeriod = null,Object? currentQuestionIndex = null,Object? answers = null,Object? status = null,Object? isEditMode = null,Object? existingEntry = freezed,Object? originalAnswers = null,Object? createdEntryId = freezed,}) {
  return _then(_self.copyWith(
questionSet: null == questionSet ? _self.questionSet : questionSet // ignore: cast_nullable_to_non_nullable
as GuidedJournalQuestionSet,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GuidedJournalEntryStatus,isEditMode: null == isEditMode ? _self.isEditMode : isEditMode // ignore: cast_nullable_to_non_nullable
as bool,existingEntry: freezed == existingEntry ? _self.existingEntry : existingEntry // ignore: cast_nullable_to_non_nullable
as JournalEntry?,originalAnswers: null == originalAnswers ? _self.originalAnswers : originalAnswers // ignore: cast_nullable_to_non_nullable
as List<String>,createdEntryId: freezed == createdEntryId ? _self.createdEntryId : createdEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuidedJournalQuestionSetCopyWith<$Res> get questionSet {
  
  return $GuidedJournalQuestionSetCopyWith<$Res>(_self.questionSet, (value) {
    return _then(_self.copyWith(questionSet: value));
  });
}/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<$Res>? get existingEntry {
    if (_self.existingEntry == null) {
    return null;
  }

  return $JournalEntryCopyWith<$Res>(_self.existingEntry!, (value) {
    return _then(_self.copyWith(existingEntry: value));
  });
}
}


/// Adds pattern-matching-related methods to [GuidedJournalEntryBlocState].
extension GuidedJournalEntryBlocStatePatterns on GuidedJournalEntryBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuidedJournalEntryBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuidedJournalEntryBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuidedJournalEntryBlocState value)  $default,){
final _that = this;
switch (_that) {
case _GuidedJournalEntryBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuidedJournalEntryBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _GuidedJournalEntryBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GuidedJournalQuestionSet questionSet,  TimePeriod timePeriod,  int currentQuestionIndex,  List<String> answers,  GuidedJournalEntryStatus status,  bool isEditMode,  JournalEntry? existingEntry,  List<String> originalAnswers,  String? createdEntryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuidedJournalEntryBlocState() when $default != null:
return $default(_that.questionSet,_that.timePeriod,_that.currentQuestionIndex,_that.answers,_that.status,_that.isEditMode,_that.existingEntry,_that.originalAnswers,_that.createdEntryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GuidedJournalQuestionSet questionSet,  TimePeriod timePeriod,  int currentQuestionIndex,  List<String> answers,  GuidedJournalEntryStatus status,  bool isEditMode,  JournalEntry? existingEntry,  List<String> originalAnswers,  String? createdEntryId)  $default,) {final _that = this;
switch (_that) {
case _GuidedJournalEntryBlocState():
return $default(_that.questionSet,_that.timePeriod,_that.currentQuestionIndex,_that.answers,_that.status,_that.isEditMode,_that.existingEntry,_that.originalAnswers,_that.createdEntryId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GuidedJournalQuestionSet questionSet,  TimePeriod timePeriod,  int currentQuestionIndex,  List<String> answers,  GuidedJournalEntryStatus status,  bool isEditMode,  JournalEntry? existingEntry,  List<String> originalAnswers,  String? createdEntryId)?  $default,) {final _that = this;
switch (_that) {
case _GuidedJournalEntryBlocState() when $default != null:
return $default(_that.questionSet,_that.timePeriod,_that.currentQuestionIndex,_that.answers,_that.status,_that.isEditMode,_that.existingEntry,_that.originalAnswers,_that.createdEntryId);case _:
  return null;

}
}

}

/// @nodoc


class _GuidedJournalEntryBlocState extends GuidedJournalEntryBlocState {
  const _GuidedJournalEntryBlocState({required this.questionSet, required this.timePeriod, this.currentQuestionIndex = 0, final  List<String> answers = const [], this.status = GuidedJournalEntryStatus.idle, this.isEditMode = false, this.existingEntry, final  List<String> originalAnswers = const [], this.createdEntryId}): _answers = answers,_originalAnswers = originalAnswers,super._();
  

@override final  GuidedJournalQuestionSet questionSet;
@override final  TimePeriod timePeriod;
@override@JsonKey() final  int currentQuestionIndex;
 final  List<String> _answers;
@override@JsonKey() List<String> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

@override@JsonKey() final  GuidedJournalEntryStatus status;
@override@JsonKey() final  bool isEditMode;
@override final  JournalEntry? existingEntry;
// snapshot of answers from the loaded entry, used to detect edits
 final  List<String> _originalAnswers;
// snapshot of answers from the loaded entry, used to detect edits
@override@JsonKey() List<String> get originalAnswers {
  if (_originalAnswers is EqualUnmodifiableListView) return _originalAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_originalAnswers);
}

@override final  String? createdEntryId;

/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuidedJournalEntryBlocStateCopyWith<_GuidedJournalEntryBlocState> get copyWith => __$GuidedJournalEntryBlocStateCopyWithImpl<_GuidedJournalEntryBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuidedJournalEntryBlocState&&(identical(other.questionSet, questionSet) || other.questionSet == questionSet)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.status, status) || other.status == status)&&(identical(other.isEditMode, isEditMode) || other.isEditMode == isEditMode)&&(identical(other.existingEntry, existingEntry) || other.existingEntry == existingEntry)&&const DeepCollectionEquality().equals(other._originalAnswers, _originalAnswers)&&(identical(other.createdEntryId, createdEntryId) || other.createdEntryId == createdEntryId));
}


@override
int get hashCode => Object.hash(runtimeType,questionSet,timePeriod,currentQuestionIndex,const DeepCollectionEquality().hash(_answers),status,isEditMode,existingEntry,const DeepCollectionEquality().hash(_originalAnswers),createdEntryId);

@override
String toString() {
  return 'GuidedJournalEntryBlocState(questionSet: $questionSet, timePeriod: $timePeriod, currentQuestionIndex: $currentQuestionIndex, answers: $answers, status: $status, isEditMode: $isEditMode, existingEntry: $existingEntry, originalAnswers: $originalAnswers, createdEntryId: $createdEntryId)';
}


}

/// @nodoc
abstract mixin class _$GuidedJournalEntryBlocStateCopyWith<$Res> implements $GuidedJournalEntryBlocStateCopyWith<$Res> {
  factory _$GuidedJournalEntryBlocStateCopyWith(_GuidedJournalEntryBlocState value, $Res Function(_GuidedJournalEntryBlocState) _then) = __$GuidedJournalEntryBlocStateCopyWithImpl;
@override @useResult
$Res call({
 GuidedJournalQuestionSet questionSet, TimePeriod timePeriod, int currentQuestionIndex, List<String> answers, GuidedJournalEntryStatus status, bool isEditMode, JournalEntry? existingEntry, List<String> originalAnswers, String? createdEntryId
});


@override $GuidedJournalQuestionSetCopyWith<$Res> get questionSet;@override $TimePeriodCopyWith<$Res> get timePeriod;@override $JournalEntryCopyWith<$Res>? get existingEntry;

}
/// @nodoc
class __$GuidedJournalEntryBlocStateCopyWithImpl<$Res>
    implements _$GuidedJournalEntryBlocStateCopyWith<$Res> {
  __$GuidedJournalEntryBlocStateCopyWithImpl(this._self, this._then);

  final _GuidedJournalEntryBlocState _self;
  final $Res Function(_GuidedJournalEntryBlocState) _then;

/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionSet = null,Object? timePeriod = null,Object? currentQuestionIndex = null,Object? answers = null,Object? status = null,Object? isEditMode = null,Object? existingEntry = freezed,Object? originalAnswers = null,Object? createdEntryId = freezed,}) {
  return _then(_GuidedJournalEntryBlocState(
questionSet: null == questionSet ? _self.questionSet : questionSet // ignore: cast_nullable_to_non_nullable
as GuidedJournalQuestionSet,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GuidedJournalEntryStatus,isEditMode: null == isEditMode ? _self.isEditMode : isEditMode // ignore: cast_nullable_to_non_nullable
as bool,existingEntry: freezed == existingEntry ? _self.existingEntry : existingEntry // ignore: cast_nullable_to_non_nullable
as JournalEntry?,originalAnswers: null == originalAnswers ? _self._originalAnswers : originalAnswers // ignore: cast_nullable_to_non_nullable
as List<String>,createdEntryId: freezed == createdEntryId ? _self.createdEntryId : createdEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuidedJournalQuestionSetCopyWith<$Res> get questionSet {
  
  return $GuidedJournalQuestionSetCopyWith<$Res>(_self.questionSet, (value) {
    return _then(_self.copyWith(questionSet: value));
  });
}/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}/// Create a copy of GuidedJournalEntryBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<$Res>? get existingEntry {
    if (_self.existingEntry == null) {
    return null;
  }

  return $JournalEntryCopyWith<$Res>(_self.existingEntry!, (value) {
    return _then(_self.copyWith(existingEntry: value));
  });
}
}

// dart format on
