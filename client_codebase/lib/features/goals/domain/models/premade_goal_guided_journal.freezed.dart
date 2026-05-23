// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal_guided_journal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeGoalGuidedJournal {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get premadeGoalId; String get guidedJournalQuestionSetId; bool get isRequired; bool get isDeleted; GuidedJournalQuestionSet? get questionSet;
/// Create a copy of PremadeGoalGuidedJournal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalGuidedJournalCopyWith<PremadeGoalGuidedJournal> get copyWith => _$PremadeGoalGuidedJournalCopyWithImpl<PremadeGoalGuidedJournal>(this as PremadeGoalGuidedJournal, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalGuidedJournal&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.questionSet, questionSet) || other.questionSet == questionSet));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,premadeGoalId,guidedJournalQuestionSetId,isRequired,isDeleted,questionSet);

@override
String toString() {
  return 'PremadeGoalGuidedJournal(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, premadeGoalId: $premadeGoalId, guidedJournalQuestionSetId: $guidedJournalQuestionSetId, isRequired: $isRequired, isDeleted: $isDeleted, questionSet: $questionSet)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalGuidedJournalCopyWith<$Res>  {
  factory $PremadeGoalGuidedJournalCopyWith(PremadeGoalGuidedJournal value, $Res Function(PremadeGoalGuidedJournal) _then) = _$PremadeGoalGuidedJournalCopyWithImpl;
@useResult
$Res call({
 String id, String premadeGoalId, String guidedJournalQuestionSetId, bool isRequired, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc, GuidedJournalQuestionSet? questionSet
});


$GuidedJournalQuestionSetCopyWith<$Res>? get questionSet;

}
/// @nodoc
class _$PremadeGoalGuidedJournalCopyWithImpl<$Res>
    implements $PremadeGoalGuidedJournalCopyWith<$Res> {
  _$PremadeGoalGuidedJournalCopyWithImpl(this._self, this._then);

  final PremadeGoalGuidedJournal _self;
  final $Res Function(PremadeGoalGuidedJournal) _then;

/// Create a copy of PremadeGoalGuidedJournal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeGoalId = null,Object? guidedJournalQuestionSetId = null,Object? isRequired = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,Object? questionSet = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,guidedJournalQuestionSetId: null == guidedJournalQuestionSetId ? _self.guidedJournalQuestionSetId : guidedJournalQuestionSetId // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,questionSet: freezed == questionSet ? _self.questionSet : questionSet // ignore: cast_nullable_to_non_nullable
as GuidedJournalQuestionSet?,
  ));
}
/// Create a copy of PremadeGoalGuidedJournal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuidedJournalQuestionSetCopyWith<$Res>? get questionSet {
    if (_self.questionSet == null) {
    return null;
  }

  return $GuidedJournalQuestionSetCopyWith<$Res>(_self.questionSet!, (value) {
    return _then(_self.copyWith(questionSet: value));
  });
}
}


/// Adds pattern-matching-related methods to [PremadeGoalGuidedJournal].
extension PremadeGoalGuidedJournalPatterns on PremadeGoalGuidedJournal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoalGuidedJournal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoalGuidedJournal value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoalGuidedJournal value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeGoalId,  String guidedJournalQuestionSetId,  bool isRequired,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc,  GuidedJournalQuestionSet? questionSet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournal() when $default != null:
return $default(_that.id,_that.premadeGoalId,_that.guidedJournalQuestionSetId,_that.isRequired,_that.isDeleted,_that.createdAt,_that.updatedAtUtc,_that.questionSet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeGoalId,  String guidedJournalQuestionSetId,  bool isRequired,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc,  GuidedJournalQuestionSet? questionSet)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournal():
return $default(_that.id,_that.premadeGoalId,_that.guidedJournalQuestionSetId,_that.isRequired,_that.isDeleted,_that.createdAt,_that.updatedAtUtc,_that.questionSet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeGoalId,  String guidedJournalQuestionSetId,  bool isRequired,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc,  GuidedJournalQuestionSet? questionSet)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournal() when $default != null:
return $default(_that.id,_that.premadeGoalId,_that.guidedJournalQuestionSetId,_that.isRequired,_that.isDeleted,_that.createdAt,_that.updatedAtUtc,_that.questionSet);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeGoalGuidedJournal extends PremadeGoalGuidedJournal {
   _PremadeGoalGuidedJournal({required this.id, required this.premadeGoalId, required this.guidedJournalQuestionSetId, required this.isRequired, required this.isDeleted, final  DateTime? createdAt, final  DateTime? updatedAtUtc, this.questionSet}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String premadeGoalId;
@override final  String guidedJournalQuestionSetId;
@override final  bool isRequired;
@override final  bool isDeleted;
@override final  GuidedJournalQuestionSet? questionSet;

/// Create a copy of PremadeGoalGuidedJournal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalGuidedJournalCopyWith<_PremadeGoalGuidedJournal> get copyWith => __$PremadeGoalGuidedJournalCopyWithImpl<_PremadeGoalGuidedJournal>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoalGuidedJournal&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.questionSet, questionSet) || other.questionSet == questionSet));
}


@override
int get hashCode => Object.hash(runtimeType,id,premadeGoalId,guidedJournalQuestionSetId,isRequired,isDeleted,createdAt,updatedAtUtc,questionSet);

@override
String toString() {
  return 'PremadeGoalGuidedJournal(id: $id, premadeGoalId: $premadeGoalId, guidedJournalQuestionSetId: $guidedJournalQuestionSetId, isRequired: $isRequired, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, questionSet: $questionSet)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalGuidedJournalCopyWith<$Res> implements $PremadeGoalGuidedJournalCopyWith<$Res> {
  factory _$PremadeGoalGuidedJournalCopyWith(_PremadeGoalGuidedJournal value, $Res Function(_PremadeGoalGuidedJournal) _then) = __$PremadeGoalGuidedJournalCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeGoalId, String guidedJournalQuestionSetId, bool isRequired, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc, GuidedJournalQuestionSet? questionSet
});


@override $GuidedJournalQuestionSetCopyWith<$Res>? get questionSet;

}
/// @nodoc
class __$PremadeGoalGuidedJournalCopyWithImpl<$Res>
    implements _$PremadeGoalGuidedJournalCopyWith<$Res> {
  __$PremadeGoalGuidedJournalCopyWithImpl(this._self, this._then);

  final _PremadeGoalGuidedJournal _self;
  final $Res Function(_PremadeGoalGuidedJournal) _then;

/// Create a copy of PremadeGoalGuidedJournal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeGoalId = null,Object? guidedJournalQuestionSetId = null,Object? isRequired = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,Object? questionSet = freezed,}) {
  return _then(_PremadeGoalGuidedJournal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,guidedJournalQuestionSetId: null == guidedJournalQuestionSetId ? _self.guidedJournalQuestionSetId : guidedJournalQuestionSetId // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,questionSet: freezed == questionSet ? _self.questionSet : questionSet // ignore: cast_nullable_to_non_nullable
as GuidedJournalQuestionSet?,
  ));
}

/// Create a copy of PremadeGoalGuidedJournal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GuidedJournalQuestionSetCopyWith<$Res>? get questionSet {
    if (_self.questionSet == null) {
    return null;
  }

  return $GuidedJournalQuestionSetCopyWith<$Res>(_self.questionSet!, (value) {
    return _then(_self.copyWith(questionSet: value));
  });
}
}

// dart format on
