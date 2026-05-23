// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Task {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; bool get isCompleted; Task? get parentTask; List<Task> get subTasks; TimePeriod get timePeriod; bool get isDeleted; TaskPriorityType? get priority; int? get difficulty; Goal? get linkedGoal; Project? get project;// set when cloned from a premade template, so task detail renders read-only.
// goes null via FK setNull when the template is deleted.
 String? get premadeTaskId; int get sortOrder;
/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskCopyWith<Task> get copyWith => _$TaskCopyWithImpl<Task>(this as Task, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Task&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.parentTask, parentTask) || other.parentTask == parentTask)&&const DeepCollectionEquality().equals(other.subTasks, subTasks)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.linkedGoal, linkedGoal) || other.linkedGoal == linkedGoal)&&(identical(other.project, project) || other.project == project)&&(identical(other.premadeTaskId, premadeTaskId) || other.premadeTaskId == premadeTaskId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,description,isCompleted,parentTask,const DeepCollectionEquality().hash(subTasks),timePeriod,isDeleted,priority,difficulty,linkedGoal,project,premadeTaskId,sortOrder);

@override
String toString() {
  return 'Task(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, isCompleted: $isCompleted, parentTask: $parentTask, subTasks: $subTasks, timePeriod: $timePeriod, isDeleted: $isDeleted, priority: $priority, difficulty: $difficulty, linkedGoal: $linkedGoal, project: $project, premadeTaskId: $premadeTaskId, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $TaskCopyWith<$Res>  {
  factory $TaskCopyWith(Task value, $Res Function(Task) _then) = _$TaskCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, bool isCompleted, Task? parentTask, List<Task> subTasks, TimePeriod timePeriod, bool isDeleted, TaskPriorityType? priority, int? difficulty, Goal? linkedGoal, Project? project, String? premadeTaskId, int sortOrder, DateTime? createdAt, DateTime? updatedAtUtc
});


$TaskCopyWith<$Res>? get parentTask;$TimePeriodCopyWith<$Res> get timePeriod;$GoalCopyWith<$Res>? get linkedGoal;$ProjectCopyWith<$Res>? get project;

}
/// @nodoc
class _$TaskCopyWithImpl<$Res>
    implements $TaskCopyWith<$Res> {
  _$TaskCopyWithImpl(this._self, this._then);

  final Task _self;
  final $Res Function(Task) _then;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isCompleted = null,Object? parentTask = freezed,Object? subTasks = null,Object? timePeriod = null,Object? isDeleted = null,Object? priority = freezed,Object? difficulty = freezed,Object? linkedGoal = freezed,Object? project = freezed,Object? premadeTaskId = freezed,Object? sortOrder = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,parentTask: freezed == parentTask ? _self.parentTask : parentTask // ignore: cast_nullable_to_non_nullable
as Task?,subTasks: null == subTasks ? _self.subTasks : subTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriorityType?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,linkedGoal: freezed == linkedGoal ? _self.linkedGoal : linkedGoal // ignore: cast_nullable_to_non_nullable
as Goal?,project: freezed == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as Project?,premadeTaskId: freezed == premadeTaskId ? _self.premadeTaskId : premadeTaskId // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskCopyWith<$Res>? get parentTask {
    if (_self.parentTask == null) {
    return null;
  }

  return $TaskCopyWith<$Res>(_self.parentTask!, (value) {
    return _then(_self.copyWith(parentTask: value));
  });
}/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res>? get linkedGoal {
    if (_self.linkedGoal == null) {
    return null;
  }

  return $GoalCopyWith<$Res>(_self.linkedGoal!, (value) {
    return _then(_self.copyWith(linkedGoal: value));
  });
}/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectCopyWith<$Res>? get project {
    if (_self.project == null) {
    return null;
  }

  return $ProjectCopyWith<$Res>(_self.project!, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}


/// Adds pattern-matching-related methods to [Task].
extension TaskPatterns on Task {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Task value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Task() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Task value)  $default,){
final _that = this;
switch (_that) {
case _Task():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Task value)?  $default,){
final _that = this;
switch (_that) {
case _Task() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isCompleted,  Task? parentTask,  List<Task> subTasks,  TimePeriod timePeriod,  bool isDeleted,  TaskPriorityType? priority,  int? difficulty,  Goal? linkedGoal,  Project? project,  String? premadeTaskId,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Task() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isCompleted,_that.parentTask,_that.subTasks,_that.timePeriod,_that.isDeleted,_that.priority,_that.difficulty,_that.linkedGoal,_that.project,_that.premadeTaskId,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isCompleted,  Task? parentTask,  List<Task> subTasks,  TimePeriod timePeriod,  bool isDeleted,  TaskPriorityType? priority,  int? difficulty,  Goal? linkedGoal,  Project? project,  String? premadeTaskId,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _Task():
return $default(_that.id,_that.name,_that.description,_that.isCompleted,_that.parentTask,_that.subTasks,_that.timePeriod,_that.isDeleted,_that.priority,_that.difficulty,_that.linkedGoal,_that.project,_that.premadeTaskId,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  bool isCompleted,  Task? parentTask,  List<Task> subTasks,  TimePeriod timePeriod,  bool isDeleted,  TaskPriorityType? priority,  int? difficulty,  Goal? linkedGoal,  Project? project,  String? premadeTaskId,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _Task() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isCompleted,_that.parentTask,_that.subTasks,_that.timePeriod,_that.isDeleted,_that.priority,_that.difficulty,_that.linkedGoal,_that.project,_that.premadeTaskId,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _Task extends Task {
   _Task({required this.id, required this.name, required this.description, required this.isCompleted, required this.parentTask, required final  List<Task> subTasks, required this.timePeriod, required this.isDeleted, this.priority, this.difficulty, this.linkedGoal, this.project, this.premadeTaskId, this.sortOrder = 0, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _subTasks = subTasks,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  bool isCompleted;
@override final  Task? parentTask;
 final  List<Task> _subTasks;
@override List<Task> get subTasks {
  if (_subTasks is EqualUnmodifiableListView) return _subTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subTasks);
}

@override final  TimePeriod timePeriod;
@override final  bool isDeleted;
@override final  TaskPriorityType? priority;
@override final  int? difficulty;
@override final  Goal? linkedGoal;
@override final  Project? project;
// set when cloned from a premade template, so task detail renders read-only.
// goes null via FK setNull when the template is deleted.
@override final  String? premadeTaskId;
@override@JsonKey() final  int sortOrder;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskCopyWith<_Task> get copyWith => __$TaskCopyWithImpl<_Task>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Task&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.parentTask, parentTask) || other.parentTask == parentTask)&&const DeepCollectionEquality().equals(other._subTasks, _subTasks)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.linkedGoal, linkedGoal) || other.linkedGoal == linkedGoal)&&(identical(other.project, project) || other.project == project)&&(identical(other.premadeTaskId, premadeTaskId) || other.premadeTaskId == premadeTaskId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,isCompleted,parentTask,const DeepCollectionEquality().hash(_subTasks),timePeriod,isDeleted,priority,difficulty,linkedGoal,project,premadeTaskId,sortOrder,createdAt,updatedAtUtc);

@override
String toString() {
  return 'Task(id: $id, name: $name, description: $description, isCompleted: $isCompleted, parentTask: $parentTask, subTasks: $subTasks, timePeriod: $timePeriod, isDeleted: $isDeleted, priority: $priority, difficulty: $difficulty, linkedGoal: $linkedGoal, project: $project, premadeTaskId: $premadeTaskId, sortOrder: $sortOrder, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$TaskCopyWith<$Res> implements $TaskCopyWith<$Res> {
  factory _$TaskCopyWith(_Task value, $Res Function(_Task) _then) = __$TaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, bool isCompleted, Task? parentTask, List<Task> subTasks, TimePeriod timePeriod, bool isDeleted, TaskPriorityType? priority, int? difficulty, Goal? linkedGoal, Project? project, String? premadeTaskId, int sortOrder, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $TaskCopyWith<$Res>? get parentTask;@override $TimePeriodCopyWith<$Res> get timePeriod;@override $GoalCopyWith<$Res>? get linkedGoal;@override $ProjectCopyWith<$Res>? get project;

}
/// @nodoc
class __$TaskCopyWithImpl<$Res>
    implements _$TaskCopyWith<$Res> {
  __$TaskCopyWithImpl(this._self, this._then);

  final _Task _self;
  final $Res Function(_Task) _then;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isCompleted = null,Object? parentTask = freezed,Object? subTasks = null,Object? timePeriod = null,Object? isDeleted = null,Object? priority = freezed,Object? difficulty = freezed,Object? linkedGoal = freezed,Object? project = freezed,Object? premadeTaskId = freezed,Object? sortOrder = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_Task(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,parentTask: freezed == parentTask ? _self.parentTask : parentTask // ignore: cast_nullable_to_non_nullable
as Task?,subTasks: null == subTasks ? _self._subTasks : subTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriorityType?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,linkedGoal: freezed == linkedGoal ? _self.linkedGoal : linkedGoal // ignore: cast_nullable_to_non_nullable
as Goal?,project: freezed == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as Project?,premadeTaskId: freezed == premadeTaskId ? _self.premadeTaskId : premadeTaskId // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskCopyWith<$Res>? get parentTask {
    if (_self.parentTask == null) {
    return null;
  }

  return $TaskCopyWith<$Res>(_self.parentTask!, (value) {
    return _then(_self.copyWith(parentTask: value));
  });
}/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res>? get linkedGoal {
    if (_self.linkedGoal == null) {
    return null;
  }

  return $GoalCopyWith<$Res>(_self.linkedGoal!, (value) {
    return _then(_self.copyWith(linkedGoal: value));
  });
}/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectCopyWith<$Res>? get project {
    if (_self.project == null) {
    return null;
  }

  return $ProjectCopyWith<$Res>(_self.project!, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}

// dart format on
