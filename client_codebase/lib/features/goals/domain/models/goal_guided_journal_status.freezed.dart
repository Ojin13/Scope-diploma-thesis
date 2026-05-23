// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_guided_journal_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GoalGuidedJournalStatus {

 String get guidedJournalQuestionSetId; String get questionSetName; bool get isRequired; bool get isCompleted; String? get journalEntryId;
/// Create a copy of GoalGuidedJournalStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalGuidedJournalStatusCopyWith<GoalGuidedJournalStatus> get copyWith => _$GoalGuidedJournalStatusCopyWithImpl<GoalGuidedJournalStatus>(this as GoalGuidedJournalStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalGuidedJournalStatus&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.questionSetName, questionSetName) || other.questionSetName == questionSetName)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.journalEntryId, journalEntryId) || other.journalEntryId == journalEntryId));
}


@override
int get hashCode => Object.hash(runtimeType,guidedJournalQuestionSetId,questionSetName,isRequired,isCompleted,journalEntryId);

@override
String toString() {
  return 'GoalGuidedJournalStatus(guidedJournalQuestionSetId: $guidedJournalQuestionSetId, questionSetName: $questionSetName, isRequired: $isRequired, isCompleted: $isCompleted, journalEntryId: $journalEntryId)';
}


}

/// @nodoc
abstract mixin class $GoalGuidedJournalStatusCopyWith<$Res>  {
  factory $GoalGuidedJournalStatusCopyWith(GoalGuidedJournalStatus value, $Res Function(GoalGuidedJournalStatus) _then) = _$GoalGuidedJournalStatusCopyWithImpl;
@useResult
$Res call({
 String guidedJournalQuestionSetId, String questionSetName, bool isRequired, bool isCompleted, String? journalEntryId
});




}
/// @nodoc
class _$GoalGuidedJournalStatusCopyWithImpl<$Res>
    implements $GoalGuidedJournalStatusCopyWith<$Res> {
  _$GoalGuidedJournalStatusCopyWithImpl(this._self, this._then);

  final GoalGuidedJournalStatus _self;
  final $Res Function(GoalGuidedJournalStatus) _then;

/// Create a copy of GoalGuidedJournalStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? guidedJournalQuestionSetId = null,Object? questionSetName = null,Object? isRequired = null,Object? isCompleted = null,Object? journalEntryId = freezed,}) {
  return _then(_self.copyWith(
guidedJournalQuestionSetId: null == guidedJournalQuestionSetId ? _self.guidedJournalQuestionSetId : guidedJournalQuestionSetId // ignore: cast_nullable_to_non_nullable
as String,questionSetName: null == questionSetName ? _self.questionSetName : questionSetName // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,journalEntryId: freezed == journalEntryId ? _self.journalEntryId : journalEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GoalGuidedJournalStatus].
extension GoalGuidedJournalStatusPatterns on GoalGuidedJournalStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoalGuidedJournalStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoalGuidedJournalStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoalGuidedJournalStatus value)  $default,){
final _that = this;
switch (_that) {
case _GoalGuidedJournalStatus():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoalGuidedJournalStatus value)?  $default,){
final _that = this;
switch (_that) {
case _GoalGuidedJournalStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String guidedJournalQuestionSetId,  String questionSetName,  bool isRequired,  bool isCompleted,  String? journalEntryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoalGuidedJournalStatus() when $default != null:
return $default(_that.guidedJournalQuestionSetId,_that.questionSetName,_that.isRequired,_that.isCompleted,_that.journalEntryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String guidedJournalQuestionSetId,  String questionSetName,  bool isRequired,  bool isCompleted,  String? journalEntryId)  $default,) {final _that = this;
switch (_that) {
case _GoalGuidedJournalStatus():
return $default(_that.guidedJournalQuestionSetId,_that.questionSetName,_that.isRequired,_that.isCompleted,_that.journalEntryId);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String guidedJournalQuestionSetId,  String questionSetName,  bool isRequired,  bool isCompleted,  String? journalEntryId)?  $default,) {final _that = this;
switch (_that) {
case _GoalGuidedJournalStatus() when $default != null:
return $default(_that.guidedJournalQuestionSetId,_that.questionSetName,_that.isRequired,_that.isCompleted,_that.journalEntryId);case _:
  return null;

}
}

}

/// @nodoc


class _GoalGuidedJournalStatus implements GoalGuidedJournalStatus {
  const _GoalGuidedJournalStatus({required this.guidedJournalQuestionSetId, required this.questionSetName, required this.isRequired, required this.isCompleted, this.journalEntryId});
  

@override final  String guidedJournalQuestionSetId;
@override final  String questionSetName;
@override final  bool isRequired;
@override final  bool isCompleted;
@override final  String? journalEntryId;

/// Create a copy of GoalGuidedJournalStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalGuidedJournalStatusCopyWith<_GoalGuidedJournalStatus> get copyWith => __$GoalGuidedJournalStatusCopyWithImpl<_GoalGuidedJournalStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalGuidedJournalStatus&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.questionSetName, questionSetName) || other.questionSetName == questionSetName)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.journalEntryId, journalEntryId) || other.journalEntryId == journalEntryId));
}


@override
int get hashCode => Object.hash(runtimeType,guidedJournalQuestionSetId,questionSetName,isRequired,isCompleted,journalEntryId);

@override
String toString() {
  return 'GoalGuidedJournalStatus(guidedJournalQuestionSetId: $guidedJournalQuestionSetId, questionSetName: $questionSetName, isRequired: $isRequired, isCompleted: $isCompleted, journalEntryId: $journalEntryId)';
}


}

/// @nodoc
abstract mixin class _$GoalGuidedJournalStatusCopyWith<$Res> implements $GoalGuidedJournalStatusCopyWith<$Res> {
  factory _$GoalGuidedJournalStatusCopyWith(_GoalGuidedJournalStatus value, $Res Function(_GoalGuidedJournalStatus) _then) = __$GoalGuidedJournalStatusCopyWithImpl;
@override @useResult
$Res call({
 String guidedJournalQuestionSetId, String questionSetName, bool isRequired, bool isCompleted, String? journalEntryId
});




}
/// @nodoc
class __$GoalGuidedJournalStatusCopyWithImpl<$Res>
    implements _$GoalGuidedJournalStatusCopyWith<$Res> {
  __$GoalGuidedJournalStatusCopyWithImpl(this._self, this._then);

  final _GoalGuidedJournalStatus _self;
  final $Res Function(_GoalGuidedJournalStatus) _then;

/// Create a copy of GoalGuidedJournalStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? guidedJournalQuestionSetId = null,Object? questionSetName = null,Object? isRequired = null,Object? isCompleted = null,Object? journalEntryId = freezed,}) {
  return _then(_GoalGuidedJournalStatus(
guidedJournalQuestionSetId: null == guidedJournalQuestionSetId ? _self.guidedJournalQuestionSetId : guidedJournalQuestionSetId // ignore: cast_nullable_to_non_nullable
as String,questionSetName: null == questionSetName ? _self.questionSetName : questionSetName // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,journalEntryId: freezed == journalEntryId ? _self.journalEntryId : journalEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
