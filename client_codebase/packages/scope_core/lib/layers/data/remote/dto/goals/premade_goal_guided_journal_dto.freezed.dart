// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal_guided_journal_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeGoalGuidedJournalDto {

 String get id; String get premadeGoalId; String get guidedJournalQuestionSetId; bool get isRequired; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of PremadeGoalGuidedJournalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalGuidedJournalDtoCopyWith<PremadeGoalGuidedJournalDto> get copyWith => _$PremadeGoalGuidedJournalDtoCopyWithImpl<PremadeGoalGuidedJournalDto>(this as PremadeGoalGuidedJournalDto, _$identity);

  /// Serializes this PremadeGoalGuidedJournalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalGuidedJournalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeGoalId,guidedJournalQuestionSetId,isRequired,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'PremadeGoalGuidedJournalDto(id: $id, premadeGoalId: $premadeGoalId, guidedJournalQuestionSetId: $guidedJournalQuestionSetId, isRequired: $isRequired, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalGuidedJournalDtoCopyWith<$Res>  {
  factory $PremadeGoalGuidedJournalDtoCopyWith(PremadeGoalGuidedJournalDto value, $Res Function(PremadeGoalGuidedJournalDto) _then) = _$PremadeGoalGuidedJournalDtoCopyWithImpl;
@useResult
$Res call({
 String id, String premadeGoalId, String guidedJournalQuestionSetId, bool isRequired, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$PremadeGoalGuidedJournalDtoCopyWithImpl<$Res>
    implements $PremadeGoalGuidedJournalDtoCopyWith<$Res> {
  _$PremadeGoalGuidedJournalDtoCopyWithImpl(this._self, this._then);

  final PremadeGoalGuidedJournalDto _self;
  final $Res Function(PremadeGoalGuidedJournalDto) _then;

/// Create a copy of PremadeGoalGuidedJournalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeGoalId = null,Object? guidedJournalQuestionSetId = null,Object? isRequired = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,guidedJournalQuestionSetId: null == guidedJournalQuestionSetId ? _self.guidedJournalQuestionSetId : guidedJournalQuestionSetId // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeGoalGuidedJournalDto].
extension PremadeGoalGuidedJournalDtoPatterns on PremadeGoalGuidedJournalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoalGuidedJournalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoalGuidedJournalDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoalGuidedJournalDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeGoalId,  String guidedJournalQuestionSetId,  bool isRequired,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournalDto() when $default != null:
return $default(_that.id,_that.premadeGoalId,_that.guidedJournalQuestionSetId,_that.isRequired,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeGoalId,  String guidedJournalQuestionSetId,  bool isRequired,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournalDto():
return $default(_that.id,_that.premadeGoalId,_that.guidedJournalQuestionSetId,_that.isRequired,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeGoalId,  String guidedJournalQuestionSetId,  bool isRequired,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalGuidedJournalDto() when $default != null:
return $default(_that.id,_that.premadeGoalId,_that.guidedJournalQuestionSetId,_that.isRequired,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeGoalGuidedJournalDto implements PremadeGoalGuidedJournalDto {
  const _PremadeGoalGuidedJournalDto({required this.id, required this.premadeGoalId, required this.guidedJournalQuestionSetId, required this.isRequired, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _PremadeGoalGuidedJournalDto.fromJson(Map<String, dynamic> json) => _$PremadeGoalGuidedJournalDtoFromJson(json);

@override final  String id;
@override final  String premadeGoalId;
@override final  String guidedJournalQuestionSetId;
@override final  bool isRequired;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of PremadeGoalGuidedJournalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalGuidedJournalDtoCopyWith<_PremadeGoalGuidedJournalDto> get copyWith => __$PremadeGoalGuidedJournalDtoCopyWithImpl<_PremadeGoalGuidedJournalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeGoalGuidedJournalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoalGuidedJournalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.guidedJournalQuestionSetId, guidedJournalQuestionSetId) || other.guidedJournalQuestionSetId == guidedJournalQuestionSetId)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeGoalId,guidedJournalQuestionSetId,isRequired,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'PremadeGoalGuidedJournalDto(id: $id, premadeGoalId: $premadeGoalId, guidedJournalQuestionSetId: $guidedJournalQuestionSetId, isRequired: $isRequired, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalGuidedJournalDtoCopyWith<$Res> implements $PremadeGoalGuidedJournalDtoCopyWith<$Res> {
  factory _$PremadeGoalGuidedJournalDtoCopyWith(_PremadeGoalGuidedJournalDto value, $Res Function(_PremadeGoalGuidedJournalDto) _then) = __$PremadeGoalGuidedJournalDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeGoalId, String guidedJournalQuestionSetId, bool isRequired, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$PremadeGoalGuidedJournalDtoCopyWithImpl<$Res>
    implements _$PremadeGoalGuidedJournalDtoCopyWith<$Res> {
  __$PremadeGoalGuidedJournalDtoCopyWithImpl(this._self, this._then);

  final _PremadeGoalGuidedJournalDto _self;
  final $Res Function(_PremadeGoalGuidedJournalDto) _then;

/// Create a copy of PremadeGoalGuidedJournalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeGoalId = null,Object? guidedJournalQuestionSetId = null,Object? isRequired = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_PremadeGoalGuidedJournalDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,guidedJournalQuestionSetId: null == guidedJournalQuestionSetId ? _self.guidedJournalQuestionSetId : guidedJournalQuestionSetId // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
