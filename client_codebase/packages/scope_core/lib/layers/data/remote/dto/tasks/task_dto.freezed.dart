// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskDto {

 String get id; String get name; String get description; bool get isCompleted; String get timePeriodId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; TaskPriorityType? get priority; int? get difficulty; String? get parentTaskId; String? get projectId;// Set when the task was cloned from a premade template. Cleared
// server-side (FK SetNull) when that template goes away.
 String? get premadeTaskId; int get sortOrder;
/// Create a copy of TaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskDtoCopyWith<TaskDto> get copyWith => _$TaskDtoCopyWithImpl<TaskDto>(this as TaskDto, _$identity);

  /// Serializes this TaskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.timePeriodId, timePeriodId) || other.timePeriodId == timePeriodId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.parentTaskId, parentTaskId) || other.parentTaskId == parentTaskId)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.premadeTaskId, premadeTaskId) || other.premadeTaskId == premadeTaskId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,isCompleted,timePeriodId,createdAt,updatedAt,isDeleted,priority,difficulty,parentTaskId,projectId,premadeTaskId,sortOrder);

@override
String toString() {
  return 'TaskDto(id: $id, name: $name, description: $description, isCompleted: $isCompleted, timePeriodId: $timePeriodId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, priority: $priority, difficulty: $difficulty, parentTaskId: $parentTaskId, projectId: $projectId, premadeTaskId: $premadeTaskId, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $TaskDtoCopyWith<$Res>  {
  factory $TaskDtoCopyWith(TaskDto value, $Res Function(TaskDto) _then) = _$TaskDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, bool isCompleted, String timePeriodId, DateTime createdAt, DateTime updatedAt, bool isDeleted, TaskPriorityType? priority, int? difficulty, String? parentTaskId, String? projectId, String? premadeTaskId, int sortOrder
});




}
/// @nodoc
class _$TaskDtoCopyWithImpl<$Res>
    implements $TaskDtoCopyWith<$Res> {
  _$TaskDtoCopyWithImpl(this._self, this._then);

  final TaskDto _self;
  final $Res Function(TaskDto) _then;

/// Create a copy of TaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isCompleted = null,Object? timePeriodId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? priority = freezed,Object? difficulty = freezed,Object? parentTaskId = freezed,Object? projectId = freezed,Object? premadeTaskId = freezed,Object? sortOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,timePeriodId: null == timePeriodId ? _self.timePeriodId : timePeriodId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriorityType?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,parentTaskId: freezed == parentTaskId ? _self.parentTaskId : parentTaskId // ignore: cast_nullable_to_non_nullable
as String?,projectId: freezed == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String?,premadeTaskId: freezed == premadeTaskId ? _self.premadeTaskId : premadeTaskId // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskDto].
extension TaskDtoPatterns on TaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskDto value)  $default,){
final _that = this;
switch (_that) {
case _TaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _TaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isCompleted,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  TaskPriorityType? priority,  int? difficulty,  String? parentTaskId,  String? projectId,  String? premadeTaskId,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isCompleted,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.priority,_that.difficulty,_that.parentTaskId,_that.projectId,_that.premadeTaskId,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isCompleted,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  TaskPriorityType? priority,  int? difficulty,  String? parentTaskId,  String? projectId,  String? premadeTaskId,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _TaskDto():
return $default(_that.id,_that.name,_that.description,_that.isCompleted,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.priority,_that.difficulty,_that.parentTaskId,_that.projectId,_that.premadeTaskId,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  bool isCompleted,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  TaskPriorityType? priority,  int? difficulty,  String? parentTaskId,  String? projectId,  String? premadeTaskId,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _TaskDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isCompleted,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.priority,_that.difficulty,_that.parentTaskId,_that.projectId,_that.premadeTaskId,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskDto implements TaskDto {
  const _TaskDto({required this.id, required this.name, required this.description, required this.isCompleted, required this.timePeriodId, required this.createdAt, required this.updatedAt, required this.isDeleted, this.priority, this.difficulty, this.parentTaskId, this.projectId, this.premadeTaskId, this.sortOrder = 0});
  factory _TaskDto.fromJson(Map<String, dynamic> json) => _$TaskDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  bool isCompleted;
@override final  String timePeriodId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  TaskPriorityType? priority;
@override final  int? difficulty;
@override final  String? parentTaskId;
@override final  String? projectId;
// Set when the task was cloned from a premade template. Cleared
// server-side (FK SetNull) when that template goes away.
@override final  String? premadeTaskId;
@override@JsonKey() final  int sortOrder;

/// Create a copy of TaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskDtoCopyWith<_TaskDto> get copyWith => __$TaskDtoCopyWithImpl<_TaskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.timePeriodId, timePeriodId) || other.timePeriodId == timePeriodId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.parentTaskId, parentTaskId) || other.parentTaskId == parentTaskId)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.premadeTaskId, premadeTaskId) || other.premadeTaskId == premadeTaskId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,isCompleted,timePeriodId,createdAt,updatedAt,isDeleted,priority,difficulty,parentTaskId,projectId,premadeTaskId,sortOrder);

@override
String toString() {
  return 'TaskDto(id: $id, name: $name, description: $description, isCompleted: $isCompleted, timePeriodId: $timePeriodId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, priority: $priority, difficulty: $difficulty, parentTaskId: $parentTaskId, projectId: $projectId, premadeTaskId: $premadeTaskId, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$TaskDtoCopyWith<$Res> implements $TaskDtoCopyWith<$Res> {
  factory _$TaskDtoCopyWith(_TaskDto value, $Res Function(_TaskDto) _then) = __$TaskDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, bool isCompleted, String timePeriodId, DateTime createdAt, DateTime updatedAt, bool isDeleted, TaskPriorityType? priority, int? difficulty, String? parentTaskId, String? projectId, String? premadeTaskId, int sortOrder
});




}
/// @nodoc
class __$TaskDtoCopyWithImpl<$Res>
    implements _$TaskDtoCopyWith<$Res> {
  __$TaskDtoCopyWithImpl(this._self, this._then);

  final _TaskDto _self;
  final $Res Function(_TaskDto) _then;

/// Create a copy of TaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isCompleted = null,Object? timePeriodId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? priority = freezed,Object? difficulty = freezed,Object? parentTaskId = freezed,Object? projectId = freezed,Object? premadeTaskId = freezed,Object? sortOrder = null,}) {
  return _then(_TaskDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,timePeriodId: null == timePeriodId ? _self.timePeriodId : timePeriodId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriorityType?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,parentTaskId: freezed == parentTaskId ? _self.parentTaskId : parentTaskId // ignore: cast_nullable_to_non_nullable
as String?,projectId: freezed == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String?,premadeTaskId: freezed == premadeTaskId ? _self.premadeTaskId : premadeTaskId // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
