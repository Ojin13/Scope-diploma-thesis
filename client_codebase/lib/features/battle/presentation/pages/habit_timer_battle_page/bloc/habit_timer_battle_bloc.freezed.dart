// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_timer_battle_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitTimerBattleBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTimerBattleBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitTimerBattleBlocEvent()';
}


}

/// @nodoc
class $HabitTimerBattleBlocEventCopyWith<$Res>  {
$HabitTimerBattleBlocEventCopyWith(HabitTimerBattleBlocEvent _, $Res Function(HabitTimerBattleBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitTimerBattleBlocEvent].
extension HabitTimerBattleBlocEventPatterns on HabitTimerBattleBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _StartedEvent value)?  started,TResult Function( _FightStartedEvent value)?  fightStarted,TResult Function( _AnimationCompletedEvent value)?  animationCompleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that);case _FightStartedEvent() when fightStarted != null:
return fightStarted(_that);case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _StartedEvent value)  started,required TResult Function( _FightStartedEvent value)  fightStarted,required TResult Function( _AnimationCompletedEvent value)  animationCompleted,}){
final _that = this;
switch (_that) {
case _StartedEvent():
return started(_that);case _FightStartedEvent():
return fightStarted(_that);case _AnimationCompletedEvent():
return animationCompleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _StartedEvent value)?  started,TResult? Function( _FightStartedEvent value)?  fightStarted,TResult? Function( _AnimationCompletedEvent value)?  animationCompleted,}){
final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that);case _FightStartedEvent() when fightStarted != null:
return fightStarted(_that);case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String habitId)?  started,TResult Function()?  fightStarted,TResult Function()?  animationCompleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that.habitId);case _FightStartedEvent() when fightStarted != null:
return fightStarted();case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String habitId)  started,required TResult Function()  fightStarted,required TResult Function()  animationCompleted,}) {final _that = this;
switch (_that) {
case _StartedEvent():
return started(_that.habitId);case _FightStartedEvent():
return fightStarted();case _AnimationCompletedEvent():
return animationCompleted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String habitId)?  started,TResult? Function()?  fightStarted,TResult? Function()?  animationCompleted,}) {final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that.habitId);case _FightStartedEvent() when fightStarted != null:
return fightStarted();case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted();case _:
  return null;

}
}

}

/// @nodoc


class _StartedEvent implements HabitTimerBattleBlocEvent {
  const _StartedEvent({required this.habitId});
  

 final  String habitId;

/// Create a copy of HabitTimerBattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartedEventCopyWith<_StartedEvent> get copyWith => __$StartedEventCopyWithImpl<_StartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartedEvent&&(identical(other.habitId, habitId) || other.habitId == habitId));
}


@override
int get hashCode => Object.hash(runtimeType,habitId);

@override
String toString() {
  return 'HabitTimerBattleBlocEvent.started(habitId: $habitId)';
}


}

/// @nodoc
abstract mixin class _$StartedEventCopyWith<$Res> implements $HabitTimerBattleBlocEventCopyWith<$Res> {
  factory _$StartedEventCopyWith(_StartedEvent value, $Res Function(_StartedEvent) _then) = __$StartedEventCopyWithImpl;
@useResult
$Res call({
 String habitId
});




}
/// @nodoc
class __$StartedEventCopyWithImpl<$Res>
    implements _$StartedEventCopyWith<$Res> {
  __$StartedEventCopyWithImpl(this._self, this._then);

  final _StartedEvent _self;
  final $Res Function(_StartedEvent) _then;

/// Create a copy of HabitTimerBattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habitId = null,}) {
  return _then(_StartedEvent(
habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _FightStartedEvent implements HabitTimerBattleBlocEvent {
  const _FightStartedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FightStartedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitTimerBattleBlocEvent.fightStarted()';
}


}




/// @nodoc


class _AnimationCompletedEvent implements HabitTimerBattleBlocEvent {
  const _AnimationCompletedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimationCompletedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitTimerBattleBlocEvent.animationCompleted()';
}


}




/// @nodoc
mixin _$HabitTimerBattleBlocState {

 HabitTimerBattleBlocPhase get phase; BattleUnit? get playerUnit; BattleUnit? get enemyUnit; List<BattleEvent> get animationQueue; BattleOutcome? get outcome; String? get errorMessage; int get bonusXp;
/// Create a copy of HabitTimerBattleBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitTimerBattleBlocStateCopyWith<HabitTimerBattleBlocState> get copyWith => _$HabitTimerBattleBlocStateCopyWithImpl<HabitTimerBattleBlocState>(this as HabitTimerBattleBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTimerBattleBlocState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.playerUnit, playerUnit) || other.playerUnit == playerUnit)&&(identical(other.enemyUnit, enemyUnit) || other.enemyUnit == enemyUnit)&&const DeepCollectionEquality().equals(other.animationQueue, animationQueue)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.bonusXp, bonusXp) || other.bonusXp == bonusXp));
}


@override
int get hashCode => Object.hash(runtimeType,phase,playerUnit,enemyUnit,const DeepCollectionEquality().hash(animationQueue),outcome,errorMessage,bonusXp);

@override
String toString() {
  return 'HabitTimerBattleBlocState(phase: $phase, playerUnit: $playerUnit, enemyUnit: $enemyUnit, animationQueue: $animationQueue, outcome: $outcome, errorMessage: $errorMessage, bonusXp: $bonusXp)';
}


}

/// @nodoc
abstract mixin class $HabitTimerBattleBlocStateCopyWith<$Res>  {
  factory $HabitTimerBattleBlocStateCopyWith(HabitTimerBattleBlocState value, $Res Function(HabitTimerBattleBlocState) _then) = _$HabitTimerBattleBlocStateCopyWithImpl;
@useResult
$Res call({
 HabitTimerBattleBlocPhase phase, BattleUnit? playerUnit, BattleUnit? enemyUnit, List<BattleEvent> animationQueue, BattleOutcome? outcome, String? errorMessage, int bonusXp
});




}
/// @nodoc
class _$HabitTimerBattleBlocStateCopyWithImpl<$Res>
    implements $HabitTimerBattleBlocStateCopyWith<$Res> {
  _$HabitTimerBattleBlocStateCopyWithImpl(this._self, this._then);

  final HabitTimerBattleBlocState _self;
  final $Res Function(HabitTimerBattleBlocState) _then;

/// Create a copy of HabitTimerBattleBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? playerUnit = freezed,Object? enemyUnit = freezed,Object? animationQueue = null,Object? outcome = freezed,Object? errorMessage = freezed,Object? bonusXp = null,}) {
  return _then(_self.copyWith(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as HabitTimerBattleBlocPhase,playerUnit: freezed == playerUnit ? _self.playerUnit : playerUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,enemyUnit: freezed == enemyUnit ? _self.enemyUnit : enemyUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,animationQueue: null == animationQueue ? _self.animationQueue : animationQueue // ignore: cast_nullable_to_non_nullable
as List<BattleEvent>,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BattleOutcome?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,bonusXp: null == bonusXp ? _self.bonusXp : bonusXp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitTimerBattleBlocState].
extension HabitTimerBattleBlocStatePatterns on HabitTimerBattleBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitTimerBattleBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitTimerBattleBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitTimerBattleBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitTimerBattleBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitTimerBattleBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitTimerBattleBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HabitTimerBattleBlocPhase phase,  BattleUnit? playerUnit,  BattleUnit? enemyUnit,  List<BattleEvent> animationQueue,  BattleOutcome? outcome,  String? errorMessage,  int bonusXp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitTimerBattleBlocState() when $default != null:
return $default(_that.phase,_that.playerUnit,_that.enemyUnit,_that.animationQueue,_that.outcome,_that.errorMessage,_that.bonusXp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HabitTimerBattleBlocPhase phase,  BattleUnit? playerUnit,  BattleUnit? enemyUnit,  List<BattleEvent> animationQueue,  BattleOutcome? outcome,  String? errorMessage,  int bonusXp)  $default,) {final _that = this;
switch (_that) {
case _HabitTimerBattleBlocState():
return $default(_that.phase,_that.playerUnit,_that.enemyUnit,_that.animationQueue,_that.outcome,_that.errorMessage,_that.bonusXp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HabitTimerBattleBlocPhase phase,  BattleUnit? playerUnit,  BattleUnit? enemyUnit,  List<BattleEvent> animationQueue,  BattleOutcome? outcome,  String? errorMessage,  int bonusXp)?  $default,) {final _that = this;
switch (_that) {
case _HabitTimerBattleBlocState() when $default != null:
return $default(_that.phase,_that.playerUnit,_that.enemyUnit,_that.animationQueue,_that.outcome,_that.errorMessage,_that.bonusXp);case _:
  return null;

}
}

}

/// @nodoc


class _HabitTimerBattleBlocState implements HabitTimerBattleBlocState {
  const _HabitTimerBattleBlocState({this.phase = HabitTimerBattleBlocPhase.loading, this.playerUnit, this.enemyUnit, final  List<BattleEvent> animationQueue = const [], this.outcome, this.errorMessage, this.bonusXp = 0}): _animationQueue = animationQueue;
  

@override@JsonKey() final  HabitTimerBattleBlocPhase phase;
@override final  BattleUnit? playerUnit;
@override final  BattleUnit? enemyUnit;
 final  List<BattleEvent> _animationQueue;
@override@JsonKey() List<BattleEvent> get animationQueue {
  if (_animationQueue is EqualUnmodifiableListView) return _animationQueue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_animationQueue);
}

@override final  BattleOutcome? outcome;
@override final  String? errorMessage;
@override@JsonKey() final  int bonusXp;

/// Create a copy of HabitTimerBattleBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitTimerBattleBlocStateCopyWith<_HabitTimerBattleBlocState> get copyWith => __$HabitTimerBattleBlocStateCopyWithImpl<_HabitTimerBattleBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitTimerBattleBlocState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.playerUnit, playerUnit) || other.playerUnit == playerUnit)&&(identical(other.enemyUnit, enemyUnit) || other.enemyUnit == enemyUnit)&&const DeepCollectionEquality().equals(other._animationQueue, _animationQueue)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.bonusXp, bonusXp) || other.bonusXp == bonusXp));
}


@override
int get hashCode => Object.hash(runtimeType,phase,playerUnit,enemyUnit,const DeepCollectionEquality().hash(_animationQueue),outcome,errorMessage,bonusXp);

@override
String toString() {
  return 'HabitTimerBattleBlocState(phase: $phase, playerUnit: $playerUnit, enemyUnit: $enemyUnit, animationQueue: $animationQueue, outcome: $outcome, errorMessage: $errorMessage, bonusXp: $bonusXp)';
}


}

/// @nodoc
abstract mixin class _$HabitTimerBattleBlocStateCopyWith<$Res> implements $HabitTimerBattleBlocStateCopyWith<$Res> {
  factory _$HabitTimerBattleBlocStateCopyWith(_HabitTimerBattleBlocState value, $Res Function(_HabitTimerBattleBlocState) _then) = __$HabitTimerBattleBlocStateCopyWithImpl;
@override @useResult
$Res call({
 HabitTimerBattleBlocPhase phase, BattleUnit? playerUnit, BattleUnit? enemyUnit, List<BattleEvent> animationQueue, BattleOutcome? outcome, String? errorMessage, int bonusXp
});




}
/// @nodoc
class __$HabitTimerBattleBlocStateCopyWithImpl<$Res>
    implements _$HabitTimerBattleBlocStateCopyWith<$Res> {
  __$HabitTimerBattleBlocStateCopyWithImpl(this._self, this._then);

  final _HabitTimerBattleBlocState _self;
  final $Res Function(_HabitTimerBattleBlocState) _then;

/// Create a copy of HabitTimerBattleBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? playerUnit = freezed,Object? enemyUnit = freezed,Object? animationQueue = null,Object? outcome = freezed,Object? errorMessage = freezed,Object? bonusXp = null,}) {
  return _then(_HabitTimerBattleBlocState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as HabitTimerBattleBlocPhase,playerUnit: freezed == playerUnit ? _self.playerUnit : playerUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,enemyUnit: freezed == enemyUnit ? _self.enemyUnit : enemyUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,animationQueue: null == animationQueue ? _self._animationQueue : animationQueue // ignore: cast_nullable_to_non_nullable
as List<BattleEvent>,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BattleOutcome?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,bonusXp: null == bonusXp ? _self.bonusXp : bonusXp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
