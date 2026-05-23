// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'custom_habit_unit_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomHabitUnitBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomHabitUnitBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomHabitUnitBlocEvent()';
}


}

/// @nodoc
class $CustomHabitUnitBlocEventCopyWith<$Res>  {
$CustomHabitUnitBlocEventCopyWith(CustomHabitUnitBlocEvent _, $Res Function(CustomHabitUnitBlocEvent) __);
}


/// Adds pattern-matching-related methods to [CustomHabitUnitBlocEvent].
extension CustomHabitUnitBlocEventPatterns on CustomHabitUnitBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchCustomUnitsEvent value)?  watchCustomUnits,TResult Function( _WatchHabitsUsingUnitEvent value)?  watchHabitsUsingUnit,TResult Function( _CreateHabitUnitEvent value)?  createHabitUnit,TResult Function( _UpdateHabitUnitEvent value)?  updateHabitUnit,TResult Function( _DeleteHabitUnitEvent value)?  deleteHabitUnit,TResult Function( _UndoHabitUnitDeletionEvent value)?  undoHabitUnitDeletion,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchCustomUnitsEvent() when watchCustomUnits != null:
return watchCustomUnits(_that);case _WatchHabitsUsingUnitEvent() when watchHabitsUsingUnit != null:
return watchHabitsUsingUnit(_that);case _CreateHabitUnitEvent() when createHabitUnit != null:
return createHabitUnit(_that);case _UpdateHabitUnitEvent() when updateHabitUnit != null:
return updateHabitUnit(_that);case _DeleteHabitUnitEvent() when deleteHabitUnit != null:
return deleteHabitUnit(_that);case _UndoHabitUnitDeletionEvent() when undoHabitUnitDeletion != null:
return undoHabitUnitDeletion(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchCustomUnitsEvent value)  watchCustomUnits,required TResult Function( _WatchHabitsUsingUnitEvent value)  watchHabitsUsingUnit,required TResult Function( _CreateHabitUnitEvent value)  createHabitUnit,required TResult Function( _UpdateHabitUnitEvent value)  updateHabitUnit,required TResult Function( _DeleteHabitUnitEvent value)  deleteHabitUnit,required TResult Function( _UndoHabitUnitDeletionEvent value)  undoHabitUnitDeletion,}){
final _that = this;
switch (_that) {
case _WatchCustomUnitsEvent():
return watchCustomUnits(_that);case _WatchHabitsUsingUnitEvent():
return watchHabitsUsingUnit(_that);case _CreateHabitUnitEvent():
return createHabitUnit(_that);case _UpdateHabitUnitEvent():
return updateHabitUnit(_that);case _DeleteHabitUnitEvent():
return deleteHabitUnit(_that);case _UndoHabitUnitDeletionEvent():
return undoHabitUnitDeletion(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchCustomUnitsEvent value)?  watchCustomUnits,TResult? Function( _WatchHabitsUsingUnitEvent value)?  watchHabitsUsingUnit,TResult? Function( _CreateHabitUnitEvent value)?  createHabitUnit,TResult? Function( _UpdateHabitUnitEvent value)?  updateHabitUnit,TResult? Function( _DeleteHabitUnitEvent value)?  deleteHabitUnit,TResult? Function( _UndoHabitUnitDeletionEvent value)?  undoHabitUnitDeletion,}){
final _that = this;
switch (_that) {
case _WatchCustomUnitsEvent() when watchCustomUnits != null:
return watchCustomUnits(_that);case _WatchHabitsUsingUnitEvent() when watchHabitsUsingUnit != null:
return watchHabitsUsingUnit(_that);case _CreateHabitUnitEvent() when createHabitUnit != null:
return createHabitUnit(_that);case _UpdateHabitUnitEvent() when updateHabitUnit != null:
return updateHabitUnit(_that);case _DeleteHabitUnitEvent() when deleteHabitUnit != null:
return deleteHabitUnit(_that);case _UndoHabitUnitDeletionEvent() when undoHabitUnitDeletion != null:
return undoHabitUnitDeletion(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchCustomUnits,TResult Function( String unitId)?  watchHabitsUsingUnit,TResult Function( HabitUnitCreationDto dto)?  createHabitUnit,TResult Function( HabitUnitUpdateDto dto)?  updateHabitUnit,TResult Function( HabitUnit unit)?  deleteHabitUnit,TResult Function( HabitUnit unit)?  undoHabitUnitDeletion,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchCustomUnitsEvent() when watchCustomUnits != null:
return watchCustomUnits();case _WatchHabitsUsingUnitEvent() when watchHabitsUsingUnit != null:
return watchHabitsUsingUnit(_that.unitId);case _CreateHabitUnitEvent() when createHabitUnit != null:
return createHabitUnit(_that.dto);case _UpdateHabitUnitEvent() when updateHabitUnit != null:
return updateHabitUnit(_that.dto);case _DeleteHabitUnitEvent() when deleteHabitUnit != null:
return deleteHabitUnit(_that.unit);case _UndoHabitUnitDeletionEvent() when undoHabitUnitDeletion != null:
return undoHabitUnitDeletion(_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchCustomUnits,required TResult Function( String unitId)  watchHabitsUsingUnit,required TResult Function( HabitUnitCreationDto dto)  createHabitUnit,required TResult Function( HabitUnitUpdateDto dto)  updateHabitUnit,required TResult Function( HabitUnit unit)  deleteHabitUnit,required TResult Function( HabitUnit unit)  undoHabitUnitDeletion,}) {final _that = this;
switch (_that) {
case _WatchCustomUnitsEvent():
return watchCustomUnits();case _WatchHabitsUsingUnitEvent():
return watchHabitsUsingUnit(_that.unitId);case _CreateHabitUnitEvent():
return createHabitUnit(_that.dto);case _UpdateHabitUnitEvent():
return updateHabitUnit(_that.dto);case _DeleteHabitUnitEvent():
return deleteHabitUnit(_that.unit);case _UndoHabitUnitDeletionEvent():
return undoHabitUnitDeletion(_that.unit);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchCustomUnits,TResult? Function( String unitId)?  watchHabitsUsingUnit,TResult? Function( HabitUnitCreationDto dto)?  createHabitUnit,TResult? Function( HabitUnitUpdateDto dto)?  updateHabitUnit,TResult? Function( HabitUnit unit)?  deleteHabitUnit,TResult? Function( HabitUnit unit)?  undoHabitUnitDeletion,}) {final _that = this;
switch (_that) {
case _WatchCustomUnitsEvent() when watchCustomUnits != null:
return watchCustomUnits();case _WatchHabitsUsingUnitEvent() when watchHabitsUsingUnit != null:
return watchHabitsUsingUnit(_that.unitId);case _CreateHabitUnitEvent() when createHabitUnit != null:
return createHabitUnit(_that.dto);case _UpdateHabitUnitEvent() when updateHabitUnit != null:
return updateHabitUnit(_that.dto);case _DeleteHabitUnitEvent() when deleteHabitUnit != null:
return deleteHabitUnit(_that.unit);case _UndoHabitUnitDeletionEvent() when undoHabitUnitDeletion != null:
return undoHabitUnitDeletion(_that.unit);case _:
  return null;

}
}

}

/// @nodoc


class _WatchCustomUnitsEvent implements CustomHabitUnitBlocEvent {
  const _WatchCustomUnitsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchCustomUnitsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomHabitUnitBlocEvent.watchCustomUnits()';
}


}




/// @nodoc


class _WatchHabitsUsingUnitEvent implements CustomHabitUnitBlocEvent {
  const _WatchHabitsUsingUnitEvent(this.unitId);
  

 final  String unitId;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchHabitsUsingUnitEventCopyWith<_WatchHabitsUsingUnitEvent> get copyWith => __$WatchHabitsUsingUnitEventCopyWithImpl<_WatchHabitsUsingUnitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchHabitsUsingUnitEvent&&(identical(other.unitId, unitId) || other.unitId == unitId));
}


@override
int get hashCode => Object.hash(runtimeType,unitId);

@override
String toString() {
  return 'CustomHabitUnitBlocEvent.watchHabitsUsingUnit(unitId: $unitId)';
}


}

/// @nodoc
abstract mixin class _$WatchHabitsUsingUnitEventCopyWith<$Res> implements $CustomHabitUnitBlocEventCopyWith<$Res> {
  factory _$WatchHabitsUsingUnitEventCopyWith(_WatchHabitsUsingUnitEvent value, $Res Function(_WatchHabitsUsingUnitEvent) _then) = __$WatchHabitsUsingUnitEventCopyWithImpl;
@useResult
$Res call({
 String unitId
});




}
/// @nodoc
class __$WatchHabitsUsingUnitEventCopyWithImpl<$Res>
    implements _$WatchHabitsUsingUnitEventCopyWith<$Res> {
  __$WatchHabitsUsingUnitEventCopyWithImpl(this._self, this._then);

  final _WatchHabitsUsingUnitEvent _self;
  final $Res Function(_WatchHabitsUsingUnitEvent) _then;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unitId = null,}) {
  return _then(_WatchHabitsUsingUnitEvent(
null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CreateHabitUnitEvent implements CustomHabitUnitBlocEvent {
  const _CreateHabitUnitEvent(this.dto);
  

 final  HabitUnitCreationDto dto;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateHabitUnitEventCopyWith<_CreateHabitUnitEvent> get copyWith => __$CreateHabitUnitEventCopyWithImpl<_CreateHabitUnitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateHabitUnitEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'CustomHabitUnitBlocEvent.createHabitUnit(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$CreateHabitUnitEventCopyWith<$Res> implements $CustomHabitUnitBlocEventCopyWith<$Res> {
  factory _$CreateHabitUnitEventCopyWith(_CreateHabitUnitEvent value, $Res Function(_CreateHabitUnitEvent) _then) = __$CreateHabitUnitEventCopyWithImpl;
@useResult
$Res call({
 HabitUnitCreationDto dto
});




}
/// @nodoc
class __$CreateHabitUnitEventCopyWithImpl<$Res>
    implements _$CreateHabitUnitEventCopyWith<$Res> {
  __$CreateHabitUnitEventCopyWithImpl(this._self, this._then);

  final _CreateHabitUnitEvent _self;
  final $Res Function(_CreateHabitUnitEvent) _then;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_CreateHabitUnitEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as HabitUnitCreationDto,
  ));
}


}

/// @nodoc


class _UpdateHabitUnitEvent implements CustomHabitUnitBlocEvent {
  const _UpdateHabitUnitEvent(this.dto);
  

 final  HabitUnitUpdateDto dto;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateHabitUnitEventCopyWith<_UpdateHabitUnitEvent> get copyWith => __$UpdateHabitUnitEventCopyWithImpl<_UpdateHabitUnitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateHabitUnitEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'CustomHabitUnitBlocEvent.updateHabitUnit(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UpdateHabitUnitEventCopyWith<$Res> implements $CustomHabitUnitBlocEventCopyWith<$Res> {
  factory _$UpdateHabitUnitEventCopyWith(_UpdateHabitUnitEvent value, $Res Function(_UpdateHabitUnitEvent) _then) = __$UpdateHabitUnitEventCopyWithImpl;
@useResult
$Res call({
 HabitUnitUpdateDto dto
});




}
/// @nodoc
class __$UpdateHabitUnitEventCopyWithImpl<$Res>
    implements _$UpdateHabitUnitEventCopyWith<$Res> {
  __$UpdateHabitUnitEventCopyWithImpl(this._self, this._then);

  final _UpdateHabitUnitEvent _self;
  final $Res Function(_UpdateHabitUnitEvent) _then;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UpdateHabitUnitEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as HabitUnitUpdateDto,
  ));
}


}

/// @nodoc


class _DeleteHabitUnitEvent implements CustomHabitUnitBlocEvent {
  const _DeleteHabitUnitEvent(this.unit);
  

 final  HabitUnit unit;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteHabitUnitEventCopyWith<_DeleteHabitUnitEvent> get copyWith => __$DeleteHabitUnitEventCopyWithImpl<_DeleteHabitUnitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteHabitUnitEvent&&(identical(other.unit, unit) || other.unit == unit));
}


@override
int get hashCode => Object.hash(runtimeType,unit);

@override
String toString() {
  return 'CustomHabitUnitBlocEvent.deleteHabitUnit(unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$DeleteHabitUnitEventCopyWith<$Res> implements $CustomHabitUnitBlocEventCopyWith<$Res> {
  factory _$DeleteHabitUnitEventCopyWith(_DeleteHabitUnitEvent value, $Res Function(_DeleteHabitUnitEvent) _then) = __$DeleteHabitUnitEventCopyWithImpl;
@useResult
$Res call({
 HabitUnit unit
});


$HabitUnitCopyWith<$Res> get unit;

}
/// @nodoc
class __$DeleteHabitUnitEventCopyWithImpl<$Res>
    implements _$DeleteHabitUnitEventCopyWith<$Res> {
  __$DeleteHabitUnitEventCopyWithImpl(this._self, this._then);

  final _DeleteHabitUnitEvent _self;
  final $Res Function(_DeleteHabitUnitEvent) _then;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unit = null,}) {
  return _then(_DeleteHabitUnitEvent(
null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as HabitUnit,
  ));
}

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<$Res> get unit {
  
  return $HabitUnitCopyWith<$Res>(_self.unit, (value) {
    return _then(_self.copyWith(unit: value));
  });
}
}

/// @nodoc


class _UndoHabitUnitDeletionEvent implements CustomHabitUnitBlocEvent {
  const _UndoHabitUnitDeletionEvent(this.unit);
  

 final  HabitUnit unit;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UndoHabitUnitDeletionEventCopyWith<_UndoHabitUnitDeletionEvent> get copyWith => __$UndoHabitUnitDeletionEventCopyWithImpl<_UndoHabitUnitDeletionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UndoHabitUnitDeletionEvent&&(identical(other.unit, unit) || other.unit == unit));
}


@override
int get hashCode => Object.hash(runtimeType,unit);

@override
String toString() {
  return 'CustomHabitUnitBlocEvent.undoHabitUnitDeletion(unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$UndoHabitUnitDeletionEventCopyWith<$Res> implements $CustomHabitUnitBlocEventCopyWith<$Res> {
  factory _$UndoHabitUnitDeletionEventCopyWith(_UndoHabitUnitDeletionEvent value, $Res Function(_UndoHabitUnitDeletionEvent) _then) = __$UndoHabitUnitDeletionEventCopyWithImpl;
@useResult
$Res call({
 HabitUnit unit
});


$HabitUnitCopyWith<$Res> get unit;

}
/// @nodoc
class __$UndoHabitUnitDeletionEventCopyWithImpl<$Res>
    implements _$UndoHabitUnitDeletionEventCopyWith<$Res> {
  __$UndoHabitUnitDeletionEventCopyWithImpl(this._self, this._then);

  final _UndoHabitUnitDeletionEvent _self;
  final $Res Function(_UndoHabitUnitDeletionEvent) _then;

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unit = null,}) {
  return _then(_UndoHabitUnitDeletionEvent(
null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as HabitUnit,
  ));
}

/// Create a copy of CustomHabitUnitBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitUnitCopyWith<$Res> get unit {
  
  return $HabitUnitCopyWith<$Res>(_self.unit, (value) {
    return _then(_self.copyWith(unit: value));
  });
}
}

/// @nodoc
mixin _$CustomHabitUnitBlocState {

 List<HabitUnit> get customUnits; List<String> get habitsUsingSelectedCustomUnit;
/// Create a copy of CustomHabitUnitBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomHabitUnitBlocStateCopyWith<CustomHabitUnitBlocState> get copyWith => _$CustomHabitUnitBlocStateCopyWithImpl<CustomHabitUnitBlocState>(this as CustomHabitUnitBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomHabitUnitBlocState&&const DeepCollectionEquality().equals(other.customUnits, customUnits)&&const DeepCollectionEquality().equals(other.habitsUsingSelectedCustomUnit, habitsUsingSelectedCustomUnit));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(customUnits),const DeepCollectionEquality().hash(habitsUsingSelectedCustomUnit));

@override
String toString() {
  return 'CustomHabitUnitBlocState(customUnits: $customUnits, habitsUsingSelectedCustomUnit: $habitsUsingSelectedCustomUnit)';
}


}

/// @nodoc
abstract mixin class $CustomHabitUnitBlocStateCopyWith<$Res>  {
  factory $CustomHabitUnitBlocStateCopyWith(CustomHabitUnitBlocState value, $Res Function(CustomHabitUnitBlocState) _then) = _$CustomHabitUnitBlocStateCopyWithImpl;
@useResult
$Res call({
 List<HabitUnit> customUnits, List<String> habitsUsingSelectedCustomUnit
});




}
/// @nodoc
class _$CustomHabitUnitBlocStateCopyWithImpl<$Res>
    implements $CustomHabitUnitBlocStateCopyWith<$Res> {
  _$CustomHabitUnitBlocStateCopyWithImpl(this._self, this._then);

  final CustomHabitUnitBlocState _self;
  final $Res Function(CustomHabitUnitBlocState) _then;

/// Create a copy of CustomHabitUnitBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customUnits = null,Object? habitsUsingSelectedCustomUnit = null,}) {
  return _then(_self.copyWith(
customUnits: null == customUnits ? _self.customUnits : customUnits // ignore: cast_nullable_to_non_nullable
as List<HabitUnit>,habitsUsingSelectedCustomUnit: null == habitsUsingSelectedCustomUnit ? _self.habitsUsingSelectedCustomUnit : habitsUsingSelectedCustomUnit // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomHabitUnitBlocState].
extension CustomHabitUnitBlocStatePatterns on CustomHabitUnitBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomHabitUnitBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomHabitUnitBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomHabitUnitBlocState value)  $default,){
final _that = this;
switch (_that) {
case _CustomHabitUnitBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomHabitUnitBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _CustomHabitUnitBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HabitUnit> customUnits,  List<String> habitsUsingSelectedCustomUnit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomHabitUnitBlocState() when $default != null:
return $default(_that.customUnits,_that.habitsUsingSelectedCustomUnit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HabitUnit> customUnits,  List<String> habitsUsingSelectedCustomUnit)  $default,) {final _that = this;
switch (_that) {
case _CustomHabitUnitBlocState():
return $default(_that.customUnits,_that.habitsUsingSelectedCustomUnit);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HabitUnit> customUnits,  List<String> habitsUsingSelectedCustomUnit)?  $default,) {final _that = this;
switch (_that) {
case _CustomHabitUnitBlocState() when $default != null:
return $default(_that.customUnits,_that.habitsUsingSelectedCustomUnit);case _:
  return null;

}
}

}

/// @nodoc


class _CustomHabitUnitBlocState implements CustomHabitUnitBlocState {
  const _CustomHabitUnitBlocState({final  List<HabitUnit> customUnits = const [], final  List<String> habitsUsingSelectedCustomUnit = const []}): _customUnits = customUnits,_habitsUsingSelectedCustomUnit = habitsUsingSelectedCustomUnit;
  

 final  List<HabitUnit> _customUnits;
@override@JsonKey() List<HabitUnit> get customUnits {
  if (_customUnits is EqualUnmodifiableListView) return _customUnits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customUnits);
}

 final  List<String> _habitsUsingSelectedCustomUnit;
@override@JsonKey() List<String> get habitsUsingSelectedCustomUnit {
  if (_habitsUsingSelectedCustomUnit is EqualUnmodifiableListView) return _habitsUsingSelectedCustomUnit;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitsUsingSelectedCustomUnit);
}


/// Create a copy of CustomHabitUnitBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomHabitUnitBlocStateCopyWith<_CustomHabitUnitBlocState> get copyWith => __$CustomHabitUnitBlocStateCopyWithImpl<_CustomHabitUnitBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomHabitUnitBlocState&&const DeepCollectionEquality().equals(other._customUnits, _customUnits)&&const DeepCollectionEquality().equals(other._habitsUsingSelectedCustomUnit, _habitsUsingSelectedCustomUnit));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_customUnits),const DeepCollectionEquality().hash(_habitsUsingSelectedCustomUnit));

@override
String toString() {
  return 'CustomHabitUnitBlocState(customUnits: $customUnits, habitsUsingSelectedCustomUnit: $habitsUsingSelectedCustomUnit)';
}


}

/// @nodoc
abstract mixin class _$CustomHabitUnitBlocStateCopyWith<$Res> implements $CustomHabitUnitBlocStateCopyWith<$Res> {
  factory _$CustomHabitUnitBlocStateCopyWith(_CustomHabitUnitBlocState value, $Res Function(_CustomHabitUnitBlocState) _then) = __$CustomHabitUnitBlocStateCopyWithImpl;
@override @useResult
$Res call({
 List<HabitUnit> customUnits, List<String> habitsUsingSelectedCustomUnit
});




}
/// @nodoc
class __$CustomHabitUnitBlocStateCopyWithImpl<$Res>
    implements _$CustomHabitUnitBlocStateCopyWith<$Res> {
  __$CustomHabitUnitBlocStateCopyWithImpl(this._self, this._then);

  final _CustomHabitUnitBlocState _self;
  final $Res Function(_CustomHabitUnitBlocState) _then;

/// Create a copy of CustomHabitUnitBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customUnits = null,Object? habitsUsingSelectedCustomUnit = null,}) {
  return _then(_CustomHabitUnitBlocState(
customUnits: null == customUnits ? _self._customUnits : customUnits // ignore: cast_nullable_to_non_nullable
as List<HabitUnit>,habitsUsingSelectedCustomUnit: null == habitsUsingSelectedCustomUnit ? _self._habitsUsingSelectedCustomUnit : habitsUsingSelectedCustomUnit // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
