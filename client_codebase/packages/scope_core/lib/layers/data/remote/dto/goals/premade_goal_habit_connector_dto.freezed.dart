// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal_habit_connector_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeGoalHabitConnectorDto {

 String get id; String get premadeGoalId; String get premadeHabitId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of PremadeGoalHabitConnectorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalHabitConnectorDtoCopyWith<PremadeGoalHabitConnectorDto> get copyWith => _$PremadeGoalHabitConnectorDtoCopyWithImpl<PremadeGoalHabitConnectorDto>(this as PremadeGoalHabitConnectorDto, _$identity);

  /// Serializes this PremadeGoalHabitConnectorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalHabitConnectorDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeGoalId,premadeHabitId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'PremadeGoalHabitConnectorDto(id: $id, premadeGoalId: $premadeGoalId, premadeHabitId: $premadeHabitId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalHabitConnectorDtoCopyWith<$Res>  {
  factory $PremadeGoalHabitConnectorDtoCopyWith(PremadeGoalHabitConnectorDto value, $Res Function(PremadeGoalHabitConnectorDto) _then) = _$PremadeGoalHabitConnectorDtoCopyWithImpl;
@useResult
$Res call({
 String id, String premadeGoalId, String premadeHabitId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$PremadeGoalHabitConnectorDtoCopyWithImpl<$Res>
    implements $PremadeGoalHabitConnectorDtoCopyWith<$Res> {
  _$PremadeGoalHabitConnectorDtoCopyWithImpl(this._self, this._then);

  final PremadeGoalHabitConnectorDto _self;
  final $Res Function(PremadeGoalHabitConnectorDto) _then;

/// Create a copy of PremadeGoalHabitConnectorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeGoalId = null,Object? premadeHabitId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeGoalHabitConnectorDto].
extension PremadeGoalHabitConnectorDtoPatterns on PremadeGoalHabitConnectorDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoalHabitConnectorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoalHabitConnectorDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoalHabitConnectorDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalHabitConnectorDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoalHabitConnectorDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalHabitConnectorDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeGoalId,  String premadeHabitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoalHabitConnectorDto() when $default != null:
return $default(_that.id,_that.premadeGoalId,_that.premadeHabitId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeGoalId,  String premadeHabitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalHabitConnectorDto():
return $default(_that.id,_that.premadeGoalId,_that.premadeHabitId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeGoalId,  String premadeHabitId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalHabitConnectorDto() when $default != null:
return $default(_that.id,_that.premadeGoalId,_that.premadeHabitId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeGoalHabitConnectorDto implements PremadeGoalHabitConnectorDto {
  const _PremadeGoalHabitConnectorDto({required this.id, required this.premadeGoalId, required this.premadeHabitId, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _PremadeGoalHabitConnectorDto.fromJson(Map<String, dynamic> json) => _$PremadeGoalHabitConnectorDtoFromJson(json);

@override final  String id;
@override final  String premadeGoalId;
@override final  String premadeHabitId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of PremadeGoalHabitConnectorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalHabitConnectorDtoCopyWith<_PremadeGoalHabitConnectorDto> get copyWith => __$PremadeGoalHabitConnectorDtoCopyWithImpl<_PremadeGoalHabitConnectorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeGoalHabitConnectorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoalHabitConnectorDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeGoalId,premadeHabitId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'PremadeGoalHabitConnectorDto(id: $id, premadeGoalId: $premadeGoalId, premadeHabitId: $premadeHabitId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalHabitConnectorDtoCopyWith<$Res> implements $PremadeGoalHabitConnectorDtoCopyWith<$Res> {
  factory _$PremadeGoalHabitConnectorDtoCopyWith(_PremadeGoalHabitConnectorDto value, $Res Function(_PremadeGoalHabitConnectorDto) _then) = __$PremadeGoalHabitConnectorDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeGoalId, String premadeHabitId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$PremadeGoalHabitConnectorDtoCopyWithImpl<$Res>
    implements _$PremadeGoalHabitConnectorDtoCopyWith<$Res> {
  __$PremadeGoalHabitConnectorDtoCopyWithImpl(this._self, this._then);

  final _PremadeGoalHabitConnectorDto _self;
  final $Res Function(_PremadeGoalHabitConnectorDto) _then;

/// Create a copy of PremadeGoalHabitConnectorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeGoalId = null,Object? premadeHabitId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_PremadeGoalHabitConnectorDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
