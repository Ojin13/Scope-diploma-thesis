// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_goal_connection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskGoalConnection {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get goalId; String get taskId; bool get isDeleted;
/// Create a copy of TaskGoalConnection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskGoalConnectionCopyWith<TaskGoalConnection> get copyWith => _$TaskGoalConnectionCopyWithImpl<TaskGoalConnection>(this as TaskGoalConnection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskGoalConnection&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,goalId,taskId,isDeleted);

@override
String toString() {
  return 'TaskGoalConnection(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, goalId: $goalId, taskId: $taskId, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $TaskGoalConnectionCopyWith<$Res>  {
  factory $TaskGoalConnectionCopyWith(TaskGoalConnection value, $Res Function(TaskGoalConnection) _then) = _$TaskGoalConnectionCopyWithImpl;
@useResult
$Res call({
 String id, String goalId, String taskId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$TaskGoalConnectionCopyWithImpl<$Res>
    implements $TaskGoalConnectionCopyWith<$Res> {
  _$TaskGoalConnectionCopyWithImpl(this._self, this._then);

  final TaskGoalConnection _self;
  final $Res Function(TaskGoalConnection) _then;

/// Create a copy of TaskGoalConnection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? goalId = null,Object? taskId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskGoalConnection].
extension TaskGoalConnectionPatterns on TaskGoalConnection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskGoalConnection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskGoalConnection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskGoalConnection value)  $default,){
final _that = this;
switch (_that) {
case _TaskGoalConnection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskGoalConnection value)?  $default,){
final _that = this;
switch (_that) {
case _TaskGoalConnection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String goalId,  String taskId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskGoalConnection() when $default != null:
return $default(_that.id,_that.goalId,_that.taskId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String goalId,  String taskId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _TaskGoalConnection():
return $default(_that.id,_that.goalId,_that.taskId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String goalId,  String taskId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _TaskGoalConnection() when $default != null:
return $default(_that.id,_that.goalId,_that.taskId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _TaskGoalConnection extends TaskGoalConnection {
   _TaskGoalConnection({required this.id, required this.goalId, required this.taskId, this.isDeleted = false, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String goalId;
@override final  String taskId;
@override@JsonKey() final  bool isDeleted;

/// Create a copy of TaskGoalConnection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskGoalConnectionCopyWith<_TaskGoalConnection> get copyWith => __$TaskGoalConnectionCopyWithImpl<_TaskGoalConnection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskGoalConnection&&(identical(other.id, id) || other.id == id)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,goalId,taskId,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'TaskGoalConnection(id: $id, goalId: $goalId, taskId: $taskId, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$TaskGoalConnectionCopyWith<$Res> implements $TaskGoalConnectionCopyWith<$Res> {
  factory _$TaskGoalConnectionCopyWith(_TaskGoalConnection value, $Res Function(_TaskGoalConnection) _then) = __$TaskGoalConnectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String goalId, String taskId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$TaskGoalConnectionCopyWithImpl<$Res>
    implements _$TaskGoalConnectionCopyWith<$Res> {
  __$TaskGoalConnectionCopyWithImpl(this._self, this._then);

  final _TaskGoalConnection _self;
  final $Res Function(_TaskGoalConnection) _then;

/// Create a copy of TaskGoalConnection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? goalId = null,Object? taskId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_TaskGoalConnection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
