// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guided_journal_question_set.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GuidedJournalQuestionSet {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; List<String> get questions; bool get isDeleted;// empty list means the set applies to all period types
 List<TimePeriodType> get targetedTimePeriodTypes; bool get isForPlanning; bool get isForReflection;// null for non-reflection journals
 RetrospectionCategory? get retrospectionCategory; String? get description; String? get imagePath;
/// Create a copy of GuidedJournalQuestionSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedJournalQuestionSetCopyWith<GuidedJournalQuestionSet> get copyWith => _$GuidedJournalQuestionSetCopyWithImpl<GuidedJournalQuestionSet>(this as GuidedJournalQuestionSet, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedJournalQuestionSet&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.questions, questions)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&const DeepCollectionEquality().equals(other.targetedTimePeriodTypes, targetedTimePeriodTypes)&&(identical(other.isForPlanning, isForPlanning) || other.isForPlanning == isForPlanning)&&(identical(other.isForReflection, isForReflection) || other.isForReflection == isForReflection)&&(identical(other.retrospectionCategory, retrospectionCategory) || other.retrospectionCategory == retrospectionCategory)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,const DeepCollectionEquality().hash(questions),isDeleted,const DeepCollectionEquality().hash(targetedTimePeriodTypes),isForPlanning,isForReflection,retrospectionCategory,description,imagePath);

@override
String toString() {
  return 'GuidedJournalQuestionSet(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, questions: $questions, isDeleted: $isDeleted, targetedTimePeriodTypes: $targetedTimePeriodTypes, isForPlanning: $isForPlanning, isForReflection: $isForReflection, retrospectionCategory: $retrospectionCategory, description: $description, imagePath: $imagePath)';
}


}

/// @nodoc
abstract mixin class $GuidedJournalQuestionSetCopyWith<$Res>  {
  factory $GuidedJournalQuestionSetCopyWith(GuidedJournalQuestionSet value, $Res Function(GuidedJournalQuestionSet) _then) = _$GuidedJournalQuestionSetCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<String> questions, bool isDeleted, List<TimePeriodType> targetedTimePeriodTypes, bool isForPlanning, bool isForReflection, RetrospectionCategory? retrospectionCategory, String? description, String? imagePath, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$GuidedJournalQuestionSetCopyWithImpl<$Res>
    implements $GuidedJournalQuestionSetCopyWith<$Res> {
  _$GuidedJournalQuestionSetCopyWithImpl(this._self, this._then);

  final GuidedJournalQuestionSet _self;
  final $Res Function(GuidedJournalQuestionSet) _then;

/// Create a copy of GuidedJournalQuestionSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? questions = null,Object? isDeleted = null,Object? targetedTimePeriodTypes = null,Object? isForPlanning = null,Object? isForReflection = null,Object? retrospectionCategory = freezed,Object? description = freezed,Object? imagePath = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<String>,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,targetedTimePeriodTypes: null == targetedTimePeriodTypes ? _self.targetedTimePeriodTypes : targetedTimePeriodTypes // ignore: cast_nullable_to_non_nullable
as List<TimePeriodType>,isForPlanning: null == isForPlanning ? _self.isForPlanning : isForPlanning // ignore: cast_nullable_to_non_nullable
as bool,isForReflection: null == isForReflection ? _self.isForReflection : isForReflection // ignore: cast_nullable_to_non_nullable
as bool,retrospectionCategory: freezed == retrospectionCategory ? _self.retrospectionCategory : retrospectionCategory // ignore: cast_nullable_to_non_nullable
as RetrospectionCategory?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [GuidedJournalQuestionSet].
extension GuidedJournalQuestionSetPatterns on GuidedJournalQuestionSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuidedJournalQuestionSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuidedJournalQuestionSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuidedJournalQuestionSet value)  $default,){
final _that = this;
switch (_that) {
case _GuidedJournalQuestionSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuidedJournalQuestionSet value)?  $default,){
final _that = this;
switch (_that) {
case _GuidedJournalQuestionSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<String> questions,  bool isDeleted,  List<TimePeriodType> targetedTimePeriodTypes,  bool isForPlanning,  bool isForReflection,  RetrospectionCategory? retrospectionCategory,  String? description,  String? imagePath,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuidedJournalQuestionSet() when $default != null:
return $default(_that.id,_that.name,_that.questions,_that.isDeleted,_that.targetedTimePeriodTypes,_that.isForPlanning,_that.isForReflection,_that.retrospectionCategory,_that.description,_that.imagePath,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<String> questions,  bool isDeleted,  List<TimePeriodType> targetedTimePeriodTypes,  bool isForPlanning,  bool isForReflection,  RetrospectionCategory? retrospectionCategory,  String? description,  String? imagePath,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _GuidedJournalQuestionSet():
return $default(_that.id,_that.name,_that.questions,_that.isDeleted,_that.targetedTimePeriodTypes,_that.isForPlanning,_that.isForReflection,_that.retrospectionCategory,_that.description,_that.imagePath,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<String> questions,  bool isDeleted,  List<TimePeriodType> targetedTimePeriodTypes,  bool isForPlanning,  bool isForReflection,  RetrospectionCategory? retrospectionCategory,  String? description,  String? imagePath,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _GuidedJournalQuestionSet() when $default != null:
return $default(_that.id,_that.name,_that.questions,_that.isDeleted,_that.targetedTimePeriodTypes,_that.isForPlanning,_that.isForReflection,_that.retrospectionCategory,_that.description,_that.imagePath,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _GuidedJournalQuestionSet extends GuidedJournalQuestionSet {
   _GuidedJournalQuestionSet({required this.id, required this.name, required final  List<String> questions, required this.isDeleted, final  List<TimePeriodType> targetedTimePeriodTypes = const [], this.isForPlanning = false, this.isForReflection = false, this.retrospectionCategory, this.description, this.imagePath, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _questions = questions,_targetedTimePeriodTypes = targetedTimePeriodTypes,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
 final  List<String> _questions;
@override List<String> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

@override final  bool isDeleted;
// empty list means the set applies to all period types
 final  List<TimePeriodType> _targetedTimePeriodTypes;
// empty list means the set applies to all period types
@override@JsonKey() List<TimePeriodType> get targetedTimePeriodTypes {
  if (_targetedTimePeriodTypes is EqualUnmodifiableListView) return _targetedTimePeriodTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetedTimePeriodTypes);
}

@override@JsonKey() final  bool isForPlanning;
@override@JsonKey() final  bool isForReflection;
// null for non-reflection journals
@override final  RetrospectionCategory? retrospectionCategory;
@override final  String? description;
@override final  String? imagePath;

/// Create a copy of GuidedJournalQuestionSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuidedJournalQuestionSetCopyWith<_GuidedJournalQuestionSet> get copyWith => __$GuidedJournalQuestionSetCopyWithImpl<_GuidedJournalQuestionSet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuidedJournalQuestionSet&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._questions, _questions)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&const DeepCollectionEquality().equals(other._targetedTimePeriodTypes, _targetedTimePeriodTypes)&&(identical(other.isForPlanning, isForPlanning) || other.isForPlanning == isForPlanning)&&(identical(other.isForReflection, isForReflection) || other.isForReflection == isForReflection)&&(identical(other.retrospectionCategory, retrospectionCategory) || other.retrospectionCategory == retrospectionCategory)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_questions),isDeleted,const DeepCollectionEquality().hash(_targetedTimePeriodTypes),isForPlanning,isForReflection,retrospectionCategory,description,imagePath,createdAt,updatedAtUtc);

@override
String toString() {
  return 'GuidedJournalQuestionSet(id: $id, name: $name, questions: $questions, isDeleted: $isDeleted, targetedTimePeriodTypes: $targetedTimePeriodTypes, isForPlanning: $isForPlanning, isForReflection: $isForReflection, retrospectionCategory: $retrospectionCategory, description: $description, imagePath: $imagePath, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$GuidedJournalQuestionSetCopyWith<$Res> implements $GuidedJournalQuestionSetCopyWith<$Res> {
  factory _$GuidedJournalQuestionSetCopyWith(_GuidedJournalQuestionSet value, $Res Function(_GuidedJournalQuestionSet) _then) = __$GuidedJournalQuestionSetCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<String> questions, bool isDeleted, List<TimePeriodType> targetedTimePeriodTypes, bool isForPlanning, bool isForReflection, RetrospectionCategory? retrospectionCategory, String? description, String? imagePath, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$GuidedJournalQuestionSetCopyWithImpl<$Res>
    implements _$GuidedJournalQuestionSetCopyWith<$Res> {
  __$GuidedJournalQuestionSetCopyWithImpl(this._self, this._then);

  final _GuidedJournalQuestionSet _self;
  final $Res Function(_GuidedJournalQuestionSet) _then;

/// Create a copy of GuidedJournalQuestionSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? questions = null,Object? isDeleted = null,Object? targetedTimePeriodTypes = null,Object? isForPlanning = null,Object? isForReflection = null,Object? retrospectionCategory = freezed,Object? description = freezed,Object? imagePath = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_GuidedJournalQuestionSet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<String>,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,targetedTimePeriodTypes: null == targetedTimePeriodTypes ? _self._targetedTimePeriodTypes : targetedTimePeriodTypes // ignore: cast_nullable_to_non_nullable
as List<TimePeriodType>,isForPlanning: null == isForPlanning ? _self.isForPlanning : isForPlanning // ignore: cast_nullable_to_non_nullable
as bool,isForReflection: null == isForReflection ? _self.isForReflection : isForReflection // ignore: cast_nullable_to_non_nullable
as bool,retrospectionCategory: freezed == retrospectionCategory ? _self.retrospectionCategory : retrospectionCategory // ignore: cast_nullable_to_non_nullable
as RetrospectionCategory?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
