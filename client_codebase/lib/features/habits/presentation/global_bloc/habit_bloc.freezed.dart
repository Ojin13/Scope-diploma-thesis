// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitBlocEvent()';
}


}

/// @nodoc
class $HabitBlocEventCopyWith<$Res>  {
$HabitBlocEventCopyWith(HabitBlocEvent _, $Res Function(HabitBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitBlocEvent].
extension HabitBlocEventPatterns on HabitBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreateHabitEvent value)?  createHabit,TResult Function( _UpdateHabitEvent value)?  updateHabit,TResult Function( _UpdatePublishedHabitEvent value)?  updatePublishedHabit,TResult Function( _ArchivePublishedHabitEvent value)?  archivePublishedHabit,TResult Function( _WatchHabitsEvent value)?  watchHabits,TResult Function( _ClearLastCreatedHabitIdEvent value)?  clearLastCreatedHabitId,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateHabitEvent() when createHabit != null:
return createHabit(_that);case _UpdateHabitEvent() when updateHabit != null:
return updateHabit(_that);case _UpdatePublishedHabitEvent() when updatePublishedHabit != null:
return updatePublishedHabit(_that);case _ArchivePublishedHabitEvent() when archivePublishedHabit != null:
return archivePublishedHabit(_that);case _WatchHabitsEvent() when watchHabits != null:
return watchHabits(_that);case _ClearLastCreatedHabitIdEvent() when clearLastCreatedHabitId != null:
return clearLastCreatedHabitId(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreateHabitEvent value)  createHabit,required TResult Function( _UpdateHabitEvent value)  updateHabit,required TResult Function( _UpdatePublishedHabitEvent value)  updatePublishedHabit,required TResult Function( _ArchivePublishedHabitEvent value)  archivePublishedHabit,required TResult Function( _WatchHabitsEvent value)  watchHabits,required TResult Function( _ClearLastCreatedHabitIdEvent value)  clearLastCreatedHabitId,}){
final _that = this;
switch (_that) {
case _CreateHabitEvent():
return createHabit(_that);case _UpdateHabitEvent():
return updateHabit(_that);case _UpdatePublishedHabitEvent():
return updatePublishedHabit(_that);case _ArchivePublishedHabitEvent():
return archivePublishedHabit(_that);case _WatchHabitsEvent():
return watchHabits(_that);case _ClearLastCreatedHabitIdEvent():
return clearLastCreatedHabitId(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreateHabitEvent value)?  createHabit,TResult? Function( _UpdateHabitEvent value)?  updateHabit,TResult? Function( _UpdatePublishedHabitEvent value)?  updatePublishedHabit,TResult? Function( _ArchivePublishedHabitEvent value)?  archivePublishedHabit,TResult? Function( _WatchHabitsEvent value)?  watchHabits,TResult? Function( _ClearLastCreatedHabitIdEvent value)?  clearLastCreatedHabitId,}){
final _that = this;
switch (_that) {
case _CreateHabitEvent() when createHabit != null:
return createHabit(_that);case _UpdateHabitEvent() when updateHabit != null:
return updateHabit(_that);case _UpdatePublishedHabitEvent() when updatePublishedHabit != null:
return updatePublishedHabit(_that);case _ArchivePublishedHabitEvent() when archivePublishedHabit != null:
return archivePublishedHabit(_that);case _WatchHabitsEvent() when watchHabits != null:
return watchHabits(_that);case _ClearLastCreatedHabitIdEvent() when clearLastCreatedHabitId != null:
return clearLastCreatedHabitId(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( HabitCreationDto dto)?  createHabit,TResult Function( HabitModificationDto dto)?  updateHabit,TResult Function( UpdatePublishedHabitDto dto)?  updatePublishedHabit,TResult Function( String premadeHabitId)?  archivePublishedHabit,TResult Function()?  watchHabits,TResult Function()?  clearLastCreatedHabitId,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateHabitEvent() when createHabit != null:
return createHabit(_that.dto);case _UpdateHabitEvent() when updateHabit != null:
return updateHabit(_that.dto);case _UpdatePublishedHabitEvent() when updatePublishedHabit != null:
return updatePublishedHabit(_that.dto);case _ArchivePublishedHabitEvent() when archivePublishedHabit != null:
return archivePublishedHabit(_that.premadeHabitId);case _WatchHabitsEvent() when watchHabits != null:
return watchHabits();case _ClearLastCreatedHabitIdEvent() when clearLastCreatedHabitId != null:
return clearLastCreatedHabitId();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( HabitCreationDto dto)  createHabit,required TResult Function( HabitModificationDto dto)  updateHabit,required TResult Function( UpdatePublishedHabitDto dto)  updatePublishedHabit,required TResult Function( String premadeHabitId)  archivePublishedHabit,required TResult Function()  watchHabits,required TResult Function()  clearLastCreatedHabitId,}) {final _that = this;
switch (_that) {
case _CreateHabitEvent():
return createHabit(_that.dto);case _UpdateHabitEvent():
return updateHabit(_that.dto);case _UpdatePublishedHabitEvent():
return updatePublishedHabit(_that.dto);case _ArchivePublishedHabitEvent():
return archivePublishedHabit(_that.premadeHabitId);case _WatchHabitsEvent():
return watchHabits();case _ClearLastCreatedHabitIdEvent():
return clearLastCreatedHabitId();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( HabitCreationDto dto)?  createHabit,TResult? Function( HabitModificationDto dto)?  updateHabit,TResult? Function( UpdatePublishedHabitDto dto)?  updatePublishedHabit,TResult? Function( String premadeHabitId)?  archivePublishedHabit,TResult? Function()?  watchHabits,TResult? Function()?  clearLastCreatedHabitId,}) {final _that = this;
switch (_that) {
case _CreateHabitEvent() when createHabit != null:
return createHabit(_that.dto);case _UpdateHabitEvent() when updateHabit != null:
return updateHabit(_that.dto);case _UpdatePublishedHabitEvent() when updatePublishedHabit != null:
return updatePublishedHabit(_that.dto);case _ArchivePublishedHabitEvent() when archivePublishedHabit != null:
return archivePublishedHabit(_that.premadeHabitId);case _WatchHabitsEvent() when watchHabits != null:
return watchHabits();case _ClearLastCreatedHabitIdEvent() when clearLastCreatedHabitId != null:
return clearLastCreatedHabitId();case _:
  return null;

}
}

}

/// @nodoc


class _CreateHabitEvent implements HabitBlocEvent {
  const _CreateHabitEvent(this.dto);
  

 final  HabitCreationDto dto;

/// Create a copy of HabitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateHabitEventCopyWith<_CreateHabitEvent> get copyWith => __$CreateHabitEventCopyWithImpl<_CreateHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateHabitEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'HabitBlocEvent.createHabit(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$CreateHabitEventCopyWith<$Res> implements $HabitBlocEventCopyWith<$Res> {
  factory _$CreateHabitEventCopyWith(_CreateHabitEvent value, $Res Function(_CreateHabitEvent) _then) = __$CreateHabitEventCopyWithImpl;
@useResult
$Res call({
 HabitCreationDto dto
});




}
/// @nodoc
class __$CreateHabitEventCopyWithImpl<$Res>
    implements _$CreateHabitEventCopyWith<$Res> {
  __$CreateHabitEventCopyWithImpl(this._self, this._then);

  final _CreateHabitEvent _self;
  final $Res Function(_CreateHabitEvent) _then;

/// Create a copy of HabitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_CreateHabitEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as HabitCreationDto,
  ));
}


}

/// @nodoc


class _UpdateHabitEvent implements HabitBlocEvent {
  const _UpdateHabitEvent(this.dto);
  

 final  HabitModificationDto dto;

/// Create a copy of HabitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateHabitEventCopyWith<_UpdateHabitEvent> get copyWith => __$UpdateHabitEventCopyWithImpl<_UpdateHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateHabitEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'HabitBlocEvent.updateHabit(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UpdateHabitEventCopyWith<$Res> implements $HabitBlocEventCopyWith<$Res> {
  factory _$UpdateHabitEventCopyWith(_UpdateHabitEvent value, $Res Function(_UpdateHabitEvent) _then) = __$UpdateHabitEventCopyWithImpl;
@useResult
$Res call({
 HabitModificationDto dto
});




}
/// @nodoc
class __$UpdateHabitEventCopyWithImpl<$Res>
    implements _$UpdateHabitEventCopyWith<$Res> {
  __$UpdateHabitEventCopyWithImpl(this._self, this._then);

  final _UpdateHabitEvent _self;
  final $Res Function(_UpdateHabitEvent) _then;

/// Create a copy of HabitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UpdateHabitEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as HabitModificationDto,
  ));
}


}

/// @nodoc


class _UpdatePublishedHabitEvent implements HabitBlocEvent {
  const _UpdatePublishedHabitEvent(this.dto);
  

 final  UpdatePublishedHabitDto dto;

/// Create a copy of HabitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePublishedHabitEventCopyWith<_UpdatePublishedHabitEvent> get copyWith => __$UpdatePublishedHabitEventCopyWithImpl<_UpdatePublishedHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePublishedHabitEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'HabitBlocEvent.updatePublishedHabit(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UpdatePublishedHabitEventCopyWith<$Res> implements $HabitBlocEventCopyWith<$Res> {
  factory _$UpdatePublishedHabitEventCopyWith(_UpdatePublishedHabitEvent value, $Res Function(_UpdatePublishedHabitEvent) _then) = __$UpdatePublishedHabitEventCopyWithImpl;
@useResult
$Res call({
 UpdatePublishedHabitDto dto
});




}
/// @nodoc
class __$UpdatePublishedHabitEventCopyWithImpl<$Res>
    implements _$UpdatePublishedHabitEventCopyWith<$Res> {
  __$UpdatePublishedHabitEventCopyWithImpl(this._self, this._then);

  final _UpdatePublishedHabitEvent _self;
  final $Res Function(_UpdatePublishedHabitEvent) _then;

/// Create a copy of HabitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UpdatePublishedHabitEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as UpdatePublishedHabitDto,
  ));
}


}

/// @nodoc


class _ArchivePublishedHabitEvent implements HabitBlocEvent {
  const _ArchivePublishedHabitEvent(this.premadeHabitId);
  

 final  String premadeHabitId;

/// Create a copy of HabitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArchivePublishedHabitEventCopyWith<_ArchivePublishedHabitEvent> get copyWith => __$ArchivePublishedHabitEventCopyWithImpl<_ArchivePublishedHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArchivePublishedHabitEvent&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId));
}


@override
int get hashCode => Object.hash(runtimeType,premadeHabitId);

@override
String toString() {
  return 'HabitBlocEvent.archivePublishedHabit(premadeHabitId: $premadeHabitId)';
}


}

/// @nodoc
abstract mixin class _$ArchivePublishedHabitEventCopyWith<$Res> implements $HabitBlocEventCopyWith<$Res> {
  factory _$ArchivePublishedHabitEventCopyWith(_ArchivePublishedHabitEvent value, $Res Function(_ArchivePublishedHabitEvent) _then) = __$ArchivePublishedHabitEventCopyWithImpl;
@useResult
$Res call({
 String premadeHabitId
});




}
/// @nodoc
class __$ArchivePublishedHabitEventCopyWithImpl<$Res>
    implements _$ArchivePublishedHabitEventCopyWith<$Res> {
  __$ArchivePublishedHabitEventCopyWithImpl(this._self, this._then);

  final _ArchivePublishedHabitEvent _self;
  final $Res Function(_ArchivePublishedHabitEvent) _then;

/// Create a copy of HabitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? premadeHabitId = null,}) {
  return _then(_ArchivePublishedHabitEvent(
null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _WatchHabitsEvent implements HabitBlocEvent {
  const _WatchHabitsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchHabitsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitBlocEvent.watchHabits()';
}


}




/// @nodoc


class _ClearLastCreatedHabitIdEvent implements HabitBlocEvent {
  const _ClearLastCreatedHabitIdEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearLastCreatedHabitIdEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitBlocEvent.clearLastCreatedHabitId()';
}


}




/// @nodoc
mixin _$HabitBlocState {

 List<Habit> get habits; GlobalHabitBlocStatus get status; String? get lastCreatedHabitId;
/// Create a copy of HabitBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitBlocStateCopyWith<HabitBlocState> get copyWith => _$HabitBlocStateCopyWithImpl<HabitBlocState>(this as HabitBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitBlocState&&const DeepCollectionEquality().equals(other.habits, habits)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastCreatedHabitId, lastCreatedHabitId) || other.lastCreatedHabitId == lastCreatedHabitId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(habits),status,lastCreatedHabitId);

@override
String toString() {
  return 'HabitBlocState(habits: $habits, status: $status, lastCreatedHabitId: $lastCreatedHabitId)';
}


}

/// @nodoc
abstract mixin class $HabitBlocStateCopyWith<$Res>  {
  factory $HabitBlocStateCopyWith(HabitBlocState value, $Res Function(HabitBlocState) _then) = _$HabitBlocStateCopyWithImpl;
@useResult
$Res call({
 List<Habit> habits, GlobalHabitBlocStatus status, String? lastCreatedHabitId
});




}
/// @nodoc
class _$HabitBlocStateCopyWithImpl<$Res>
    implements $HabitBlocStateCopyWith<$Res> {
  _$HabitBlocStateCopyWithImpl(this._self, this._then);

  final HabitBlocState _self;
  final $Res Function(HabitBlocState) _then;

/// Create a copy of HabitBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habits = null,Object? status = null,Object? lastCreatedHabitId = freezed,}) {
  return _then(_self.copyWith(
habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as List<Habit>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GlobalHabitBlocStatus,lastCreatedHabitId: freezed == lastCreatedHabitId ? _self.lastCreatedHabitId : lastCreatedHabitId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitBlocState].
extension HabitBlocStatePatterns on HabitBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Habit> habits,  GlobalHabitBlocStatus status,  String? lastCreatedHabitId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitBlocState() when $default != null:
return $default(_that.habits,_that.status,_that.lastCreatedHabitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Habit> habits,  GlobalHabitBlocStatus status,  String? lastCreatedHabitId)  $default,) {final _that = this;
switch (_that) {
case _HabitBlocState():
return $default(_that.habits,_that.status,_that.lastCreatedHabitId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Habit> habits,  GlobalHabitBlocStatus status,  String? lastCreatedHabitId)?  $default,) {final _that = this;
switch (_that) {
case _HabitBlocState() when $default != null:
return $default(_that.habits,_that.status,_that.lastCreatedHabitId);case _:
  return null;

}
}

}

/// @nodoc


class _HabitBlocState implements HabitBlocState {
  const _HabitBlocState({final  List<Habit> habits = const [], this.status = GlobalHabitBlocStatus.loading, this.lastCreatedHabitId}): _habits = habits;
  

 final  List<Habit> _habits;
@override@JsonKey() List<Habit> get habits {
  if (_habits is EqualUnmodifiableListView) return _habits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habits);
}

@override@JsonKey() final  GlobalHabitBlocStatus status;
@override final  String? lastCreatedHabitId;

/// Create a copy of HabitBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitBlocStateCopyWith<_HabitBlocState> get copyWith => __$HabitBlocStateCopyWithImpl<_HabitBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitBlocState&&const DeepCollectionEquality().equals(other._habits, _habits)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastCreatedHabitId, lastCreatedHabitId) || other.lastCreatedHabitId == lastCreatedHabitId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_habits),status,lastCreatedHabitId);

@override
String toString() {
  return 'HabitBlocState(habits: $habits, status: $status, lastCreatedHabitId: $lastCreatedHabitId)';
}


}

/// @nodoc
abstract mixin class _$HabitBlocStateCopyWith<$Res> implements $HabitBlocStateCopyWith<$Res> {
  factory _$HabitBlocStateCopyWith(_HabitBlocState value, $Res Function(_HabitBlocState) _then) = __$HabitBlocStateCopyWithImpl;
@override @useResult
$Res call({
 List<Habit> habits, GlobalHabitBlocStatus status, String? lastCreatedHabitId
});




}
/// @nodoc
class __$HabitBlocStateCopyWithImpl<$Res>
    implements _$HabitBlocStateCopyWith<$Res> {
  __$HabitBlocStateCopyWithImpl(this._self, this._then);

  final _HabitBlocState _self;
  final $Res Function(_HabitBlocState) _then;

/// Create a copy of HabitBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habits = null,Object? status = null,Object? lastCreatedHabitId = freezed,}) {
  return _then(_HabitBlocState(
habits: null == habits ? _self._habits : habits // ignore: cast_nullable_to_non_nullable
as List<Habit>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GlobalHabitBlocStatus,lastCreatedHabitId: freezed == lastCreatedHabitId ? _self.lastCreatedHabitId : lastCreatedHabitId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
