// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_goal_connector_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskGoalConnectorDto {

 String get id; String get goalId; String get taskId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of TaskGoalConnectorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskGoalConnectorDtoCopyWith<TaskGoalConnectorDto> get copyWith => _$TaskGoalConnectorDtoCopyWithImpl<TaskGoalConnectorDto>(this as TaskGoalConnectorDto, _$identity);

  /// Serializes this TaskGoalConnectorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskGoalConnectorDto&&(identical(other.id, id) || other.id == id)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,goalId,taskId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'TaskGoalConnectorDto(id: $id, goalId: $goalId, taskId: $taskId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $TaskGoalConnectorDtoCopyWith<$Res>  {
  factory $TaskGoalConnectorDtoCopyWith(TaskGoalConnectorDto value, $Res Function(TaskGoalConnectorDto) _then) = _$TaskGoalConnectorDtoCopyWithImpl;
@useResult
$Res call({
 String id, String goalId, String taskId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$TaskGoalConnectorDtoCopyWithImpl<$Res>
    implements $TaskGoalConnectorDtoCopyWith<$Res> {
  _$TaskGoalConnectorDtoCopyWithImpl(this._self, this._then);

  final TaskGoalConnectorDto _self;
  final $Res Function(TaskGoalConnectorDto) _then;

/// Create a copy of TaskGoalConnectorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? goalId = null,Object? taskId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskGoalConnectorDto].
extension TaskGoalConnectorDtoPatterns on TaskGoalConnectorDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskGoalConnectorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskGoalConnectorDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskGoalConnectorDto value)  $default,){
final _that = this;
switch (_that) {
case _TaskGoalConnectorDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskGoalConnectorDto value)?  $default,){
final _that = this;
switch (_that) {
case _TaskGoalConnectorDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String goalId,  String taskId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskGoalConnectorDto() when $default != null:
return $default(_that.id,_that.goalId,_that.taskId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String goalId,  String taskId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _TaskGoalConnectorDto():
return $default(_that.id,_that.goalId,_that.taskId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String goalId,  String taskId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _TaskGoalConnectorDto() when $default != null:
return $default(_that.id,_that.goalId,_that.taskId,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskGoalConnectorDto implements TaskGoalConnectorDto {
  const _TaskGoalConnectorDto({required this.id, required this.goalId, required this.taskId, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _TaskGoalConnectorDto.fromJson(Map<String, dynamic> json) => _$TaskGoalConnectorDtoFromJson(json);

@override final  String id;
@override final  String goalId;
@override final  String taskId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of TaskGoalConnectorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskGoalConnectorDtoCopyWith<_TaskGoalConnectorDto> get copyWith => __$TaskGoalConnectorDtoCopyWithImpl<_TaskGoalConnectorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskGoalConnectorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskGoalConnectorDto&&(identical(other.id, id) || other.id == id)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,goalId,taskId,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'TaskGoalConnectorDto(id: $id, goalId: $goalId, taskId: $taskId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$TaskGoalConnectorDtoCopyWith<$Res> implements $TaskGoalConnectorDtoCopyWith<$Res> {
  factory _$TaskGoalConnectorDtoCopyWith(_TaskGoalConnectorDto value, $Res Function(_TaskGoalConnectorDto) _then) = __$TaskGoalConnectorDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String goalId, String taskId, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$TaskGoalConnectorDtoCopyWithImpl<$Res>
    implements _$TaskGoalConnectorDtoCopyWith<$Res> {
  __$TaskGoalConnectorDtoCopyWithImpl(this._self, this._then);

  final _TaskGoalConnectorDto _self;
  final $Res Function(_TaskGoalConnectorDto) _then;

/// Create a copy of TaskGoalConnectorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? goalId = null,Object? taskId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_TaskGoalConnectorDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
