// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guided_journal_question_set_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GuidedJournalQuestionSetDto {

 String get id; String get name; List<String> get questions; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get description; String? get imagePath; List<String>? get targetedTimePeriodTypes; bool get isForPlanning; bool get isForReflection; RetrospectionCategory? get retrospectionCategory;
/// Create a copy of GuidedJournalQuestionSetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidedJournalQuestionSetDtoCopyWith<GuidedJournalQuestionSetDto> get copyWith => _$GuidedJournalQuestionSetDtoCopyWithImpl<GuidedJournalQuestionSetDto>(this as GuidedJournalQuestionSetDto, _$identity);

  /// Serializes this GuidedJournalQuestionSetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidedJournalQuestionSetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.questions, questions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other.targetedTimePeriodTypes, targetedTimePeriodTypes)&&(identical(other.isForPlanning, isForPlanning) || other.isForPlanning == isForPlanning)&&(identical(other.isForReflection, isForReflection) || other.isForReflection == isForReflection)&&(identical(other.retrospectionCategory, retrospectionCategory) || other.retrospectionCategory == retrospectionCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(questions),createdAt,updatedAt,isDeleted,description,imagePath,const DeepCollectionEquality().hash(targetedTimePeriodTypes),isForPlanning,isForReflection,retrospectionCategory);

@override
String toString() {
  return 'GuidedJournalQuestionSetDto(id: $id, name: $name, questions: $questions, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, description: $description, imagePath: $imagePath, targetedTimePeriodTypes: $targetedTimePeriodTypes, isForPlanning: $isForPlanning, isForReflection: $isForReflection, retrospectionCategory: $retrospectionCategory)';
}


}

/// @nodoc
abstract mixin class $GuidedJournalQuestionSetDtoCopyWith<$Res>  {
  factory $GuidedJournalQuestionSetDtoCopyWith(GuidedJournalQuestionSetDto value, $Res Function(GuidedJournalQuestionSetDto) _then) = _$GuidedJournalQuestionSetDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<String> questions, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? description, String? imagePath, List<String>? targetedTimePeriodTypes, bool isForPlanning, bool isForReflection, RetrospectionCategory? retrospectionCategory
});




}
/// @nodoc
class _$GuidedJournalQuestionSetDtoCopyWithImpl<$Res>
    implements $GuidedJournalQuestionSetDtoCopyWith<$Res> {
  _$GuidedJournalQuestionSetDtoCopyWithImpl(this._self, this._then);

  final GuidedJournalQuestionSetDto _self;
  final $Res Function(GuidedJournalQuestionSetDto) _then;

/// Create a copy of GuidedJournalQuestionSetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? questions = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? description = freezed,Object? imagePath = freezed,Object? targetedTimePeriodTypes = freezed,Object? isForPlanning = null,Object? isForReflection = null,Object? retrospectionCategory = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,targetedTimePeriodTypes: freezed == targetedTimePeriodTypes ? _self.targetedTimePeriodTypes : targetedTimePeriodTypes // ignore: cast_nullable_to_non_nullable
as List<String>?,isForPlanning: null == isForPlanning ? _self.isForPlanning : isForPlanning // ignore: cast_nullable_to_non_nullable
as bool,isForReflection: null == isForReflection ? _self.isForReflection : isForReflection // ignore: cast_nullable_to_non_nullable
as bool,retrospectionCategory: freezed == retrospectionCategory ? _self.retrospectionCategory : retrospectionCategory // ignore: cast_nullable_to_non_nullable
as RetrospectionCategory?,
  ));
}

}


/// Adds pattern-matching-related methods to [GuidedJournalQuestionSetDto].
extension GuidedJournalQuestionSetDtoPatterns on GuidedJournalQuestionSetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuidedJournalQuestionSetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuidedJournalQuestionSetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuidedJournalQuestionSetDto value)  $default,){
final _that = this;
switch (_that) {
case _GuidedJournalQuestionSetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuidedJournalQuestionSetDto value)?  $default,){
final _that = this;
switch (_that) {
case _GuidedJournalQuestionSetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<String> questions,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? description,  String? imagePath,  List<String>? targetedTimePeriodTypes,  bool isForPlanning,  bool isForReflection,  RetrospectionCategory? retrospectionCategory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuidedJournalQuestionSetDto() when $default != null:
return $default(_that.id,_that.name,_that.questions,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.description,_that.imagePath,_that.targetedTimePeriodTypes,_that.isForPlanning,_that.isForReflection,_that.retrospectionCategory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<String> questions,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? description,  String? imagePath,  List<String>? targetedTimePeriodTypes,  bool isForPlanning,  bool isForReflection,  RetrospectionCategory? retrospectionCategory)  $default,) {final _that = this;
switch (_that) {
case _GuidedJournalQuestionSetDto():
return $default(_that.id,_that.name,_that.questions,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.description,_that.imagePath,_that.targetedTimePeriodTypes,_that.isForPlanning,_that.isForReflection,_that.retrospectionCategory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<String> questions,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? description,  String? imagePath,  List<String>? targetedTimePeriodTypes,  bool isForPlanning,  bool isForReflection,  RetrospectionCategory? retrospectionCategory)?  $default,) {final _that = this;
switch (_that) {
case _GuidedJournalQuestionSetDto() when $default != null:
return $default(_that.id,_that.name,_that.questions,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.description,_that.imagePath,_that.targetedTimePeriodTypes,_that.isForPlanning,_that.isForReflection,_that.retrospectionCategory);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuidedJournalQuestionSetDto implements GuidedJournalQuestionSetDto {
  const _GuidedJournalQuestionSetDto({required this.id, required this.name, required final  List<String> questions, required this.createdAt, required this.updatedAt, required this.isDeleted, this.description, this.imagePath, final  List<String>? targetedTimePeriodTypes, this.isForPlanning = false, this.isForReflection = false, this.retrospectionCategory}): _questions = questions,_targetedTimePeriodTypes = targetedTimePeriodTypes;
  factory _GuidedJournalQuestionSetDto.fromJson(Map<String, dynamic> json) => _$GuidedJournalQuestionSetDtoFromJson(json);

@override final  String id;
@override final  String name;
 final  List<String> _questions;
@override List<String> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? description;
@override final  String? imagePath;
 final  List<String>? _targetedTimePeriodTypes;
@override List<String>? get targetedTimePeriodTypes {
  final value = _targetedTimePeriodTypes;
  if (value == null) return null;
  if (_targetedTimePeriodTypes is EqualUnmodifiableListView) return _targetedTimePeriodTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool isForPlanning;
@override@JsonKey() final  bool isForReflection;
@override final  RetrospectionCategory? retrospectionCategory;

/// Create a copy of GuidedJournalQuestionSetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuidedJournalQuestionSetDtoCopyWith<_GuidedJournalQuestionSetDto> get copyWith => __$GuidedJournalQuestionSetDtoCopyWithImpl<_GuidedJournalQuestionSetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuidedJournalQuestionSetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuidedJournalQuestionSetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._questions, _questions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.description, description) || other.description == description)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other._targetedTimePeriodTypes, _targetedTimePeriodTypes)&&(identical(other.isForPlanning, isForPlanning) || other.isForPlanning == isForPlanning)&&(identical(other.isForReflection, isForReflection) || other.isForReflection == isForReflection)&&(identical(other.retrospectionCategory, retrospectionCategory) || other.retrospectionCategory == retrospectionCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_questions),createdAt,updatedAt,isDeleted,description,imagePath,const DeepCollectionEquality().hash(_targetedTimePeriodTypes),isForPlanning,isForReflection,retrospectionCategory);

@override
String toString() {
  return 'GuidedJournalQuestionSetDto(id: $id, name: $name, questions: $questions, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, description: $description, imagePath: $imagePath, targetedTimePeriodTypes: $targetedTimePeriodTypes, isForPlanning: $isForPlanning, isForReflection: $isForReflection, retrospectionCategory: $retrospectionCategory)';
}


}

/// @nodoc
abstract mixin class _$GuidedJournalQuestionSetDtoCopyWith<$Res> implements $GuidedJournalQuestionSetDtoCopyWith<$Res> {
  factory _$GuidedJournalQuestionSetDtoCopyWith(_GuidedJournalQuestionSetDto value, $Res Function(_GuidedJournalQuestionSetDto) _then) = __$GuidedJournalQuestionSetDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<String> questions, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? description, String? imagePath, List<String>? targetedTimePeriodTypes, bool isForPlanning, bool isForReflection, RetrospectionCategory? retrospectionCategory
});




}
/// @nodoc
class __$GuidedJournalQuestionSetDtoCopyWithImpl<$Res>
    implements _$GuidedJournalQuestionSetDtoCopyWith<$Res> {
  __$GuidedJournalQuestionSetDtoCopyWithImpl(this._self, this._then);

  final _GuidedJournalQuestionSetDto _self;
  final $Res Function(_GuidedJournalQuestionSetDto) _then;

/// Create a copy of GuidedJournalQuestionSetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? questions = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? description = freezed,Object? imagePath = freezed,Object? targetedTimePeriodTypes = freezed,Object? isForPlanning = null,Object? isForReflection = null,Object? retrospectionCategory = freezed,}) {
  return _then(_GuidedJournalQuestionSetDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,targetedTimePeriodTypes: freezed == targetedTimePeriodTypes ? _self._targetedTimePeriodTypes : targetedTimePeriodTypes // ignore: cast_nullable_to_non_nullable
as List<String>?,isForPlanning: null == isForPlanning ? _self.isForPlanning : isForPlanning // ignore: cast_nullable_to_non_nullable
as bool,isForReflection: null == isForReflection ? _self.isForReflection : isForReflection // ignore: cast_nullable_to_non_nullable
as bool,retrospectionCategory: freezed == retrospectionCategory ? _self.retrospectionCategory : retrospectionCategory // ignore: cast_nullable_to_non_nullable
as RetrospectionCategory?,
  ));
}


}

// dart format on
