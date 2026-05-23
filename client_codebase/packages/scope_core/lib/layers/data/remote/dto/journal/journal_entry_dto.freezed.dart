// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JournalEntryDto {

 String get id; String get headline; String get content; String get timePeriodId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; JournalEntryPurpose get purpose; String? get guidedJournalQuestionSetId; String? get goalId; int? get gainedStrength; int? get gainedIntelligence; int? get gainedSocial; int? get gainedVitality; int? get gainedClarity; int? get gainedCharisma; int? get gainedWillpower; DateTime? get aiAnalyzedAtUtc;
/// Create a copy of JournalEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalEntryDtoCopyWith<JournalEntryDto> get copyWith => _$JournalEntryDtoCopyWithImpl<JournalEntryDto>(this as JournalEntryDto, _$identity);

  /// Serializes this JournalEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalEntryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.content, content) || other.content == content)&&(identical(other.timePeriodId, timePeriodId) || other.timePeriodId == timePeriodId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower)&&(identical(other.aiAnalyzedAtUtc, aiAnalyzedAtUtc) || other.aiAnalyzedAtUtc == aiAnalyzedAtUtc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,headline,content,timePeriodId,createdAt,updatedAt,isDeleted,purpose,guidedJournalQuestionSetId,goalId,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower,aiAnalyzedAtUtc);

@override
String toString() {
  return 'JournalEntryDto(id: $id, headline: $headline, content: $content, timePeriodId: $timePeriodId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, purpose: $purpose, guidedJournalQuestionSetId: $guidedJournalQuestionSetId, goalId: $goalId, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower, aiAnalyzedAtUtc: $aiAnalyzedAtUtc)';
}


}

/// @nodoc
abstract mixin class $JournalEntryDtoCopyWith<$Res>  {
  factory $JournalEntryDtoCopyWith(JournalEntryDto value, $Res Function(JournalEntryDto) _then) = _$JournalEntryDtoCopyWithImpl;
@useResult
$Res call({
 String id, String headline, String content, String timePeriodId, DateTime createdAt, DateTime updatedAt, bool isDeleted, JournalEntryPurpose purpose, String? guidedJournalQuestionSetId, String? goalId, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower, DateTime? aiAnalyzedAtUtc
});




}
/// @nodoc
class _$JournalEntryDtoCopyWithImpl<$Res>
    implements $JournalEntryDtoCopyWith<$Res> {
  _$JournalEntryDtoCopyWithImpl(this._self, this._then);

  final JournalEntryDto _self;
  final $Res Function(JournalEntryDto) _then;

/// Create a copy of JournalEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? headline = null,Object? content = null,Object? timePeriodId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? purpose = null,Object? guidedJournalQuestionSetId = freezed,Object? goalId = freezed,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,Object? aiAnalyzedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timePeriodId: null == timePeriodId ? _self.timePeriodId : timePeriodId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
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
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [JournalEntryDto].
extension JournalEntryDtoPatterns on JournalEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _JournalEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _JournalEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String headline,  String content,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  JournalEntryPurpose purpose,  String? guidedJournalQuestionSetId,  String? goalId,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  DateTime? aiAnalyzedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalEntryDto() when $default != null:
return $default(_that.id,_that.headline,_that.content,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.purpose,_that.guidedJournalQuestionSetId,_that.goalId,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.aiAnalyzedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String headline,  String content,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  JournalEntryPurpose purpose,  String? guidedJournalQuestionSetId,  String? goalId,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  DateTime? aiAnalyzedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _JournalEntryDto():
return $default(_that.id,_that.headline,_that.content,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.purpose,_that.guidedJournalQuestionSetId,_that.goalId,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.aiAnalyzedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String headline,  String content,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  JournalEntryPurpose purpose,  String? guidedJournalQuestionSetId,  String? goalId,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower,  DateTime? aiAnalyzedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _JournalEntryDto() when $default != null:
return $default(_that.id,_that.headline,_that.content,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.purpose,_that.guidedJournalQuestionSetId,_that.goalId,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower,_that.aiAnalyzedAtUtc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JournalEntryDto implements JournalEntryDto {
  const _JournalEntryDto({required this.id, required this.headline, required this.content, required this.timePeriodId, required this.createdAt, required this.updatedAt, required this.isDeleted, this.purpose = JournalEntryPurpose.normalWrite, this.guidedJournalQuestionSetId, this.goalId, this.gainedStrength, this.gainedIntelligence, this.gainedSocial, this.gainedVitality, this.gainedClarity, this.gainedCharisma, this.gainedWillpower, this.aiAnalyzedAtUtc});
  factory _JournalEntryDto.fromJson(Map<String, dynamic> json) => _$JournalEntryDtoFromJson(json);

@override final  String id;
@override final  String headline;
@override final  String content;
@override final  String timePeriodId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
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

/// Create a copy of JournalEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalEntryDtoCopyWith<_JournalEntryDto> get copyWith => __$JournalEntryDtoCopyWithImpl<_JournalEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JournalEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalEntryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.content, content) || other.content == content)&&(identical(other.timePeriodId, timePeriodId) || other.timePeriodId == timePeriodId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower)&&(identical(other.aiAnalyzedAtUtc, aiAnalyzedAtUtc) || other.aiAnalyzedAtUtc == aiAnalyzedAtUtc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,headline,content,timePeriodId,createdAt,updatedAt,isDeleted,purpose,guidedJournalQuestionSetId,goalId,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower,aiAnalyzedAtUtc);

@override
String toString() {
  return 'JournalEntryDto(id: $id, headline: $headline, content: $content, timePeriodId: $timePeriodId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, purpose: $purpose, guidedJournalQuestionSetId: $guidedJournalQuestionSetId, goalId: $goalId, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower, aiAnalyzedAtUtc: $aiAnalyzedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$JournalEntryDtoCopyWith<$Res> implements $JournalEntryDtoCopyWith<$Res> {
  factory _$JournalEntryDtoCopyWith(_JournalEntryDto value, $Res Function(_JournalEntryDto) _then) = __$JournalEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String headline, String content, String timePeriodId, DateTime createdAt, DateTime updatedAt, bool isDeleted, JournalEntryPurpose purpose, String? guidedJournalQuestionSetId, String? goalId, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower, DateTime? aiAnalyzedAtUtc
});




}
/// @nodoc
class __$JournalEntryDtoCopyWithImpl<$Res>
    implements _$JournalEntryDtoCopyWith<$Res> {
  __$JournalEntryDtoCopyWithImpl(this._self, this._then);

  final _JournalEntryDto _self;
  final $Res Function(_JournalEntryDto) _then;

/// Create a copy of JournalEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? headline = null,Object? content = null,Object? timePeriodId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? purpose = null,Object? guidedJournalQuestionSetId = freezed,Object? goalId = freezed,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,Object? aiAnalyzedAtUtc = freezed,}) {
  return _then(_JournalEntryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timePeriodId: null == timePeriodId ? _self.timePeriodId : timePeriodId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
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
as DateTime?,
  ));
}


}

// dart format on
