// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectBlocEvent()';
}


}

/// @nodoc
class $ProjectBlocEventCopyWith<$Res>  {
$ProjectBlocEventCopyWith(ProjectBlocEvent _, $Res Function(ProjectBlocEvent) __);
}


/// Adds pattern-matching-related methods to [ProjectBlocEvent].
extension ProjectBlocEventPatterns on ProjectBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchProjectsEvent value)?  watchProjects,TResult Function( _ChangeSelectionEvent value)?  changeSelection,TResult Function( _CreateProjectEvent value)?  createProject,TResult Function( _UpdateProjectEvent value)?  updateProject,TResult Function( _DeleteProjectEvent value)?  deleteProject,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchProjectsEvent() when watchProjects != null:
return watchProjects(_that);case _ChangeSelectionEvent() when changeSelection != null:
return changeSelection(_that);case _CreateProjectEvent() when createProject != null:
return createProject(_that);case _UpdateProjectEvent() when updateProject != null:
return updateProject(_that);case _DeleteProjectEvent() when deleteProject != null:
return deleteProject(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchProjectsEvent value)  watchProjects,required TResult Function( _ChangeSelectionEvent value)  changeSelection,required TResult Function( _CreateProjectEvent value)  createProject,required TResult Function( _UpdateProjectEvent value)  updateProject,required TResult Function( _DeleteProjectEvent value)  deleteProject,}){
final _that = this;
switch (_that) {
case _WatchProjectsEvent():
return watchProjects(_that);case _ChangeSelectionEvent():
return changeSelection(_that);case _CreateProjectEvent():
return createProject(_that);case _UpdateProjectEvent():
return updateProject(_that);case _DeleteProjectEvent():
return deleteProject(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchProjectsEvent value)?  watchProjects,TResult? Function( _ChangeSelectionEvent value)?  changeSelection,TResult? Function( _CreateProjectEvent value)?  createProject,TResult? Function( _UpdateProjectEvent value)?  updateProject,TResult? Function( _DeleteProjectEvent value)?  deleteProject,}){
final _that = this;
switch (_that) {
case _WatchProjectsEvent() when watchProjects != null:
return watchProjects(_that);case _ChangeSelectionEvent() when changeSelection != null:
return changeSelection(_that);case _CreateProjectEvent() when createProject != null:
return createProject(_that);case _UpdateProjectEvent() when updateProject != null:
return updateProject(_that);case _DeleteProjectEvent() when deleteProject != null:
return deleteProject(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchProjects,TResult Function( ProjectSelection selection)?  changeSelection,TResult Function( ProjectCreationDto dto)?  createProject,TResult Function( ProjectUpdateDto dto)?  updateProject,TResult Function( DeleteProjectDto dto)?  deleteProject,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchProjectsEvent() when watchProjects != null:
return watchProjects();case _ChangeSelectionEvent() when changeSelection != null:
return changeSelection(_that.selection);case _CreateProjectEvent() when createProject != null:
return createProject(_that.dto);case _UpdateProjectEvent() when updateProject != null:
return updateProject(_that.dto);case _DeleteProjectEvent() when deleteProject != null:
return deleteProject(_that.dto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchProjects,required TResult Function( ProjectSelection selection)  changeSelection,required TResult Function( ProjectCreationDto dto)  createProject,required TResult Function( ProjectUpdateDto dto)  updateProject,required TResult Function( DeleteProjectDto dto)  deleteProject,}) {final _that = this;
switch (_that) {
case _WatchProjectsEvent():
return watchProjects();case _ChangeSelectionEvent():
return changeSelection(_that.selection);case _CreateProjectEvent():
return createProject(_that.dto);case _UpdateProjectEvent():
return updateProject(_that.dto);case _DeleteProjectEvent():
return deleteProject(_that.dto);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchProjects,TResult? Function( ProjectSelection selection)?  changeSelection,TResult? Function( ProjectCreationDto dto)?  createProject,TResult? Function( ProjectUpdateDto dto)?  updateProject,TResult? Function( DeleteProjectDto dto)?  deleteProject,}) {final _that = this;
switch (_that) {
case _WatchProjectsEvent() when watchProjects != null:
return watchProjects();case _ChangeSelectionEvent() when changeSelection != null:
return changeSelection(_that.selection);case _CreateProjectEvent() when createProject != null:
return createProject(_that.dto);case _UpdateProjectEvent() when updateProject != null:
return updateProject(_that.dto);case _DeleteProjectEvent() when deleteProject != null:
return deleteProject(_that.dto);case _:
  return null;

}
}

}

/// @nodoc


class _WatchProjectsEvent implements ProjectBlocEvent {
  const _WatchProjectsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchProjectsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectBlocEvent.watchProjects()';
}


}




/// @nodoc


class _ChangeSelectionEvent implements ProjectBlocEvent {
  const _ChangeSelectionEvent(this.selection);
  

 final  ProjectSelection selection;

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSelectionEventCopyWith<_ChangeSelectionEvent> get copyWith => __$ChangeSelectionEventCopyWithImpl<_ChangeSelectionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSelectionEvent&&(identical(other.selection, selection) || other.selection == selection));
}


@override
int get hashCode => Object.hash(runtimeType,selection);

@override
String toString() {
  return 'ProjectBlocEvent.changeSelection(selection: $selection)';
}


}

/// @nodoc
abstract mixin class _$ChangeSelectionEventCopyWith<$Res> implements $ProjectBlocEventCopyWith<$Res> {
  factory _$ChangeSelectionEventCopyWith(_ChangeSelectionEvent value, $Res Function(_ChangeSelectionEvent) _then) = __$ChangeSelectionEventCopyWithImpl;
@useResult
$Res call({
 ProjectSelection selection
});


$ProjectSelectionCopyWith<$Res> get selection;

}
/// @nodoc
class __$ChangeSelectionEventCopyWithImpl<$Res>
    implements _$ChangeSelectionEventCopyWith<$Res> {
  __$ChangeSelectionEventCopyWithImpl(this._self, this._then);

  final _ChangeSelectionEvent _self;
  final $Res Function(_ChangeSelectionEvent) _then;

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? selection = null,}) {
  return _then(_ChangeSelectionEvent(
null == selection ? _self.selection : selection // ignore: cast_nullable_to_non_nullable
as ProjectSelection,
  ));
}

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectSelectionCopyWith<$Res> get selection {
  
  return $ProjectSelectionCopyWith<$Res>(_self.selection, (value) {
    return _then(_self.copyWith(selection: value));
  });
}
}

/// @nodoc


class _CreateProjectEvent implements ProjectBlocEvent {
  const _CreateProjectEvent(this.dto);
  

 final  ProjectCreationDto dto;

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateProjectEventCopyWith<_CreateProjectEvent> get copyWith => __$CreateProjectEventCopyWithImpl<_CreateProjectEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateProjectEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'ProjectBlocEvent.createProject(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$CreateProjectEventCopyWith<$Res> implements $ProjectBlocEventCopyWith<$Res> {
  factory _$CreateProjectEventCopyWith(_CreateProjectEvent value, $Res Function(_CreateProjectEvent) _then) = __$CreateProjectEventCopyWithImpl;
@useResult
$Res call({
 ProjectCreationDto dto
});




}
/// @nodoc
class __$CreateProjectEventCopyWithImpl<$Res>
    implements _$CreateProjectEventCopyWith<$Res> {
  __$CreateProjectEventCopyWithImpl(this._self, this._then);

  final _CreateProjectEvent _self;
  final $Res Function(_CreateProjectEvent) _then;

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_CreateProjectEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as ProjectCreationDto,
  ));
}


}

/// @nodoc


class _UpdateProjectEvent implements ProjectBlocEvent {
  const _UpdateProjectEvent(this.dto);
  

 final  ProjectUpdateDto dto;

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProjectEventCopyWith<_UpdateProjectEvent> get copyWith => __$UpdateProjectEventCopyWithImpl<_UpdateProjectEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProjectEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'ProjectBlocEvent.updateProject(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UpdateProjectEventCopyWith<$Res> implements $ProjectBlocEventCopyWith<$Res> {
  factory _$UpdateProjectEventCopyWith(_UpdateProjectEvent value, $Res Function(_UpdateProjectEvent) _then) = __$UpdateProjectEventCopyWithImpl;
@useResult
$Res call({
 ProjectUpdateDto dto
});




}
/// @nodoc
class __$UpdateProjectEventCopyWithImpl<$Res>
    implements _$UpdateProjectEventCopyWith<$Res> {
  __$UpdateProjectEventCopyWithImpl(this._self, this._then);

  final _UpdateProjectEvent _self;
  final $Res Function(_UpdateProjectEvent) _then;

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UpdateProjectEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as ProjectUpdateDto,
  ));
}


}

/// @nodoc


class _DeleteProjectEvent implements ProjectBlocEvent {
  const _DeleteProjectEvent(this.dto);
  

 final  DeleteProjectDto dto;

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteProjectEventCopyWith<_DeleteProjectEvent> get copyWith => __$DeleteProjectEventCopyWithImpl<_DeleteProjectEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteProjectEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'ProjectBlocEvent.deleteProject(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$DeleteProjectEventCopyWith<$Res> implements $ProjectBlocEventCopyWith<$Res> {
  factory _$DeleteProjectEventCopyWith(_DeleteProjectEvent value, $Res Function(_DeleteProjectEvent) _then) = __$DeleteProjectEventCopyWithImpl;
@useResult
$Res call({
 DeleteProjectDto dto
});




}
/// @nodoc
class __$DeleteProjectEventCopyWithImpl<$Res>
    implements _$DeleteProjectEventCopyWith<$Res> {
  __$DeleteProjectEventCopyWithImpl(this._self, this._then);

  final _DeleteProjectEvent _self;
  final $Res Function(_DeleteProjectEvent) _then;

/// Create a copy of ProjectBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_DeleteProjectEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as DeleteProjectDto,
  ));
}


}

/// @nodoc
mixin _$ProjectBlocState {

// custom projects only, Personal is virtual
 List<Project> get allProjects; ProjectSelection get selection; ProjectBlocStatus get status;
/// Create a copy of ProjectBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectBlocStateCopyWith<ProjectBlocState> get copyWith => _$ProjectBlocStateCopyWithImpl<ProjectBlocState>(this as ProjectBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectBlocState&&const DeepCollectionEquality().equals(other.allProjects, allProjects)&&(identical(other.selection, selection) || other.selection == selection)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(allProjects),selection,status);

@override
String toString() {
  return 'ProjectBlocState(allProjects: $allProjects, selection: $selection, status: $status)';
}


}

/// @nodoc
abstract mixin class $ProjectBlocStateCopyWith<$Res>  {
  factory $ProjectBlocStateCopyWith(ProjectBlocState value, $Res Function(ProjectBlocState) _then) = _$ProjectBlocStateCopyWithImpl;
@useResult
$Res call({
 List<Project> allProjects, ProjectSelection selection, ProjectBlocStatus status
});


$ProjectSelectionCopyWith<$Res> get selection;

}
/// @nodoc
class _$ProjectBlocStateCopyWithImpl<$Res>
    implements $ProjectBlocStateCopyWith<$Res> {
  _$ProjectBlocStateCopyWithImpl(this._self, this._then);

  final ProjectBlocState _self;
  final $Res Function(ProjectBlocState) _then;

/// Create a copy of ProjectBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allProjects = null,Object? selection = null,Object? status = null,}) {
  return _then(_self.copyWith(
allProjects: null == allProjects ? _self.allProjects : allProjects // ignore: cast_nullable_to_non_nullable
as List<Project>,selection: null == selection ? _self.selection : selection // ignore: cast_nullable_to_non_nullable
as ProjectSelection,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProjectBlocStatus,
  ));
}
/// Create a copy of ProjectBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectSelectionCopyWith<$Res> get selection {
  
  return $ProjectSelectionCopyWith<$Res>(_self.selection, (value) {
    return _then(_self.copyWith(selection: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProjectBlocState].
extension ProjectBlocStatePatterns on ProjectBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectBlocState value)  $default,){
final _that = this;
switch (_that) {
case _ProjectBlocState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Project> allProjects,  ProjectSelection selection,  ProjectBlocStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectBlocState() when $default != null:
return $default(_that.allProjects,_that.selection,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Project> allProjects,  ProjectSelection selection,  ProjectBlocStatus status)  $default,) {final _that = this;
switch (_that) {
case _ProjectBlocState():
return $default(_that.allProjects,_that.selection,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Project> allProjects,  ProjectSelection selection,  ProjectBlocStatus status)?  $default,) {final _that = this;
switch (_that) {
case _ProjectBlocState() when $default != null:
return $default(_that.allProjects,_that.selection,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _ProjectBlocState implements ProjectBlocState {
  const _ProjectBlocState({final  List<Project> allProjects = const [], this.selection = const ProjectSelection.all(), this.status = ProjectBlocStatus.loading}): _allProjects = allProjects;
  

// custom projects only, Personal is virtual
 final  List<Project> _allProjects;
// custom projects only, Personal is virtual
@override@JsonKey() List<Project> get allProjects {
  if (_allProjects is EqualUnmodifiableListView) return _allProjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allProjects);
}

@override@JsonKey() final  ProjectSelection selection;
@override@JsonKey() final  ProjectBlocStatus status;

/// Create a copy of ProjectBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectBlocStateCopyWith<_ProjectBlocState> get copyWith => __$ProjectBlocStateCopyWithImpl<_ProjectBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectBlocState&&const DeepCollectionEquality().equals(other._allProjects, _allProjects)&&(identical(other.selection, selection) || other.selection == selection)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_allProjects),selection,status);

@override
String toString() {
  return 'ProjectBlocState(allProjects: $allProjects, selection: $selection, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ProjectBlocStateCopyWith<$Res> implements $ProjectBlocStateCopyWith<$Res> {
  factory _$ProjectBlocStateCopyWith(_ProjectBlocState value, $Res Function(_ProjectBlocState) _then) = __$ProjectBlocStateCopyWithImpl;
@override @useResult
$Res call({
 List<Project> allProjects, ProjectSelection selection, ProjectBlocStatus status
});


@override $ProjectSelectionCopyWith<$Res> get selection;

}
/// @nodoc
class __$ProjectBlocStateCopyWithImpl<$Res>
    implements _$ProjectBlocStateCopyWith<$Res> {
  __$ProjectBlocStateCopyWithImpl(this._self, this._then);

  final _ProjectBlocState _self;
  final $Res Function(_ProjectBlocState) _then;

/// Create a copy of ProjectBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allProjects = null,Object? selection = null,Object? status = null,}) {
  return _then(_ProjectBlocState(
allProjects: null == allProjects ? _self._allProjects : allProjects // ignore: cast_nullable_to_non_nullable
as List<Project>,selection: null == selection ? _self.selection : selection // ignore: cast_nullable_to_non_nullable
as ProjectSelection,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProjectBlocStatus,
  ));
}

/// Create a copy of ProjectBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectSelectionCopyWith<$Res> get selection {
  
  return $ProjectSelectionCopyWith<$Res>(_self.selection, (value) {
    return _then(_self.copyWith(selection: value));
  });
}
}

// dart format on
