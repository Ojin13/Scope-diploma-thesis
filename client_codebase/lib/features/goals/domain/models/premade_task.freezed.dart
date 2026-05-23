// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeTask {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; String get premadeGoalId; bool get isDeleted; PremadeTask? get parentPremadeTask; List<PremadeTask> get subTasks; int get sortOrder;
/// Create a copy of PremadeTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeTaskCopyWith<PremadeTask> get copyWith => _$PremadeTaskCopyWithImpl<PremadeTask>(this as PremadeTask, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeTask&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.parentPremadeTask, parentPremadeTask) || other.parentPremadeTask == parentPremadeTask)&&const DeepCollectionEquality().equals(other.subTasks, subTasks)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,description,premadeGoalId,isDeleted,parentPremadeTask,const DeepCollectionEquality().hash(subTasks),sortOrder);

@override
String toString() {
  return 'PremadeTask(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, premadeGoalId: $premadeGoalId, isDeleted: $isDeleted, parentPremadeTask: $parentPremadeTask, subTasks: $subTasks, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $PremadeTaskCopyWith<$Res>  {
  factory $PremadeTaskCopyWith(PremadeTask value, $Res Function(PremadeTask) _then) = _$PremadeTaskCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String premadeGoalId, bool isDeleted, PremadeTask? parentPremadeTask, List<PremadeTask> subTasks, int sortOrder, DateTime? createdAt, DateTime? updatedAtUtc
});


$PremadeTaskCopyWith<$Res>? get parentPremadeTask;

}
/// @nodoc
class _$PremadeTaskCopyWithImpl<$Res>
    implements $PremadeTaskCopyWith<$Res> {
  _$PremadeTaskCopyWithImpl(this._self, this._then);

  final PremadeTask _self;
  final $Res Function(PremadeTask) _then;

/// Create a copy of PremadeTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? premadeGoalId = null,Object? isDeleted = null,Object? parentPremadeTask = freezed,Object? subTasks = null,Object? sortOrder = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,parentPremadeTask: freezed == parentPremadeTask ? _self.parentPremadeTask : parentPremadeTask // ignore: cast_nullable_to_non_nullable
as PremadeTask?,subTasks: null == subTasks ? _self.subTasks : subTasks // ignore: cast_nullable_to_non_nullable
as List<PremadeTask>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of PremadeTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeTaskCopyWith<$Res>? get parentPremadeTask {
    if (_self.parentPremadeTask == null) {
    return null;
  }

  return $PremadeTaskCopyWith<$Res>(_self.parentPremadeTask!, (value) {
    return _then(_self.copyWith(parentPremadeTask: value));
  });
}
}


/// Adds pattern-matching-related methods to [PremadeTask].
extension PremadeTaskPatterns on PremadeTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeTask value)  $default,){
final _that = this;
switch (_that) {
case _PremadeTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeTask value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String premadeGoalId,  bool isDeleted,  PremadeTask? parentPremadeTask,  List<PremadeTask> subTasks,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeTask() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.premadeGoalId,_that.isDeleted,_that.parentPremadeTask,_that.subTasks,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String premadeGoalId,  bool isDeleted,  PremadeTask? parentPremadeTask,  List<PremadeTask> subTasks,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeTask():
return $default(_that.id,_that.name,_that.description,_that.premadeGoalId,_that.isDeleted,_that.parentPremadeTask,_that.subTasks,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String premadeGoalId,  bool isDeleted,  PremadeTask? parentPremadeTask,  List<PremadeTask> subTasks,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeTask() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.premadeGoalId,_that.isDeleted,_that.parentPremadeTask,_that.subTasks,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeTask extends PremadeTask {
   _PremadeTask({required this.id, required this.name, required this.description, required this.premadeGoalId, required this.isDeleted, this.parentPremadeTask, final  List<PremadeTask> subTasks = const [], this.sortOrder = 0, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _subTasks = subTasks,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String premadeGoalId;
@override final  bool isDeleted;
@override final  PremadeTask? parentPremadeTask;
 final  List<PremadeTask> _subTasks;
@override@JsonKey() List<PremadeTask> get subTasks {
  if (_subTasks is EqualUnmodifiableListView) return _subTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subTasks);
}

@override@JsonKey() final  int sortOrder;

/// Create a copy of PremadeTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeTaskCopyWith<_PremadeTask> get copyWith => __$PremadeTaskCopyWithImpl<_PremadeTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeTask&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.parentPremadeTask, parentPremadeTask) || other.parentPremadeTask == parentPremadeTask)&&const DeepCollectionEquality().equals(other._subTasks, _subTasks)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,premadeGoalId,isDeleted,parentPremadeTask,const DeepCollectionEquality().hash(_subTasks),sortOrder,createdAt,updatedAtUtc);

@override
String toString() {
  return 'PremadeTask(id: $id, name: $name, description: $description, premadeGoalId: $premadeGoalId, isDeleted: $isDeleted, parentPremadeTask: $parentPremadeTask, subTasks: $subTasks, sortOrder: $sortOrder, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeTaskCopyWith<$Res> implements $PremadeTaskCopyWith<$Res> {
  factory _$PremadeTaskCopyWith(_PremadeTask value, $Res Function(_PremadeTask) _then) = __$PremadeTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String premadeGoalId, bool isDeleted, PremadeTask? parentPremadeTask, List<PremadeTask> subTasks, int sortOrder, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $PremadeTaskCopyWith<$Res>? get parentPremadeTask;

}
/// @nodoc
class __$PremadeTaskCopyWithImpl<$Res>
    implements _$PremadeTaskCopyWith<$Res> {
  __$PremadeTaskCopyWithImpl(this._self, this._then);

  final _PremadeTask _self;
  final $Res Function(_PremadeTask) _then;

/// Create a copy of PremadeTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? premadeGoalId = null,Object? isDeleted = null,Object? parentPremadeTask = freezed,Object? subTasks = null,Object? sortOrder = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,parentPremadeTask: freezed == parentPremadeTask ? _self.parentPremadeTask : parentPremadeTask // ignore: cast_nullable_to_non_nullable
as PremadeTask?,subTasks: null == subTasks ? _self._subTasks : subTasks // ignore: cast_nullable_to_non_nullable
as List<PremadeTask>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of PremadeTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeTaskCopyWith<$Res>? get parentPremadeTask {
    if (_self.parentPremadeTask == null) {
    return null;
  }

  return $PremadeTaskCopyWith<$Res>(_self.parentPremadeTask!, (value) {
    return _then(_self.copyWith(parentPremadeTask: value));
  });
}
}

// dart format on
