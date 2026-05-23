// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_selection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectSelection {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectSelection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectSelection()';
}


}

/// @nodoc
class $ProjectSelectionCopyWith<$Res>  {
$ProjectSelectionCopyWith(ProjectSelection _, $Res Function(ProjectSelection) __);
}


/// Adds pattern-matching-related methods to [ProjectSelection].
extension ProjectSelectionPatterns on ProjectSelection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AllProjects value)?  all,TResult Function( PersonalProject value)?  personal,TResult Function( CustomProject value)?  custom,TResult Function( GoalSelection value)?  goal,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AllProjects() when all != null:
return all(_that);case PersonalProject() when personal != null:
return personal(_that);case CustomProject() when custom != null:
return custom(_that);case GoalSelection() when goal != null:
return goal(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AllProjects value)  all,required TResult Function( PersonalProject value)  personal,required TResult Function( CustomProject value)  custom,required TResult Function( GoalSelection value)  goal,}){
final _that = this;
switch (_that) {
case AllProjects():
return all(_that);case PersonalProject():
return personal(_that);case CustomProject():
return custom(_that);case GoalSelection():
return goal(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AllProjects value)?  all,TResult? Function( PersonalProject value)?  personal,TResult? Function( CustomProject value)?  custom,TResult? Function( GoalSelection value)?  goal,}){
final _that = this;
switch (_that) {
case AllProjects() when all != null:
return all(_that);case PersonalProject() when personal != null:
return personal(_that);case CustomProject() when custom != null:
return custom(_that);case GoalSelection() when goal != null:
return goal(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  all,TResult Function()?  personal,TResult Function( Project project)?  custom,TResult Function( Goal goal)?  goal,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AllProjects() when all != null:
return all();case PersonalProject() when personal != null:
return personal();case CustomProject() when custom != null:
return custom(_that.project);case GoalSelection() when goal != null:
return goal(_that.goal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  all,required TResult Function()  personal,required TResult Function( Project project)  custom,required TResult Function( Goal goal)  goal,}) {final _that = this;
switch (_that) {
case AllProjects():
return all();case PersonalProject():
return personal();case CustomProject():
return custom(_that.project);case GoalSelection():
return goal(_that.goal);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  all,TResult? Function()?  personal,TResult? Function( Project project)?  custom,TResult? Function( Goal goal)?  goal,}) {final _that = this;
switch (_that) {
case AllProjects() when all != null:
return all();case PersonalProject() when personal != null:
return personal();case CustomProject() when custom != null:
return custom(_that.project);case GoalSelection() when goal != null:
return goal(_that.goal);case _:
  return null;

}
}

}

/// @nodoc


class AllProjects implements ProjectSelection {
  const AllProjects();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllProjects);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectSelection.all()';
}


}




/// @nodoc


class PersonalProject implements ProjectSelection {
  const PersonalProject();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalProject);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectSelection.personal()';
}


}




/// @nodoc


class CustomProject implements ProjectSelection {
  const CustomProject(this.project);
  

 final  Project project;

/// Create a copy of ProjectSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomProjectCopyWith<CustomProject> get copyWith => _$CustomProjectCopyWithImpl<CustomProject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomProject&&(identical(other.project, project) || other.project == project));
}


@override
int get hashCode => Object.hash(runtimeType,project);

@override
String toString() {
  return 'ProjectSelection.custom(project: $project)';
}


}

/// @nodoc
abstract mixin class $CustomProjectCopyWith<$Res> implements $ProjectSelectionCopyWith<$Res> {
  factory $CustomProjectCopyWith(CustomProject value, $Res Function(CustomProject) _then) = _$CustomProjectCopyWithImpl;
@useResult
$Res call({
 Project project
});


$ProjectCopyWith<$Res> get project;

}
/// @nodoc
class _$CustomProjectCopyWithImpl<$Res>
    implements $CustomProjectCopyWith<$Res> {
  _$CustomProjectCopyWithImpl(this._self, this._then);

  final CustomProject _self;
  final $Res Function(CustomProject) _then;

/// Create a copy of ProjectSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? project = null,}) {
  return _then(CustomProject(
null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as Project,
  ));
}

/// Create a copy of ProjectSelection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectCopyWith<$Res> get project {
  
  return $ProjectCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}

/// @nodoc


class GoalSelection implements ProjectSelection {
  const GoalSelection(this.goal);
  

 final  Goal goal;

/// Create a copy of ProjectSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalSelectionCopyWith<GoalSelection> get copyWith => _$GoalSelectionCopyWithImpl<GoalSelection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalSelection&&(identical(other.goal, goal) || other.goal == goal));
}


@override
int get hashCode => Object.hash(runtimeType,goal);

@override
String toString() {
  return 'ProjectSelection.goal(goal: $goal)';
}


}

/// @nodoc
abstract mixin class $GoalSelectionCopyWith<$Res> implements $ProjectSelectionCopyWith<$Res> {
  factory $GoalSelectionCopyWith(GoalSelection value, $Res Function(GoalSelection) _then) = _$GoalSelectionCopyWithImpl;
@useResult
$Res call({
 Goal goal
});


$GoalCopyWith<$Res> get goal;

}
/// @nodoc
class _$GoalSelectionCopyWithImpl<$Res>
    implements $GoalSelectionCopyWith<$Res> {
  _$GoalSelectionCopyWithImpl(this._self, this._then);

  final GoalSelection _self;
  final $Res Function(GoalSelection) _then;

/// Create a copy of ProjectSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? goal = null,}) {
  return _then(GoalSelection(
null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as Goal,
  ));
}

/// Create a copy of ProjectSelection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res> get goal {
  
  return $GoalCopyWith<$Res>(_self.goal, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}

// dart format on
