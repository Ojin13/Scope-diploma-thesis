// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'soldier_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SoldierDetailBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldierDetailBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SoldierDetailBlocEvent()';
}


}

/// @nodoc
class $SoldierDetailBlocEventCopyWith<$Res>  {
$SoldierDetailBlocEventCopyWith(SoldierDetailBlocEvent _, $Res Function(SoldierDetailBlocEvent) __);
}


/// Adds pattern-matching-related methods to [SoldierDetailBlocEvent].
extension SoldierDetailBlocEventPatterns on SoldierDetailBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchSoldierEvent value)?  watchSoldier,TResult Function( _UpdateSoldierEvent value)?  updateSoldier,TResult Function( _ModifyStatEvent value)?  modifyStat,TResult Function( _ApplyStatsEvent value)?  applyStats,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchSoldierEvent() when watchSoldier != null:
return watchSoldier(_that);case _UpdateSoldierEvent() when updateSoldier != null:
return updateSoldier(_that);case _ModifyStatEvent() when modifyStat != null:
return modifyStat(_that);case _ApplyStatsEvent() when applyStats != null:
return applyStats(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchSoldierEvent value)  watchSoldier,required TResult Function( _UpdateSoldierEvent value)  updateSoldier,required TResult Function( _ModifyStatEvent value)  modifyStat,required TResult Function( _ApplyStatsEvent value)  applyStats,}){
final _that = this;
switch (_that) {
case _WatchSoldierEvent():
return watchSoldier(_that);case _UpdateSoldierEvent():
return updateSoldier(_that);case _ModifyStatEvent():
return modifyStat(_that);case _ApplyStatsEvent():
return applyStats(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchSoldierEvent value)?  watchSoldier,TResult? Function( _UpdateSoldierEvent value)?  updateSoldier,TResult? Function( _ModifyStatEvent value)?  modifyStat,TResult? Function( _ApplyStatsEvent value)?  applyStats,}){
final _that = this;
switch (_that) {
case _WatchSoldierEvent() when watchSoldier != null:
return watchSoldier(_that);case _UpdateSoldierEvent() when updateSoldier != null:
return updateSoldier(_that);case _ModifyStatEvent() when modifyStat != null:
return modifyStat(_that);case _ApplyStatsEvent() when applyStats != null:
return applyStats(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String habitId)?  watchSoldier,TResult Function( SoldierUpdateDto dto)?  updateSoldier,TResult Function( StatType statType,  int delta)?  modifyStat,TResult Function()?  applyStats,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchSoldierEvent() when watchSoldier != null:
return watchSoldier(_that.habitId);case _UpdateSoldierEvent() when updateSoldier != null:
return updateSoldier(_that.dto);case _ModifyStatEvent() when modifyStat != null:
return modifyStat(_that.statType,_that.delta);case _ApplyStatsEvent() when applyStats != null:
return applyStats();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String habitId)  watchSoldier,required TResult Function( SoldierUpdateDto dto)  updateSoldier,required TResult Function( StatType statType,  int delta)  modifyStat,required TResult Function()  applyStats,}) {final _that = this;
switch (_that) {
case _WatchSoldierEvent():
return watchSoldier(_that.habitId);case _UpdateSoldierEvent():
return updateSoldier(_that.dto);case _ModifyStatEvent():
return modifyStat(_that.statType,_that.delta);case _ApplyStatsEvent():
return applyStats();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String habitId)?  watchSoldier,TResult? Function( SoldierUpdateDto dto)?  updateSoldier,TResult? Function( StatType statType,  int delta)?  modifyStat,TResult? Function()?  applyStats,}) {final _that = this;
switch (_that) {
case _WatchSoldierEvent() when watchSoldier != null:
return watchSoldier(_that.habitId);case _UpdateSoldierEvent() when updateSoldier != null:
return updateSoldier(_that.dto);case _ModifyStatEvent() when modifyStat != null:
return modifyStat(_that.statType,_that.delta);case _ApplyStatsEvent() when applyStats != null:
return applyStats();case _:
  return null;

}
}

}

/// @nodoc


class _WatchSoldierEvent implements SoldierDetailBlocEvent {
  const _WatchSoldierEvent(this.habitId);
  

 final  String habitId;

/// Create a copy of SoldierDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchSoldierEventCopyWith<_WatchSoldierEvent> get copyWith => __$WatchSoldierEventCopyWithImpl<_WatchSoldierEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchSoldierEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'SoldierDetailBlocEvent.watchSoldier(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$WatchSoldierEventCopyWith<$Res> implements $SoldierDetailBlocEventCopyWith<$Res> {
  factory _$WatchSoldierEventCopyWith(_WatchSoldierEvent value, $Res Function(_WatchSoldierEvent) _then) = __$WatchSoldierEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$WatchSoldierEventCopyWithImpl<$Res>
    implements _$WatchSoldierEventCopyWith<$Res> {
  __$WatchSoldierEventCopyWithImpl(this._self, this._then);

  final _WatchSoldierEvent _self;
  final $Res Function(_WatchSoldierEvent) _then;

/// Create a copy of SoldierDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_WatchSoldierEvent(
null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateSoldierEvent implements SoldierDetailBlocEvent {
  const _UpdateSoldierEvent(this.dto);
  

 final  SoldierUpdateDto dto;

/// Create a copy of SoldierDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateSoldierEventCopyWith<_UpdateSoldierEvent> get copyWith => __$UpdateSoldierEventCopyWithImpl<_UpdateSoldierEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateSoldierEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'SoldierDetailBlocEvent.updateSoldier(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$UpdateSoldierEventCopyWith<$Res> implements $SoldierDetailBlocEventCopyWith<$Res> {
  factory _$UpdateSoldierEventCopyWith(_UpdateSoldierEvent value, $Res Function(_UpdateSoldierEvent) _then) = __$UpdateSoldierEventCopyWithImpl;
@useResult
$Res call({
 SoldierUpdateDto dto
});




}
/// @nodoc
class __$UpdateSoldierEventCopyWithImpl<$Res>
    implements _$UpdateSoldierEventCopyWith<$Res> {
  __$UpdateSoldierEventCopyWithImpl(this._self, this._then);

  final _UpdateSoldierEvent _self;
  final $Res Function(_UpdateSoldierEvent) _then;

/// Create a copy of SoldierDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_UpdateSoldierEvent(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as SoldierUpdateDto,
  ));
}


}

/// @nodoc


class _ModifyStatEvent implements SoldierDetailBlocEvent {
  const _ModifyStatEvent(this.statType, this.delta);
  

 final  StatType statType;
 final  int delta;

/// Create a copy of SoldierDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModifyStatEventCopyWith<_ModifyStatEvent> get copyWith => __$ModifyStatEventCopyWithImpl<_ModifyStatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModifyStatEvent&&(identical(other.statType, statType) || other.statType == statType)&&(identical(other.delta, delta) || other.delta == delta));
}


@override
int get hashCode => Object.hash(runtimeType,statType,delta);

@override
String toString() {
  return 'SoldierDetailBlocEvent.modifyStat(statType: $statType, delta: $delta)';
}


}

/// @nodoc
abstract mixin class _$ModifyStatEventCopyWith<$Res> implements $SoldierDetailBlocEventCopyWith<$Res> {
  factory _$ModifyStatEventCopyWith(_ModifyStatEvent value, $Res Function(_ModifyStatEvent) _then) = __$ModifyStatEventCopyWithImpl;
@useResult
$Res call({
 StatType statType, int delta
});




}
/// @nodoc
class __$ModifyStatEventCopyWithImpl<$Res>
    implements _$ModifyStatEventCopyWith<$Res> {
  __$ModifyStatEventCopyWithImpl(this._self, this._then);

  final _ModifyStatEvent _self;
  final $Res Function(_ModifyStatEvent) _then;

/// Create a copy of SoldierDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statType = null,Object? delta = null,}) {
  return _then(_ModifyStatEvent(
null == statType ? _self.statType : statType // ignore: cast_nullable_to_non_nullable
as StatType,null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ApplyStatsEvent implements SoldierDetailBlocEvent {
  const _ApplyStatsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplyStatsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SoldierDetailBlocEvent.applyStats()';
}


}




/// @nodoc
mixin _$SoldierDetailBlocState {

 SoldierDetailBlocStatus get blocStatus; Soldier? get soldier; Habit? get habit;// unsaved allocations
 int get pendingArmor; int get pendingStrength; int get pendingIntelligence; int get pendingSpeed; int get pendingLuck; int get pendingVitality; StatAllocationProjectionResult? get projection;
/// Create a copy of SoldierDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoldierDetailBlocStateCopyWith<SoldierDetailBlocState> get copyWith => _$SoldierDetailBlocStateCopyWithImpl<SoldierDetailBlocState>(this as SoldierDetailBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldierDetailBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.soldier, soldier) || other.soldier == soldier)&&(identical(other.habit, habit) || other.habit == habit)&&(identical(other.pendingArmor, pendingArmor) || other.pendingArmor == pendingArmor)&&(identical(other.pendingStrength, pendingStrength) || other.pendingStrength == pendingStrength)&&(identical(other.pendingIntelligence, pendingIntelligence) || other.pendingIntelligence == pendingIntelligence)&&(identical(other.pendingSpeed, pendingSpeed) || other.pendingSpeed == pendingSpeed)&&(identical(other.pendingLuck, pendingLuck) || other.pendingLuck == pendingLuck)&&(identical(other.pendingVitality, pendingVitality) || other.pendingVitality == pendingVitality)&&(identical(other.projection, projection) || other.projection == projection));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,soldier,habit,pendingArmor,pendingStrength,pendingIntelligence,pendingSpeed,pendingLuck,pendingVitality,projection);

@override
String toString() {
  return 'SoldierDetailBlocState(blocStatus: $blocStatus, soldier: $soldier, habit: $habit, pendingArmor: $pendingArmor, pendingStrength: $pendingStrength, pendingIntelligence: $pendingIntelligence, pendingSpeed: $pendingSpeed, pendingLuck: $pendingLuck, pendingVitality: $pendingVitality, projection: $projection)';
}


}

/// @nodoc
abstract mixin class $SoldierDetailBlocStateCopyWith<$Res>  {
  factory $SoldierDetailBlocStateCopyWith(SoldierDetailBlocState value, $Res Function(SoldierDetailBlocState) _then) = _$SoldierDetailBlocStateCopyWithImpl;
@useResult
$Res call({
 SoldierDetailBlocStatus blocStatus, Soldier? soldier, Habit? habit, int pendingArmor, int pendingStrength, int pendingIntelligence, int pendingSpeed, int pendingLuck, int pendingVitality, StatAllocationProjectionResult? projection
});


$SoldierCopyWith<$Res>? get soldier;$HabitCopyWith<$Res>? get habit;

}
/// @nodoc
class _$SoldierDetailBlocStateCopyWithImpl<$Res>
    implements $SoldierDetailBlocStateCopyWith<$Res> {
  _$SoldierDetailBlocStateCopyWithImpl(this._self, this._then);

  final SoldierDetailBlocState _self;
  final $Res Function(SoldierDetailBlocState) _then;

/// Create a copy of SoldierDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? soldier = freezed,Object? habit = freezed,Object? pendingArmor = null,Object? pendingStrength = null,Object? pendingIntelligence = null,Object? pendingSpeed = null,Object? pendingLuck = null,Object? pendingVitality = null,Object? projection = freezed,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as SoldierDetailBlocStatus,soldier: freezed == soldier ? _self.soldier : soldier // ignore: cast_nullable_to_non_nullable
as Soldier?,habit: freezed == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit?,pendingArmor: null == pendingArmor ? _self.pendingArmor : pendingArmor // ignore: cast_nullable_to_non_nullable
as int,pendingStrength: null == pendingStrength ? _self.pendingStrength : pendingStrength // ignore: cast_nullable_to_non_nullable
as int,pendingIntelligence: null == pendingIntelligence ? _self.pendingIntelligence : pendingIntelligence // ignore: cast_nullable_to_non_nullable
as int,pendingSpeed: null == pendingSpeed ? _self.pendingSpeed : pendingSpeed // ignore: cast_nullable_to_non_nullable
as int,pendingLuck: null == pendingLuck ? _self.pendingLuck : pendingLuck // ignore: cast_nullable_to_non_nullable
as int,pendingVitality: null == pendingVitality ? _self.pendingVitality : pendingVitality // ignore: cast_nullable_to_non_nullable
as int,projection: freezed == projection ? _self.projection : projection // ignore: cast_nullable_to_non_nullable
as StatAllocationProjectionResult?,
  ));
}
/// Create a copy of SoldierDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SoldierCopyWith<$Res>? get soldier {
    if (_self.soldier == null) {
    return null;
  }

  return $SoldierCopyWith<$Res>(_self.soldier!, (value) {
    return _then(_self.copyWith(soldier: value));
  });
}/// Create a copy of SoldierDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get habit {
    if (_self.habit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.habit!, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}


/// Adds pattern-matching-related methods to [SoldierDetailBlocState].
extension SoldierDetailBlocStatePatterns on SoldierDetailBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SoldierDetailBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SoldierDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SoldierDetailBlocState value)  $default,){
final _that = this;
switch (_that) {
case _SoldierDetailBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SoldierDetailBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _SoldierDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SoldierDetailBlocStatus blocStatus,  Soldier? soldier,  Habit? habit,  int pendingArmor,  int pendingStrength,  int pendingIntelligence,  int pendingSpeed,  int pendingLuck,  int pendingVitality,  StatAllocationProjectionResult? projection)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SoldierDetailBlocState() when $default != null:
return $default(_that.blocStatus,_that.soldier,_that.habit,_that.pendingArmor,_that.pendingStrength,_that.pendingIntelligence,_that.pendingSpeed,_that.pendingLuck,_that.pendingVitality,_that.projection);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SoldierDetailBlocStatus blocStatus,  Soldier? soldier,  Habit? habit,  int pendingArmor,  int pendingStrength,  int pendingIntelligence,  int pendingSpeed,  int pendingLuck,  int pendingVitality,  StatAllocationProjectionResult? projection)  $default,) {final _that = this;
switch (_that) {
case _SoldierDetailBlocState():
return $default(_that.blocStatus,_that.soldier,_that.habit,_that.pendingArmor,_that.pendingStrength,_that.pendingIntelligence,_that.pendingSpeed,_that.pendingLuck,_that.pendingVitality,_that.projection);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SoldierDetailBlocStatus blocStatus,  Soldier? soldier,  Habit? habit,  int pendingArmor,  int pendingStrength,  int pendingIntelligence,  int pendingSpeed,  int pendingLuck,  int pendingVitality,  StatAllocationProjectionResult? projection)?  $default,) {final _that = this;
switch (_that) {
case _SoldierDetailBlocState() when $default != null:
return $default(_that.blocStatus,_that.soldier,_that.habit,_that.pendingArmor,_that.pendingStrength,_that.pendingIntelligence,_that.pendingSpeed,_that.pendingLuck,_that.pendingVitality,_that.projection);case _:
  return null;

}
}

}

/// @nodoc


class _SoldierDetailBlocState implements SoldierDetailBlocState {
  const _SoldierDetailBlocState({this.blocStatus = SoldierDetailBlocStatus.loading, this.soldier, this.habit, this.pendingArmor = 0, this.pendingStrength = 0, this.pendingIntelligence = 0, this.pendingSpeed = 0, this.pendingLuck = 0, this.pendingVitality = 0, this.projection});
  

@override@JsonKey() final  SoldierDetailBlocStatus blocStatus;
@override final  Soldier? soldier;
@override final  Habit? habit;
// unsaved allocations
@override@JsonKey() final  int pendingArmor;
@override@JsonKey() final  int pendingStrength;
@override@JsonKey() final  int pendingIntelligence;
@override@JsonKey() final  int pendingSpeed;
@override@JsonKey() final  int pendingLuck;
@override@JsonKey() final  int pendingVitality;
@override final  StatAllocationProjectionResult? projection;

/// Create a copy of SoldierDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SoldierDetailBlocStateCopyWith<_SoldierDetailBlocState> get copyWith => __$SoldierDetailBlocStateCopyWithImpl<_SoldierDetailBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SoldierDetailBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.soldier, soldier) || other.soldier == soldier)&&(identical(other.habit, habit) || other.habit == habit)&&(identical(other.pendingArmor, pendingArmor) || other.pendingArmor == pendingArmor)&&(identical(other.pendingStrength, pendingStrength) || other.pendingStrength == pendingStrength)&&(identical(other.pendingIntelligence, pendingIntelligence) || other.pendingIntelligence == pendingIntelligence)&&(identical(other.pendingSpeed, pendingSpeed) || other.pendingSpeed == pendingSpeed)&&(identical(other.pendingLuck, pendingLuck) || other.pendingLuck == pendingLuck)&&(identical(other.pendingVitality, pendingVitality) || other.pendingVitality == pendingVitality)&&(identical(other.projection, projection) || other.projection == projection));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,soldier,habit,pendingArmor,pendingStrength,pendingIntelligence,pendingSpeed,pendingLuck,pendingVitality,projection);

@override
String toString() {
  return 'SoldierDetailBlocState(blocStatus: $blocStatus, soldier: $soldier, habit: $habit, pendingArmor: $pendingArmor, pendingStrength: $pendingStrength, pendingIntelligence: $pendingIntelligence, pendingSpeed: $pendingSpeed, pendingLuck: $pendingLuck, pendingVitality: $pendingVitality, projection: $projection)';
}


}

/// @nodoc
abstract mixin class _$SoldierDetailBlocStateCopyWith<$Res> implements $SoldierDetailBlocStateCopyWith<$Res> {
  factory _$SoldierDetailBlocStateCopyWith(_SoldierDetailBlocState value, $Res Function(_SoldierDetailBlocState) _then) = __$SoldierDetailBlocStateCopyWithImpl;
@override @useResult
$Res call({
 SoldierDetailBlocStatus blocStatus, Soldier? soldier, Habit? habit, int pendingArmor, int pendingStrength, int pendingIntelligence, int pendingSpeed, int pendingLuck, int pendingVitality, StatAllocationProjectionResult? projection
});


@override $SoldierCopyWith<$Res>? get soldier;@override $HabitCopyWith<$Res>? get habit;

}
/// @nodoc
class __$SoldierDetailBlocStateCopyWithImpl<$Res>
    implements _$SoldierDetailBlocStateCopyWith<$Res> {
  __$SoldierDetailBlocStateCopyWithImpl(this._self, this._then);

  final _SoldierDetailBlocState _self;
  final $Res Function(_SoldierDetailBlocState) _then;

/// Create a copy of SoldierDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? soldier = freezed,Object? habit = freezed,Object? pendingArmor = null,Object? pendingStrength = null,Object? pendingIntelligence = null,Object? pendingSpeed = null,Object? pendingLuck = null,Object? pendingVitality = null,Object? projection = freezed,}) {
  return _then(_SoldierDetailBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as SoldierDetailBlocStatus,soldier: freezed == soldier ? _self.soldier : soldier // ignore: cast_nullable_to_non_nullable
as Soldier?,habit: freezed == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit?,pendingArmor: null == pendingArmor ? _self.pendingArmor : pendingArmor // ignore: cast_nullable_to_non_nullable
as int,pendingStrength: null == pendingStrength ? _self.pendingStrength : pendingStrength // ignore: cast_nullable_to_non_nullable
as int,pendingIntelligence: null == pendingIntelligence ? _self.pendingIntelligence : pendingIntelligence // ignore: cast_nullable_to_non_nullable
as int,pendingSpeed: null == pendingSpeed ? _self.pendingSpeed : pendingSpeed // ignore: cast_nullable_to_non_nullable
as int,pendingLuck: null == pendingLuck ? _self.pendingLuck : pendingLuck // ignore: cast_nullable_to_non_nullable
as int,pendingVitality: null == pendingVitality ? _self.pendingVitality : pendingVitality // ignore: cast_nullable_to_non_nullable
as int,projection: freezed == projection ? _self.projection : projection // ignore: cast_nullable_to_non_nullable
as StatAllocationProjectionResult?,
  ));
}

/// Create a copy of SoldierDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SoldierCopyWith<$Res>? get soldier {
    if (_self.soldier == null) {
    return null;
  }

  return $SoldierCopyWith<$Res>(_self.soldier!, (value) {
    return _then(_self.copyWith(soldier: value));
  });
}/// Create a copy of SoldierDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get habit {
    if (_self.habit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.habit!, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

// dart format on
