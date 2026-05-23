// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JournalEntry {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get headline; String get content; TimePeriod get timePeriod; bool get isDeleted; JournalEntryPurpose get purpose; String? get guidedJournalQuestionSetId; String? get goalId; int? get gainedStrength; int? get gainedIntelligence; int? get gainedSocial; int? get gainedVitality; int? get gainedClarity; int? get gainedCharisma; int? get gainedWillpower; DateTime? get aiAnalyzedAtUtc;
/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<JournalEntry> get copyWith => _$JournalEntryCopyWithImpl<JournalEntry>(this as JournalEntry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalEntry&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.content, content) || other.content == content)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower)&&(identical(other.aiAnalyzedAtUtc, aiAnalyzedAtUtc) || other.aiAnalyzedAtUtc == aiAnalyzedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,headline,content,timePeriod,isDeleted,purpose,guidedJournalQuestionSetId,goalId,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower,aiAnalyzedAtUtc);

@override
String toString() {
  return 'JournalEntry(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, headline: $headline, content: $content, timePeriod: $timePeriod, isDeleted: $isDeleted, purpose: $purpose, guidedJournalQuestionSetId: $guidedJournalQuestionSetId, goalId: $goalId, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower, aiAnalyzedAtUtc: $aiAnalyzedAtUtc)';
}


}

/// @nodoc
abstract mixin class $JournalEntryCopyWith<$Res>  {
  factory $JournalEntryCopyWith(JournalEntry value, $Res Function(JournalEntry) _then) = _$JournalEntryCopyWithImpl;
@useResult
$Res call({
 String id, String headline, String content, TimePeriod timePeriod, bool isDeleted, JournalEntryPurpose purpose, String? guidedJournalQuestionSetId, String? goalId, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower, DateTime? aiAnalyzedAtUtc, DateTime? createdAt, DateTime? updatedAtUtc
});


$TimePeriodCopyWith<$Res> get timePeriod;

}
/// @nodoc
class _$JournalEntryCopyWithImpl<$Res>
    implements $JournalEntryCopyWith<$Res> {
  _$JournalEntryCopyWithImpl(this._self, this._then);

  final JournalEntry _self;
  final $Res Function(JournalEntry) _then;

/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? headline = null,Object? content = null,Object? timePeriod = null,Object? isDeleted = null,Object? purpose = null,Object? guidedJournalQuestionSetId = freezed,Object? goalId = freezed,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,Object? aiAnalyzedAtUtc = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as JournalEntryPurpose,guidedJournalQuestionSetId: freezed == guidedJournalQuestionSetId ? _self.guidedJournalQuestionSetId : guidedJournalQuestionSetId // ignore: cast_nullable_to_non_nullable
as String?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,gainedStrength: freezed == gainedStrength ? _self.gainedStrength : gainedStrength // ignore: cast_nullable_to_non_nullable
as int?,gainedIntelligence: freezed == gainedIntelligence ? _self.gainedIntelligence : gainedIntelligence // ignore: cast_nullable_to_non_nullable
as int?,gainedSocial: freezed == gainedSocial ? _self.gainedSocial : gainedSocial // ignore: cast_nullable_to_non_nullable
as int?,gainedVitality: freezed == gainedVitality ? _self.gainedVitality : gainedVitality // ignore: cast_nullable_to_non_nullable
as int?,gainedClarity: freezed == gainedClarity ? _self.gainedClarity : gainedClarity // ignore: cast_nullable_to_non_nullable
as int?,gainedCharisma: freezed == gainedCharisma ? _self.gainedCharisma : gainedCharisma // ignore: cast_nullable_to_non_nullable
as int?,gainedWillpower: freezed == gainedWillpower ? _self.gainedWillpower : gainedWillpower // ignore: cast_nullable_to_non_nullable
as int?,aiAnalyzedAtUtc: freezed == aiAnalyzedAtUtc ? _self.aiAnalyzedAtUtc : aiAnalyzedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}
}


/// Adds pattern-matching-related methods to [JournalEntry].
extension JournalEntryPatterns on JournalEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalEntry value)  $default,){
final _that = this;
switch (_that) {
case _JournalEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalEntry value)?  $default,){
final _that = this;
switch (_that) {
case _JournalEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String headline,  String content,  TimePeriod timePeriod,  bool isDeleted,  JournalEntryPurpose purpose,  String? guidedJournalQuestionSetId,  String? goalId,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  DateTime? aiAnalyzedAtUtc,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalEntry() when $default != null:
return $default(_that.id,_that.headline,_that.content,_that.timePeriod,_that.isDeleted,_that.purpose,_that.guidedJournalQuestionSetId,_that.goalId,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.aiAnalyzedAtUtc,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String headline,  String content,  TimePeriod timePeriod,  bool isDeleted,  JournalEntryPurpose purpose,  String? guidedJournalQuestionSetId,  String? goalId,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  DateTime? aiAnalyzedAtUtc,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _JournalEntry():
return $default(_that.id,_that.headline,_that.content,_that.timePeriod,_that.isDeleted,_that.purpose,_that.guidedJournalQuestionSetId,_that.goalId,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.aiAnalyzedAtUtc,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String headline,  String content,  TimePeriod timePeriod,  bool isDeleted,  JournalEntryPurpose purpose,  String? guidedJournalQuestionSetId,  String? goalId,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  DateTime? aiAnalyzedAtUtc,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _JournalEntry() when $default != null:
return $default(_that.id,_that.headline,_that.content,_that.timePeriod,_that.isDeleted,_that.purpose,_that.guidedJournalQuestionSetId,_that.goalId,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.aiAnalyzedAtUtc,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _JournalEntry extends JournalEntry {
   _JournalEntry({required this.id, required this.headline, required this.content, required this.timePeriod, required this.isDeleted, this.purpose = JournalEntryPurpose.normalWrite, this.guidedJournalQuestionSetId, this.goalId, this.gainedStrength, this.gainedIntelligence, this.gainedSocial, this.gainedVitality, this.gainedClarity, this.gainedCharisma, this.gainedWillpower, this.aiAnalyzedAtUtc, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String headline;
@override final  String content;
@override final  TimePeriod timePeriod;
@override final  bool isDeleted;
@override@JsonKey() final  JournalEntryPurpose purpose;
@override final  String? guidedJournalQuestionSetId;
@override final  String? goalId;
@override final  int? gainedStrength;
@override final  int? gainedIntelligence;
@override final  int? gainedSocial;
@override final  int? gainedVitality;
@override final  int? gainedClarity;
@override final  int? gainedCharisma;
@override final  int? gainedWillpower;
@override final  DateTime? aiAnalyzedAtUtc;

/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalEntryCopyWith<_JournalEntry> get copyWith => __$JournalEntryCopyWithImpl<_JournalEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.content, content) || other.content == content)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower)&&(identical(other.aiAnalyzedAtUtc, aiAnalyzedAtUtc) || other.aiAnalyzedAtUtc == aiAnalyzedAtUtc)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,headline,content,timePeriod,isDeleted,purpose,guidedJournalQuestionSetId,goalId,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower,aiAnalyzedAtUtc,createdAt,updatedAtUtc);

@override
String toString() {
  return 'JournalEntry(id: $id, headline: $headline, content: $content, timePeriod: $timePeriod, isDeleted: $isDeleted, purpose: $purpose, guidedJournalQuestionSetId: $guidedJournalQuestionSetId, goalId: $goalId, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower, aiAnalyzedAtUtc: $aiAnalyzedAtUtc, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$JournalEntryCopyWith<$Res> implements $JournalEntryCopyWith<$Res> {
  factory _$JournalEntryCopyWith(_JournalEntry value, $Res Function(_JournalEntry) _then) = __$JournalEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String headline, String content, TimePeriod timePeriod, bool isDeleted, JournalEntryPurpose purpose, String? guidedJournalQuestionSetId, String? goalId, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower, DateTime? aiAnalyzedAtUtc, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $TimePeriodCopyWith<$Res> get timePeriod;

}
/// @nodoc
class __$JournalEntryCopyWithImpl<$Res>
    implements _$JournalEntryCopyWith<$Res> {
  __$JournalEntryCopyWithImpl(this._self, this._then);

  final _JournalEntry _self;
  final $Res Function(_JournalEntry) _then;

/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? headline = null,Object? content = null,Object? timePeriod = null,Object? isDeleted = null,Object? purpose = null,Object? guidedJournalQuestionSetId = freezed,Object? goalId = freezed,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,Object? aiAnalyzedAtUtc = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_JournalEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as JournalEntryPurpose,guidedJournalQuestionSetId: freezed == guidedJournalQuestionSetId ? _self.guidedJournalQuestionSetId : guidedJournalQuestionSetId // ignore: cast_nullable_to_non_nullable
as String?,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String?,gainedStrength: freezed == gainedStrength ? _self.gainedStrength : gainedStrength // ignore: cast_nullable_to_non_nullable
as int?,gainedIntelligence: freezed == gainedIntelligence ? _self.gainedIntelligence : gainedIntelligence // ignore: cast_nullable_to_non_nullable
as int?,gainedSocial: freezed == gainedSocial ? _self.gainedSocial : gainedSocial // ignore: cast_nullable_to_non_nullable
as int?,gainedVitality: freezed == gainedVitality ? _self.gainedVitality : gainedVitality // ignore: cast_nullable_to_non_nullable
as int?,gainedClarity: freezed == gainedClarity ? _self.gainedClarity : gainedClarity // ignore: cast_nullable_to_non_nullable
as int?,gainedCharisma: freezed == gainedCharisma ? _self.gainedCharisma : gainedCharisma // ignore: cast_nullable_to_non_nullable
as int?,gainedWillpower: freezed == gainedWillpower ? _self.gainedWillpower : gainedWillpower // ignore: cast_nullable_to_non_nullable
as int?,aiAnalyzedAtUtc: freezed == aiAnalyzedAtUtc ? _self.aiAnalyzedAtUtc : aiAnalyzedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}
}

// dart format on
