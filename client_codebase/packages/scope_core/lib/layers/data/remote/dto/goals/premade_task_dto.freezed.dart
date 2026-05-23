// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_task_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeTaskDto {

 String get id; String get name; String get description; String get premadeGoalId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get parentPremadeTaskId; int get sortOrder;
/// Create a copy of PremadeTaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeTaskDtoCopyWith<PremadeTaskDto> get copyWith => _$PremadeTaskDtoCopyWithImpl<PremadeTaskDto>(this as PremadeTaskDto, _$identity);

  /// Serializes this PremadeTaskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeTaskDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.parentPremadeTaskId, parentPremadeTaskId) || other.parentPremadeTaskId == parentPremadeTaskId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,premadeGoalId,createdAt,updatedAt,isDeleted,parentPremadeTaskId,sortOrder);

@override
String toString() {
  return 'PremadeTaskDto(id: $id, name: $name, description: $description, premadeGoalId: $premadeGoalId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, parentPremadeTaskId: $parentPremadeTaskId, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $PremadeTaskDtoCopyWith<$Res>  {
  factory $PremadeTaskDtoCopyWith(PremadeTaskDto value, $Res Function(PremadeTaskDto) _then) = _$PremadeTaskDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String premadeGoalId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? parentPremadeTaskId, int sortOrder
});




}
/// @nodoc
class _$PremadeTaskDtoCopyWithImpl<$Res>
    implements $PremadeTaskDtoCopyWith<$Res> {
  _$PremadeTaskDtoCopyWithImpl(this._self, this._then);

  final PremadeTaskDto _self;
  final $Res Function(PremadeTaskDto) _then;

/// Create a copy of PremadeTaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? premadeGoalId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? parentPremadeTaskId = freezed,Object? sortOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,parentPremadeTaskId: freezed == parentPremadeTaskId ? _self.parentPremadeTaskId : parentPremadeTaskId // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeTaskDto].
extension PremadeTaskDtoPatterns on PremadeTaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeTaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeTaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeTaskDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeTaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeTaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeTaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String premadeGoalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? parentPremadeTaskId,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeTaskDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.premadeGoalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.parentPremadeTaskId,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String premadeGoalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? parentPremadeTaskId,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _PremadeTaskDto():
return $default(_that.id,_that.name,_that.description,_that.premadeGoalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.parentPremadeTaskId,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String premadeGoalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? parentPremadeTaskId,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _PremadeTaskDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.premadeGoalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.parentPremadeTaskId,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeTaskDto implements PremadeTaskDto {
  const _PremadeTaskDto({required this.id, required this.name, required this.description, required this.premadeGoalId, required this.createdAt, required this.updatedAt, required this.isDeleted, this.parentPremadeTaskId, this.sortOrder = 0});
  factory _PremadeTaskDto.fromJson(Map<String, dynamic> json) => _$PremadeTaskDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String premadeGoalId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? parentPremadeTaskId;
@override@JsonKey() final  int sortOrder;

/// Create a copy of PremadeTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeTaskDtoCopyWith<_PremadeTaskDto> get copyWith => __$PremadeTaskDtoCopyWithImpl<_PremadeTaskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeTaskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeTaskDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.parentPremadeTaskId, parentPremadeTaskId) || other.parentPremadeTaskId == parentPremadeTaskId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,premadeGoalId,createdAt,updatedAt,isDeleted,parentPremadeTaskId,sortOrder);

@override
String toString() {
  return 'PremadeTaskDto(id: $id, name: $name, description: $description, premadeGoalId: $premadeGoalId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, parentPremadeTaskId: $parentPremadeTaskId, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$PremadeTaskDtoCopyWith<$Res> implements $PremadeTaskDtoCopyWith<$Res> {
  factory _$PremadeTaskDtoCopyWith(_PremadeTaskDto value, $Res Function(_PremadeTaskDto) _then) = __$PremadeTaskDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String premadeGoalId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? parentPremadeTaskId, int sortOrder
});




}
/// @nodoc
class __$PremadeTaskDtoCopyWithImpl<$Res>
    implements _$PremadeTaskDtoCopyWith<$Res> {
  __$PremadeTaskDtoCopyWithImpl(this._self, this._then);

  final _PremadeTaskDto _self;
  final $Res Function(_PremadeTaskDto) _then;

/// Create a copy of PremadeTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? premadeGoalId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? parentPremadeTaskId = freezed,Object? sortOrder = null,}) {
  return _then(_PremadeTaskDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,parentPremadeTaskId: freezed == parentPremadeTaskId ? _self.parentPremadeTaskId : parentPremadeTaskId // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
