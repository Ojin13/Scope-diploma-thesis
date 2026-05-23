// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_habit_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeHabitDetailBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeHabitDetailBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PremadeHabitDetailBlocEvent()';
}


}

/// @nodoc
class $PremadeHabitDetailBlocEventCopyWith<$Res>  {
$PremadeHabitDetailBlocEventCopyWith(PremadeHabitDetailBlocEvent _, $Res Function(PremadeHabitDetailBlocEvent) __);
}


/// Adds pattern-matching-related methods to [PremadeHabitDetailBlocEvent].
extension PremadeHabitDetailBlocEventPatterns on PremadeHabitDetailBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadPremadeHabitEvent value)?  loadPremadeHabit,TResult Function( _DeleteHabitEvent value)?  deleteHabit,TResult Function( _ResetHabitEvent value)?  resetHabit,TResult Function( _UnlinkPremadeHabitEvent value)?  unlinkPremadeHabit,TResult Function( _GoalSettingsUpdateEvent value)?  goalSettingsUpdate,TResult Function( _CreateHabitFromCacheEvent value)?  createHabitFromCache,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadPremadeHabitEvent() when loadPremadeHabit != null:
return loadPremadeHabit(_that);case _DeleteHabitEvent() when deleteHabit != null:
return deleteHabit(_that);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that);case _UnlinkPremadeHabitEvent() when unlinkPremadeHabit != null:
return unlinkPremadeHabit(_that);case _GoalSettingsUpdateEvent() when goalSettingsUpdate != null:
return goalSettingsUpdate(_that);case _CreateHabitFromCacheEvent() when createHabitFromCache != null:
return createHabitFromCache(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadPremadeHabitEvent value)  loadPremadeHabit,required TResult Function( _DeleteHabitEvent value)  deleteHabit,required TResult Function( _ResetHabitEvent value)  resetHabit,required TResult Function( _UnlinkPremadeHabitEvent value)  unlinkPremadeHabit,required TResult Function( _GoalSettingsUpdateEvent value)  goalSettingsUpdate,required TResult Function( _CreateHabitFromCacheEvent value)  createHabitFromCache,}){
final _that = this;
switch (_that) {
case _LoadPremadeHabitEvent():
return loadPremadeHabit(_that);case _DeleteHabitEvent():
return deleteHabit(_that);case _ResetHabitEvent():
return resetHabit(_that);case _UnlinkPremadeHabitEvent():
return unlinkPremadeHabit(_that);case _GoalSettingsUpdateEvent():
return goalSettingsUpdate(_that);case _CreateHabitFromCacheEvent():
return createHabitFromCache(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadPremadeHabitEvent value)?  loadPremadeHabit,TResult? Function( _DeleteHabitEvent value)?  deleteHabit,TResult? Function( _ResetHabitEvent value)?  resetHabit,TResult? Function( _UnlinkPremadeHabitEvent value)?  unlinkPremadeHabit,TResult? Function( _GoalSettingsUpdateEvent value)?  goalSettingsUpdate,TResult? Function( _CreateHabitFromCacheEvent value)?  createHabitFromCache,}){
final _that = this;
switch (_that) {
case _LoadPremadeHabitEvent() when loadPremadeHabit != null:
return loadPremadeHabit(_that);case _DeleteHabitEvent() when deleteHabit != null:
return deleteHabit(_that);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that);case _UnlinkPremadeHabitEvent() when unlinkPremadeHabit != null:
return unlinkPremadeHabit(_that);case _GoalSettingsUpdateEvent() when goalSettingsUpdate != null:
return goalSettingsUpdate(_that);case _CreateHabitFromCacheEvent() when createHabitFromCache != null:
return createHabitFromCache(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String premadeHabitId,  bool isFromCache)?  loadPremadeHabit,TResult Function( Habit habit)?  deleteHabit,TResult Function( Habit habit)?  resetHabit,TResult Function( Habit habit)?  unlinkPremadeHabit,TResult Function( GoalSettingsUpdateDto dto)?  goalSettingsUpdate,TResult Function( CreateHabitFromCacheDto dto)?  createHabitFromCache,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadPremadeHabitEvent() when loadPremadeHabit != null:
return loadPremadeHabit(_that.premadeHabitId,_that.isFromCache);case _DeleteHabitEvent() when deleteHabit != null:
return deleteHabit(_that.habit);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that.habit);case _UnlinkPremadeHabitEvent() when unlinkPremadeHabit != null:
return unlinkPremadeHabit(_that.habit);case _GoalSettingsUpdateEvent() when goalSettingsUpdate != null:
return goalSettingsUpdate(_that.dto);case _CreateHabitFromCacheEvent() when createHabitFromCache != null:
return createHabitFromCache(_that.dto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String premadeHabitId,  bool isFromCache)  loadPremadeHabit,required TResult Function( Habit habit)  deleteHabit,required TResult Function( Habit habit)  resetHabit,required TResult Function( Habit habit)  unlinkPremadeHabit,required TResult Function( GoalSettingsUpdateDto dto)  goalSettingsUpdate,required TResult Function( CreateHabitFromCacheDto dto)  createHabitFromCache,}) {final _that = this;
switch (_that) {
case _LoadPremadeHabitEvent():
return loadPremadeHabit(_that.premadeHabitId,_that.isFromCache);case _DeleteHabitEvent():
return deleteHabit(_that.habit);case _ResetHabitEvent():
return resetHabit(_that.habit);case _UnlinkPremadeHabitEvent():
return unlinkPremadeHabit(_that.habit);case _GoalSettingsUpdateEvent():
return goalSettingsUpdate(_that.dto);case _CreateHabitFromCacheEvent():
return createHabitFromCache(_that.dto);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String premadeHabitId,  bool isFromCache)?  loadPremadeHabit,TResult? Function( Habit habit)?  deleteHabit,TResult? Function( Habit habit)?  resetHabit,TResult? Function( Habit habit)?  unlinkPremadeHabit,TResult? Function( GoalSettingsUpdateDto dto)?  goalSettingsUpdate,TResult? Function( CreateHabitFromCacheDto dto)?  createHabitFromCache,}) {final _that = this;
switch (_that) {
case _LoadPremadeHabitEvent() when loadPremadeHabit != null:
return loadPremadeHabit(_that.premadeHabitId,_that.isFromCache);case _DeleteHabitEvent() when deleteHabit != null:
return deleteHabit(_that.habit);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that.habit);case _UnlinkPremadeHabitEvent() when unlinkPremadeHabit != null:
return unlinkPremadeHabit(_that.habit);case _GoalSettingsUpdateEvent() when goalSettingsUpdate != null:
return goalSettingsUpdate(_that.dto);case _CreateHabitFromCacheEvent() when createHabitFromCache != null:
return createHabitFromCache(_that.dto);case _:
  return null;

}
}

}

/// @nodoc


class _LoadPremadeHabitEvent implements PremadeHabitDetailBlocEvent {
  const _LoadPremadeHabitEvent(this.premadeHabitId, {required this.isFromCache});
  

 final  String premadeHabitId;
 final  bool isFromCache;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadPremadeHabitEventCopyWith<_LoadPremadeHabitEvent> get copyWith => __$LoadPremadeHabitEventCopyWithImpl<_LoadPremadeHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadPremadeHabitEvent&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache));
}


@override
int get hashCode => Object.hash(runtimeType,premadeHabitId,isFromCache);

@override
String toString() {
  return 'PremadeHabitDetailBlocEvent.loadPremadeHabit(premadeHabitId: $premadeHabitId, isFromCache: $isFromCache)';
}


}

/// @nodoc
abstract mixin class _$LoadPremadeHabitEventCopyWith<$Res> implements $PremadeHabitDetailBlocEventCopyWith<$Res> {
  factory _$LoadPremadeHabitEventCopyWith(_LoadPremadeHabitEvent value, $Res Function(_LoadPremadeHabitEvent) _then) = __$LoadPremadeHabitEventCopyWithImpl;
@useResult
$Res call({
 String premadeHabitId, bool isFromCache
});




}
/// @nodoc
class __$LoadPremadeHabitEventCopyWithImpl<$Res>
    implements _$LoadPremadeHabitEventCopyWith<$Res> {
  __$LoadPremadeHabitEventCopyWithImpl(this._self, this._then);

  final _LoadPremadeHabitEvent _self;
  final $Res Function(_LoadPremadeHabitEvent) _then;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? premadeHabitId = null,Object? isFromCache = null,}) {
  return _then(_LoadPremadeHabitEvent(
null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _DeleteHabitEvent implements PremadeHabitDetailBlocEvent {
  const _DeleteHabitEvent(this.habit);
  

 final  Habit habit;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteHabitEventCopyWith<_DeleteHabitEvent> get copyWith => __$DeleteHabitEventCopyWithImpl<_DeleteHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteHabitEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'PremadeHabitDetailBlocEvent.deleteHabit(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$DeleteHabitEventCopyWith<$Res> implements $PremadeHabitDetailBlocEventCopyWith<$Res> {
  factory _$DeleteHabitEventCopyWith(_DeleteHabitEvent value, $Res Function(_DeleteHabitEvent) _then) = __$DeleteHabitEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$DeleteHabitEventCopyWithImpl<$Res>
    implements _$DeleteHabitEventCopyWith<$Res> {
  __$DeleteHabitEventCopyWithImpl(this._self, this._then);

  final _DeleteHabitEvent _self;
  final $Res Function(_DeleteHabitEvent) _then;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_DeleteHabitEvent(
null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res> get habit {
  
  return $HabitCopyWith<$Res>(_self.habit, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

/// @nodoc


class _ResetHabitEvent implements PremadeHabitDetailBlocEvent {
  const _ResetHabitEvent(this.habit);
  

 final  Habit habit;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetHabitEventCopyWith<_ResetHabitEvent> get copyWith => __$ResetHabitEventCopyWithImpl<_ResetHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetHabitEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'PremadeHabitDetailBlocEvent.resetHabit(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$ResetHabitEventCopyWith<$Res> implements $PremadeHabitDetailBlocEventCopyWith<$Res> {
  factory _$ResetHabitEventCopyWith(_ResetHabitEvent value, $Res Function(_ResetHabitEvent) _then) = __$ResetHabitEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$ResetHabitEventCopyWithImpl<$Res>
    implements _$ResetHabitEventCopyWith<$Res> {
  __$ResetHabitEventCopyWithImpl(this._self, this._then);

  final _ResetHabitEvent _self;
  final $Res Function(_ResetHabitEvent) _then;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_ResetHabitEvent(
null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res> get habit {
  
  return $HabitCopyWith<$Res>(_self.habit, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

/// @nodoc


class _UnlinkPremadeHabitEvent implements PremadeHabitDetailBlocEvent {
  const _UnlinkPremadeHabitEvent(this.habit);
  

 final  Habit habit;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnlinkPremadeHabitEventCopyWith<_UnlinkPremadeHabitEvent> get copyWith => __$UnlinkPremadeHabitEventCopyWithImpl<_UnlinkPremadeHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnlinkPremadeHabitEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'PremadeHabitDetailBlocEvent.unlinkPremadeHabit(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$UnlinkPremadeHabitEventCopyWith<$Res> implements $PremadeHabitDetailBlocEventCopyWith<$Res> {
  factory _$UnlinkPremadeHabitEventCopyWith(_UnlinkPremadeHabitEvent value, $Res Function(_UnlinkPremadeHabitEvent) _then) = __$UnlinkPremadeHabitEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$UnlinkPremadeHabitEventCopyWithImpl<$Res>
    implements _$UnlinkPremadeHabitEventCopyWith<$Res> {
  __$UnlinkPremadeHabitEventCopyWithImpl(this._self, this._then);

  final _UnlinkPremadeHabitEvent _self;
  final $Res Function(_UnlinkPremadeHabitEvent) _then;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_UnlinkPremadeHabitEvent(
null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res> get habit {
  
  return $HabitCopyWith<$Res>(_self.habit, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

/// @nodoc


class _GoalSettingsUpdateEvent implements PremadeHabitDetailBlocEvent {
  const _GoalSettingsUpdateEvent(this.dto);
  

 final  GoalSettingsUpdateDto dto;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalSettingsUpdateEventCopyWith<_GoalSettingsUpdateEvent> get copyWith => __$GoalSettingsUpdateEventCopyWithImpl<_GoalSettingsUpdateEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalSettingsUpdateEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'PremadeHabitDetailBlocEvent.goalSettingsUpdate(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$GoalSettingsUpdateEventCopyWith<$Res> implements $PremadeHabitDetailBlocEventCopyWith<$Res> {
  factory _$GoalSettingsUpdateEventCopyWith(_GoalSettingsUpdateEvent value, $Res Function(_GoalSettingsUpdateEvent) _then) = __$GoalSettingsUpdateEventCopyWithImpl;
@useResult
$Res call({
 GoalSettingsUpdateDto dto
});




}
/// @nodoc
class __$GoalSettingsUpdateEventCopyWithImpl<$Res>
    implements _$GoalSettingsUpdateEventCopyWith<$Res> {
  __$GoalSettingsUpdateEventCopyWithImpl(this._self, this._then);

  final _GoalSettingsUpdateEvent _self;
  final $Res Function(_GoalSettingsUpdateEvent) _then;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_GoalSettingsUpdateEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as GoalSettingsUpdateDto,
  ));
}


}

/// @nodoc


class _CreateHabitFromCacheEvent implements PremadeHabitDetailBlocEvent {
  const _CreateHabitFromCacheEvent(this.dto);
  

 final  CreateHabitFromCacheDto dto;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateHabitFromCacheEventCopyWith<_CreateHabitFromCacheEvent> get copyWith => __$CreateHabitFromCacheEventCopyWithImpl<_CreateHabitFromCacheEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateHabitFromCacheEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'PremadeHabitDetailBlocEvent.createHabitFromCache(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$CreateHabitFromCacheEventCopyWith<$Res> implements $PremadeHabitDetailBlocEventCopyWith<$Res> {
  factory _$CreateHabitFromCacheEventCopyWith(_CreateHabitFromCacheEvent value, $Res Function(_CreateHabitFromCacheEvent) _then) = __$CreateHabitFromCacheEventCopyWithImpl;
@useResult
$Res call({
 CreateHabitFromCacheDto dto
});




}
/// @nodoc
class __$CreateHabitFromCacheEventCopyWithImpl<$Res>
    implements _$CreateHabitFromCacheEventCopyWith<$Res> {
  __$CreateHabitFromCacheEventCopyWithImpl(this._self, this._then);

  final _CreateHabitFromCacheEvent _self;
  final $Res Function(_CreateHabitFromCacheEvent) _then;

/// Create a copy of PremadeHabitDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_CreateHabitFromCacheEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as CreateHabitFromCacheDto,
  ));
}


}

/// @nodoc
mixin _$PremadeHabitDetailBlocState {

 PremadeHabitDetailBlocStatus get status; PremadeHabit? get premadeHabit; Habit? get existingHabit; Map<ProjectionTimePeriod, List<HabitCompletionProjection>> get projectionsByPeriod; String? get errorMessage; double get projectedNumberOfCompletionsPerMonth; double get projectedNumberOfCompletionsPerSixMonths; double get projectedNumberOfCompletionsPerYear; double get projectedNumberOfCompletionsPerFiveYears; double get projectedNumberOfCompletionsPerTenYears; String get projectionDescriptionPerMonth; String get projectionDescriptionPerSixMonths; String get projectionDescriptionPerYear; String get projectionDescriptionPerFiveYears; String get projectionDescriptionPerTenYears; String? get createdHabitId; String? get unlinkedHabitId;
/// Create a copy of PremadeHabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeHabitDetailBlocStateCopyWith<PremadeHabitDetailBlocState> get copyWith => _$PremadeHabitDetailBlocStateCopyWithImpl<PremadeHabitDetailBlocState>(this as PremadeHabitDetailBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeHabitDetailBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.premadeHabit, premadeHabit) || other.premadeHabit == premadeHabit)&&(identical(other.existingHabit, existingHabit) || other.existingHabit == existingHabit)&&const DeepCollectionEquality().equals(other.projectionsByPeriod, projectionsByPeriod)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.projectedNumberOfCompletionsPerMonth, projectedNumberOfCompletionsPerMonth) || other.projectedNumberOfCompletionsPerMonth == projectedNumberOfCompletionsPerMonth)&&(identical(other.projectedNumberOfCompletionsPerSixMonths, projectedNumberOfCompletionsPerSixMonths) || other.projectedNumberOfCompletionsPerSixMonths == projectedNumberOfCompletionsPerSixMonths)&&(identical(other.projectedNumberOfCompletionsPerYear, projectedNumberOfCompletionsPerYear) || other.projectedNumberOfCompletionsPerYear == projectedNumberOfCompletionsPerYear)&&(identical(other.projectedNumberOfCompletionsPerFiveYears, projectedNumberOfCompletionsPerFiveYears) || other.projectedNumberOfCompletionsPerFiveYears == projectedNumberOfCompletionsPerFiveYears)&&(identical(other.projectedNumberOfCompletionsPerTenYears, projectedNumberOfCompletionsPerTenYears) || other.projectedNumberOfCompletionsPerTenYears == projectedNumberOfCompletionsPerTenYears)&&(identical(other.projectionDescriptionPerMonth, projectionDescriptionPerMonth) || other.projectionDescriptionPerMonth == projectionDescriptionPerMonth)&&(identical(other.projectionDescriptionPerSixMonths, projectionDescriptionPerSixMonths) || other.projectionDescriptionPerSixMonths == projectionDescriptionPerSixMonths)&&(identical(other.projectionDescriptionPerYear, projectionDescriptionPerYear) || other.projectionDescriptionPerYear == projectionDescriptionPerYear)&&(identical(other.projectionDescriptionPerFiveYears, projectionDescriptionPerFiveYears) || other.projectionDescriptionPerFiveYears == projectionDescriptionPerFiveYears)&&(identical(other.projectionDescriptionPerTenYears, projectionDescriptionPerTenYears) || other.projectionDescriptionPerTenYears == projectionDescriptionPerTenYears)&&(identical(other.createdHabitId, createdHabitId) || other.createdHabitId == createdHabitId)&&(identical(other.unlinkedHabitId, unlinkedHabitId) || other.unlinkedHabitId == unlinkedHabitId));
}


@override
int get hashCode => Object.hash(runtimeType,status,premadeHabit,existingHabit,const DeepCollectionEquality().hash(projectionsByPeriod),errorMessage,projectedNumberOfCompletionsPerMonth,projectedNumberOfCompletionsPerSixMonths,projectedNumberOfCompletionsPerYear,projectedNumberOfCompletionsPerFiveYears,projectedNumberOfCompletionsPerTenYears,projectionDescriptionPerMonth,projectionDescriptionPerSixMonths,projectionDescriptionPerYear,projectionDescriptionPerFiveYears,projectionDescriptionPerTenYears,createdHabitId,unlinkedHabitId);

@override
String toString() {
  return 'PremadeHabitDetailBlocState(status: $status, premadeHabit: $premadeHabit, existingHabit: $existingHabit, projectionsByPeriod: $projectionsByPeriod, errorMessage: $errorMessage, projectedNumberOfCompletionsPerMonth: $projectedNumberOfCompletionsPerMonth, projectedNumberOfCompletionsPerSixMonths: $projectedNumberOfCompletionsPerSixMonths, projectedNumberOfCompletionsPerYear: $projectedNumberOfCompletionsPerYear, projectedNumberOfCompletionsPerFiveYears: $projectedNumberOfCompletionsPerFiveYears, projectedNumberOfCompletionsPerTenYears: $projectedNumberOfCompletionsPerTenYears, projectionDescriptionPerMonth: $projectionDescriptionPerMonth, projectionDescriptionPerSixMonths: $projectionDescriptionPerSixMonths, projectionDescriptionPerYear: $projectionDescriptionPerYear, projectionDescriptionPerFiveYears: $projectionDescriptionPerFiveYears, projectionDescriptionPerTenYears: $projectionDescriptionPerTenYears, createdHabitId: $createdHabitId, unlinkedHabitId: $unlinkedHabitId)';
}


}

/// @nodoc
abstract mixin class $PremadeHabitDetailBlocStateCopyWith<$Res>  {
  factory $PremadeHabitDetailBlocStateCopyWith(PremadeHabitDetailBlocState value, $Res Function(PremadeHabitDetailBlocState) _then) = _$PremadeHabitDetailBlocStateCopyWithImpl;
@useResult
$Res call({
 PremadeHabitDetailBlocStatus status, PremadeHabit? premadeHabit, Habit? existingHabit, Map<ProjectionTimePeriod, List<HabitCompletionProjection>> projectionsByPeriod, String? errorMessage, double projectedNumberOfCompletionsPerMonth, double projectedNumberOfCompletionsPerSixMonths, double projectedNumberOfCompletionsPerYear, double projectedNumberOfCompletionsPerFiveYears, double projectedNumberOfCompletionsPerTenYears, String projectionDescriptionPerMonth, String projectionDescriptionPerSixMonths, String projectionDescriptionPerYear, String projectionDescriptionPerFiveYears, String projectionDescriptionPerTenYears, String? createdHabitId, String? unlinkedHabitId
});


$PremadeHabitCopyWith<$Res>? get premadeHabit;$HabitCopyWith<$Res>? get existingHabit;

}
/// @nodoc
class _$PremadeHabitDetailBlocStateCopyWithImpl<$Res>
    implements $PremadeHabitDetailBlocStateCopyWith<$Res> {
  _$PremadeHabitDetailBlocStateCopyWithImpl(this._self, this._then);

  final PremadeHabitDetailBlocState _self;
  final $Res Function(PremadeHabitDetailBlocState) _then;

/// Create a copy of PremadeHabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? premadeHabit = freezed,Object? existingHabit = freezed,Object? projectionsByPeriod = null,Object? errorMessage = freezed,Object? projectedNumberOfCompletionsPerMonth = null,Object? projectedNumberOfCompletionsPerSixMonths = null,Object? projectedNumberOfCompletionsPerYear = null,Object? projectedNumberOfCompletionsPerFiveYears = null,Object? projectedNumberOfCompletionsPerTenYears = null,Object? projectionDescriptionPerMonth = null,Object? projectionDescriptionPerSixMonths = null,Object? projectionDescriptionPerYear = null,Object? projectionDescriptionPerFiveYears = null,Object? projectionDescriptionPerTenYears = null,Object? createdHabitId = freezed,Object? unlinkedHabitId = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PremadeHabitDetailBlocStatus,premadeHabit: freezed == premadeHabit ? _self.premadeHabit : premadeHabit // ignore: cast_nullable_to_non_nullable
as PremadeHabit?,existingHabit: freezed == existingHabit ? _self.existingHabit : existingHabit // ignore: cast_nullable_to_non_nullable
as Habit?,projectionsByPeriod: null == projectionsByPeriod ? _self.projectionsByPeriod : projectionsByPeriod // ignore: cast_nullable_to_non_nullable
as Map<ProjectionTimePeriod, List<HabitCompletionProjection>>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,projectedNumberOfCompletionsPerMonth: null == projectedNumberOfCompletionsPerMonth ? _self.projectedNumberOfCompletionsPerMonth : projectedNumberOfCompletionsPerMonth // ignore: cast_nullable_to_non_nullable
as double,projectedNumberOfCompletionsPerSixMonths: null == projectedNumberOfCompletionsPerSixMonths ? _self.projectedNumberOfCompletionsPerSixMonths : projectedNumberOfCompletionsPerSixMonths // ignore: cast_nullable_to_non_nullable
as double,projectedNumberOfCompletionsPerYear: null == projectedNumberOfCompletionsPerYear ? _self.projectedNumberOfCompletionsPerYear : projectedNumberOfCompletionsPerYear // ignore: cast_nullable_to_non_nullable
as double,projectedNumberOfCompletionsPerFiveYears: null == projectedNumberOfCompletionsPerFiveYears ? _self.projectedNumberOfCompletionsPerFiveYears : projectedNumberOfCompletionsPerFiveYears // ignore: cast_nullable_to_non_nullable
as double,projectedNumberOfCompletionsPerTenYears: null == projectedNumberOfCompletionsPerTenYears ? _self.projectedNumberOfCompletionsPerTenYears : projectedNumberOfCompletionsPerTenYears // ignore: cast_nullable_to_non_nullable
as double,projectionDescriptionPerMonth: null == projectionDescriptionPerMonth ? _self.projectionDescriptionPerMonth : projectionDescriptionPerMonth // ignore: cast_nullable_to_non_nullable
as String,projectionDescriptionPerSixMonths: null == projectionDescriptionPerSixMonths ? _self.projectionDescriptionPerSixMonths : projectionDescriptionPerSixMonths // ignore: cast_nullable_to_non_nullable
as String,projectionDescriptionPerYear: null == projectionDescriptionPerYear ? _self.projectionDescriptionPerYear : projectionDescriptionPerYear // ignore: cast_nullable_to_non_nullable
as String,projectionDescriptionPerFiveYears: null == projectionDescriptionPerFiveYears ? _self.projectionDescriptionPerFiveYears : projectionDescriptionPerFiveYears // ignore: cast_nullable_to_non_nullable
as String,projectionDescriptionPerTenYears: null == projectionDescriptionPerTenYears ? _self.projectionDescriptionPerTenYears : projectionDescriptionPerTenYears // ignore: cast_nullable_to_non_nullable
as String,createdHabitId: freezed == createdHabitId ? _self.createdHabitId : createdHabitId // ignore: cast_nullable_to_non_nullable
as String?,unlinkedHabitId: freezed == unlinkedHabitId ? _self.unlinkedHabitId : unlinkedHabitId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PremadeHabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeHabitCopyWith<$Res>? get premadeHabit {
    if (_self.premadeHabit == null) {
    return null;
  }

  return $PremadeHabitCopyWith<$Res>(_self.premadeHabit!, (value) {
    return _then(_self.copyWith(premadeHabit: value));
  });
}/// Create a copy of PremadeHabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get existingHabit {
    if (_self.existingHabit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.existingHabit!, (value) {
    return _then(_self.copyWith(existingHabit: value));
  });
}
}


/// Adds pattern-matching-related methods to [PremadeHabitDetailBlocState].
extension PremadeHabitDetailBlocStatePatterns on PremadeHabitDetailBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeHabitDetailBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeHabitDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeHabitDetailBlocState value)  $default,){
final _that = this;
switch (_that) {
case _PremadeHabitDetailBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeHabitDetailBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeHabitDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PremadeHabitDetailBlocStatus status,  PremadeHabit? premadeHabit,  Habit? existingHabit,  Map<ProjectionTimePeriod, List<HabitCompletionProjection>> projectionsByPeriod,  String? errorMessage,  double projectedNumberOfCompletionsPerMonth,  double projectedNumberOfCompletionsPerSixMonths,  double projectedNumberOfCompletionsPerYear,  double projectedNumberOfCompletionsPerFiveYears,  double projectedNumberOfCompletionsPerTenYears,  String projectionDescriptionPerMonth,  String projectionDescriptionPerSixMonths,  String projectionDescriptionPerYear,  String projectionDescriptionPerFiveYears,  String projectionDescriptionPerTenYears,  String? createdHabitId,  String? unlinkedHabitId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeHabitDetailBlocState() when $default != null:
return $default(_that.status,_that.premadeHabit,_that.existingHabit,_that.projectionsByPeriod,_that.errorMessage,_that.projectedNumberOfCompletionsPerMonth,_that.projectedNumberOfCompletionsPerSixMonths,_that.projectedNumberOfCompletionsPerYear,_that.projectedNumberOfCompletionsPerFiveYears,_that.projectedNumberOfCompletionsPerTenYears,_that.projectionDescriptionPerMonth,_that.projectionDescriptionPerSixMonths,_that.projectionDescriptionPerYear,_that.projectionDescriptionPerFiveYears,_that.projectionDescriptionPerTenYears,_that.createdHabitId,_that.unlinkedHabitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PremadeHabitDetailBlocStatus status,  PremadeHabit? premadeHabit,  Habit? existingHabit,  Map<ProjectionTimePeriod, List<HabitCompletionProjection>> projectionsByPeriod,  String? errorMessage,  double projectedNumberOfCompletionsPerMonth,  double projectedNumberOfCompletionsPerSixMonths,  double projectedNumberOfCompletionsPerYear,  double projectedNumberOfCompletionsPerFiveYears,  double projectedNumberOfCompletionsPerTenYears,  String projectionDescriptionPerMonth,  String projectionDescriptionPerSixMonths,  String projectionDescriptionPerYear,  String projectionDescriptionPerFiveYears,  String projectionDescriptionPerTenYears,  String? createdHabitId,  String? unlinkedHabitId)  $default,) {final _that = this;
switch (_that) {
case _PremadeHabitDetailBlocState():
return $default(_that.status,_that.premadeHabit,_that.existingHabit,_that.projectionsByPeriod,_that.errorMessage,_that.projectedNumberOfCompletionsPerMonth,_that.projectedNumberOfCompletionsPerSixMonths,_that.projectedNumberOfCompletionsPerYear,_that.projectedNumberOfCompletionsPerFiveYears,_that.projectedNumberOfCompletionsPerTenYears,_that.projectionDescriptionPerMonth,_that.projectionDescriptionPerSixMonths,_that.projectionDescriptionPerYear,_that.projectionDescriptionPerFiveYears,_that.projectionDescriptionPerTenYears,_that.createdHabitId,_that.unlinkedHabitId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PremadeHabitDetailBlocStatus status,  PremadeHabit? premadeHabit,  Habit? existingHabit,  Map<ProjectionTimePeriod, List<HabitCompletionProjection>> projectionsByPeriod,  String? errorMessage,  double projectedNumberOfCompletionsPerMonth,  double projectedNumberOfCompletionsPerSixMonths,  double projectedNumberOfCompletionsPerYear,  double projectedNumberOfCompletionsPerFiveYears,  double projectedNumberOfCompletionsPerTenYears,  String projectionDescriptionPerMonth,  String projectionDescriptionPerSixMonths,  String projectionDescriptionPerYear,  String projectionDescriptionPerFiveYears,  String projectionDescriptionPerTenYears,  String? createdHabitId,  String? unlinkedHabitId)?  $default,) {final _that = this;
switch (_that) {
case _PremadeHabitDetailBlocState() when $default != null:
return $default(_that.status,_that.premadeHabit,_that.existingHabit,_that.projectionsByPeriod,_that.errorMessage,_that.projectedNumberOfCompletionsPerMonth,_that.projectedNumberOfCompletionsPerSixMonths,_that.projectedNumberOfCompletionsPerYear,_that.projectedNumberOfCompletionsPerFiveYears,_that.projectedNumberOfCompletionsPerTenYears,_that.projectionDescriptionPerMonth,_that.projectionDescriptionPerSixMonths,_that.projectionDescriptionPerYear,_that.projectionDescriptionPerFiveYears,_that.projectionDescriptionPerTenYears,_that.createdHabitId,_that.unlinkedHabitId);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeHabitDetailBlocState implements PremadeHabitDetailBlocState {
  const _PremadeHabitDetailBlocState({this.status = PremadeHabitDetailBlocStatus.initial, this.premadeHabit, this.existingHabit, final  Map<ProjectionTimePeriod, List<HabitCompletionProjection>> projectionsByPeriod = const {}, this.errorMessage, this.projectedNumberOfCompletionsPerMonth = 0, this.projectedNumberOfCompletionsPerSixMonths = 0, this.projectedNumberOfCompletionsPerYear = 0, this.projectedNumberOfCompletionsPerFiveYears = 0, this.projectedNumberOfCompletionsPerTenYears = 0, this.projectionDescriptionPerMonth = '', this.projectionDescriptionPerSixMonths = '', this.projectionDescriptionPerYear = '', this.projectionDescriptionPerFiveYears = '', this.projectionDescriptionPerTenYears = '', this.createdHabitId, this.unlinkedHabitId}): _projectionsByPeriod = projectionsByPeriod;
  

@override@JsonKey() final  PremadeHabitDetailBlocStatus status;
@override final  PremadeHabit? premadeHabit;
@override final  Habit? existingHabit;
 final  Map<ProjectionTimePeriod, List<HabitCompletionProjection>> _projectionsByPeriod;
@override@JsonKey() Map<ProjectionTimePeriod, List<HabitCompletionProjection>> get projectionsByPeriod {
  if (_projectionsByPeriod is EqualUnmodifiableMapView) return _projectionsByPeriod;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_projectionsByPeriod);
}

@override final  String? errorMessage;
@override@JsonKey() final  double projectedNumberOfCompletionsPerMonth;
@override@JsonKey() final  double projectedNumberOfCompletionsPerSixMonths;
@override@JsonKey() final  double projectedNumberOfCompletionsPerYear;
@override@JsonKey() final  double projectedNumberOfCompletionsPerFiveYears;
@override@JsonKey() final  double projectedNumberOfCompletionsPerTenYears;
@override@JsonKey() final  String projectionDescriptionPerMonth;
@override@JsonKey() final  String projectionDescriptionPerSixMonths;
@override@JsonKey() final  String projectionDescriptionPerYear;
@override@JsonKey() final  String projectionDescriptionPerFiveYears;
@override@JsonKey() final  String projectionDescriptionPerTenYears;
@override final  String? createdHabitId;
@override final  String? unlinkedHabitId;

/// Create a copy of PremadeHabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeHabitDetailBlocStateCopyWith<_PremadeHabitDetailBlocState> get copyWith => __$PremadeHabitDetailBlocStateCopyWithImpl<_PremadeHabitDetailBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeHabitDetailBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.premadeHabit, premadeHabit) || other.premadeHabit == premadeHabit)&&(identical(other.existingHabit, existingHabit) || other.existingHabit == existingHabit)&&const DeepCollectionEquality().equals(other._projectionsByPeriod, _projectionsByPeriod)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.projectedNumberOfCompletionsPerMonth, projectedNumberOfCompletionsPerMonth) || other.projectedNumberOfCompletionsPerMonth == projectedNumberOfCompletionsPerMonth)&&(identical(other.projectedNumberOfCompletionsPerSixMonths, projectedNumberOfCompletionsPerSixMonths) || other.projectedNumberOfCompletionsPerSixMonths == projectedNumberOfCompletionsPerSixMonths)&&(identical(other.projectedNumberOfCompletionsPerYear, projectedNumberOfCompletionsPerYear) || other.projectedNumberOfCompletionsPerYear == projectedNumberOfCompletionsPerYear)&&(identical(other.projectedNumberOfCompletionsPerFiveYears, projectedNumberOfCompletionsPerFiveYears) || other.projectedNumberOfCompletionsPerFiveYears == projectedNumberOfCompletionsPerFiveYears)&&(identical(other.projectedNumberOfCompletionsPerTenYears, projectedNumberOfCompletionsPerTenYears) || other.projectedNumberOfCompletionsPerTenYears == projectedNumberOfCompletionsPerTenYears)&&(identical(other.projectionDescriptionPerMonth, projectionDescriptionPerMonth) || other.projectionDescriptionPerMonth == projectionDescriptionPerMonth)&&(identical(other.projectionDescriptionPerSixMonths, projectionDescriptionPerSixMonths) || other.projectionDescriptionPerSixMonths == projectionDescriptionPerSixMonths)&&(identical(other.projectionDescriptionPerYear, projectionDescriptionPerYear) || other.projectionDescriptionPerYear == projectionDescriptionPerYear)&&(identical(other.projectionDescriptionPerFiveYears, projectionDescriptionPerFiveYears) || other.projectionDescriptionPerFiveYears == projectionDescriptionPerFiveYears)&&(identical(other.projectionDescriptionPerTenYears, projectionDescriptionPerTenYears) || other.projectionDescriptionPerTenYears == projectionDescriptionPerTenYears)&&(identical(other.createdHabitId, createdHabitId) || other.createdHabitId == createdHabitId)&&(identical(other.unlinkedHabitId, unlinkedHabitId) || other.unlinkedHabitId == unlinkedHabitId));
}


@override
int get hashCode => Object.hash(runtimeType,status,premadeHabit,existingHabit,const DeepCollectionEquality().hash(_projectionsByPeriod),errorMessage,projectedNumberOfCompletionsPerMonth,projectedNumberOfCompletionsPerSixMonths,projectedNumberOfCompletionsPerYear,projectedNumberOfCompletionsPerFiveYears,projectedNumberOfCompletionsPerTenYears,projectionDescriptionPerMonth,projectionDescriptionPerSixMonths,projectionDescriptionPerYear,projectionDescriptionPerFiveYears,projectionDescriptionPerTenYears,createdHabitId,unlinkedHabitId);

@override
String toString() {
  return 'PremadeHabitDetailBlocState(status: $status, premadeHabit: $premadeHabit, existingHabit: $existingHabit, projectionsByPeriod: $projectionsByPeriod, errorMessage: $errorMessage, projectedNumberOfCompletionsPerMonth: $projectedNumberOfCompletionsPerMonth, projectedNumberOfCompletionsPerSixMonths: $projectedNumberOfCompletionsPerSixMonths, projectedNumberOfCompletionsPerYear: $projectedNumberOfCompletionsPerYear, projectedNumberOfCompletionsPerFiveYears: $projectedNumberOfCompletionsPerFiveYears, projectedNumberOfCompletionsPerTenYears: $projectedNumberOfCompletionsPerTenYears, projectionDescriptionPerMonth: $projectionDescriptionPerMonth, projectionDescriptionPerSixMonths: $projectionDescriptionPerSixMonths, projectionDescriptionPerYear: $projectionDescriptionPerYear, projectionDescriptionPerFiveYears: $projectionDescriptionPerFiveYears, projectionDescriptionPerTenYears: $projectionDescriptionPerTenYears, createdHabitId: $createdHabitId, unlinkedHabitId: $unlinkedHabitId)';
}


}

/// @nodoc
abstract mixin class _$PremadeHabitDetailBlocStateCopyWith<$Res> implements $PremadeHabitDetailBlocStateCopyWith<$Res> {
  factory _$PremadeHabitDetailBlocStateCopyWith(_PremadeHabitDetailBlocState value, $Res Function(_PremadeHabitDetailBlocState) _then) = __$PremadeHabitDetailBlocStateCopyWithImpl;
@override @useResult
$Res call({
 PremadeHabitDetailBlocStatus status, PremadeHabit? premadeHabit, Habit? existingHabit, Map<ProjectionTimePeriod, List<HabitCompletionProjection>> projectionsByPeriod, String? errorMessage, double projectedNumberOfCompletionsPerMonth, double projectedNumberOfCompletionsPerSixMonths, double projectedNumberOfCompletionsPerYear, double projectedNumberOfCompletionsPerFiveYears, double projectedNumberOfCompletionsPerTenYears, String projectionDescriptionPerMonth, String projectionDescriptionPerSixMonths, String projectionDescriptionPerYear, String projectionDescriptionPerFiveYears, String projectionDescriptionPerTenYears, String? createdHabitId, String? unlinkedHabitId
});


@override $PremadeHabitCopyWith<$Res>? get premadeHabit;@override $HabitCopyWith<$Res>? get existingHabit;

}
/// @nodoc
class __$PremadeHabitDetailBlocStateCopyWithImpl<$Res>
    implements _$PremadeHabitDetailBlocStateCopyWith<$Res> {
  __$PremadeHabitDetailBlocStateCopyWithImpl(this._self, this._then);

  final _PremadeHabitDetailBlocState _self;
  final $Res Function(_PremadeHabitDetailBlocState) _then;

/// Create a copy of PremadeHabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? premadeHabit = freezed,Object? existingHabit = freezed,Object? projectionsByPeriod = null,Object? errorMessage = freezed,Object? projectedNumberOfCompletionsPerMonth = null,Object? projectedNumberOfCompletionsPerSixMonths = null,Object? projectedNumberOfCompletionsPerYear = null,Object? projectedNumberOfCompletionsPerFiveYears = null,Object? projectedNumberOfCompletionsPerTenYears = null,Object? projectionDescriptionPerMonth = null,Object? projectionDescriptionPerSixMonths = null,Object? projectionDescriptionPerYear = null,Object? projectionDescriptionPerFiveYears = null,Object? projectionDescriptionPerTenYears = null,Object? createdHabitId = freezed,Object? unlinkedHabitId = freezed,}) {
  return _then(_PremadeHabitDetailBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PremadeHabitDetailBlocStatus,premadeHabit: freezed == premadeHabit ? _self.premadeHabit : premadeHabit // ignore: cast_nullable_to_non_nullable
as PremadeHabit?,existingHabit: freezed == existingHabit ? _self.existingHabit : existingHabit // ignore: cast_nullable_to_non_nullable
as Habit?,projectionsByPeriod: null == projectionsByPeriod ? _self._projectionsByPeriod : projectionsByPeriod // ignore: cast_nullable_to_non_nullable
as Map<ProjectionTimePeriod, List<HabitCompletionProjection>>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,projectedNumberOfCompletionsPerMonth: null == projectedNumberOfCompletionsPerMonth ? _self.projectedNumberOfCompletionsPerMonth : projectedNumberOfCompletionsPerMonth // ignore: cast_nullable_to_non_nullable
as double,projectedNumberOfCompletionsPerSixMonths: null == projectedNumberOfCompletionsPerSixMonths ? _self.projectedNumberOfCompletionsPerSixMonths : projectedNumberOfCompletionsPerSixMonths // ignore: cast_nullable_to_non_nullable
as double,projectedNumberOfCompletionsPerYear: null == projectedNumberOfCompletionsPerYear ? _self.projectedNumberOfCompletionsPerYear : projectedNumberOfCompletionsPerYear // ignore: cast_nullable_to_non_nullable
as double,projectedNumberOfCompletionsPerFiveYears: null == projectedNumberOfCompletionsPerFiveYears ? _self.projectedNumberOfCompletionsPerFiveYears : projectedNumberOfCompletionsPerFiveYears // ignore: cast_nullable_to_non_nullable
as double,projectedNumberOfCompletionsPerTenYears: null == projectedNumberOfCompletionsPerTenYears ? _self.projectedNumberOfCompletionsPerTenYears : projectedNumberOfCompletionsPerTenYears // ignore: cast_nullable_to_non_nullable
as double,projectionDescriptionPerMonth: null == projectionDescriptionPerMonth ? _self.projectionDescriptionPerMonth : projectionDescriptionPerMonth // ignore: cast_nullable_to_non_nullable
as String,projectionDescriptionPerSixMonths: null == projectionDescriptionPerSixMonths ? _self.projectionDescriptionPerSixMonths : projectionDescriptionPerSixMonths // ignore: cast_nullable_to_non_nullable
as String,projectionDescriptionPerYear: null == projectionDescriptionPerYear ? _self.projectionDescriptionPerYear : projectionDescriptionPerYear // ignore: cast_nullable_to_non_nullable
as String,projectionDescriptionPerFiveYears: null == projectionDescriptionPerFiveYears ? _self.projectionDescriptionPerFiveYears : projectionDescriptionPerFiveYears // ignore: cast_nullable_to_non_nullable
as String,projectionDescriptionPerTenYears: null == projectionDescriptionPerTenYears ? _self.projectionDescriptionPerTenYears : projectionDescriptionPerTenYears // ignore: cast_nullable_to_non_nullable
as String,createdHabitId: freezed == createdHabitId ? _self.createdHabitId : createdHabitId // ignore: cast_nullable_to_non_nullable
as String?,unlinkedHabitId: freezed == unlinkedHabitId ? _self.unlinkedHabitId : unlinkedHabitId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PremadeHabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeHabitCopyWith<$Res>? get premadeHabit {
    if (_self.premadeHabit == null) {
    return null;
  }

  return $PremadeHabitCopyWith<$Res>(_self.premadeHabit!, (value) {
    return _then(_self.copyWith(premadeHabit: value));
  });
}/// Create a copy of PremadeHabitDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get existingHabit {
    if (_self.existingHabit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.existingHabit!, (value) {
    return _then(_self.copyWith(existingHabit: value));
  });
}
}

// dart format on
