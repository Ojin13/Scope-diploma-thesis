// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pvp_battle_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PvpBattleBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PvpBattleBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PvpBattleBlocEvent()';
}


}

/// @nodoc
class $PvpBattleBlocEventCopyWith<$Res>  {
$PvpBattleBlocEventCopyWith(PvpBattleBlocEvent _, $Res Function(PvpBattleBlocEvent) __);
}


/// Adds pattern-matching-related methods to [PvpBattleBlocEvent].
extension PvpBattleBlocEventPatterns on PvpBattleBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _StartedEvent value)?  started,TResult Function( _FightStartedEvent value)?  fightStarted,TResult Function( _AnimationCompletedEvent value)?  animationCompleted,TResult Function( _EncounterIntroDismissedEvent value)?  encounterIntroDismissed,TResult Function( _ContinuePressedEvent value)?  continuePressed,TResult Function( _BattleExitedEvent value)?  battleExited,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that);case _FightStartedEvent() when fightStarted != null:
return fightStarted(_that);case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted(_that);case _EncounterIntroDismissedEvent() when encounterIntroDismissed != null:
return encounterIntroDismissed(_that);case _ContinuePressedEvent() when continuePressed != null:
return continuePressed(_that);case _BattleExitedEvent() when battleExited != null:
return battleExited(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _StartedEvent value)  started,required TResult Function( _FightStartedEvent value)  fightStarted,required TResult Function( _AnimationCompletedEvent value)  animationCompleted,required TResult Function( _EncounterIntroDismissedEvent value)  encounterIntroDismissed,required TResult Function( _ContinuePressedEvent value)  continuePressed,required TResult Function( _BattleExitedEvent value)  battleExited,}){
final _that = this;
switch (_that) {
case _StartedEvent():
return started(_that);case _FightStartedEvent():
return fightStarted(_that);case _AnimationCompletedEvent():
return animationCompleted(_that);case _EncounterIntroDismissedEvent():
return encounterIntroDismissed(_that);case _ContinuePressedEvent():
return continuePressed(_that);case _BattleExitedEvent():
return battleExited(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _StartedEvent value)?  started,TResult? Function( _FightStartedEvent value)?  fightStarted,TResult? Function( _AnimationCompletedEvent value)?  animationCompleted,TResult? Function( _EncounterIntroDismissedEvent value)?  encounterIntroDismissed,TResult? Function( _ContinuePressedEvent value)?  continuePressed,TResult? Function( _BattleExitedEvent value)?  battleExited,}){
final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that);case _FightStartedEvent() when fightStarted != null:
return fightStarted(_that);case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted(_that);case _EncounterIntroDismissedEvent() when encounterIntroDismissed != null:
return encounterIntroDismissed(_that);case _ContinuePressedEvent() when continuePressed != null:
return continuePressed(_that);case _BattleExitedEvent() when battleExited != null:
return battleExited(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UserEquipmentProfile opponent,  bool isArenaFight)?  started,TResult Function()?  fightStarted,TResult Function()?  animationCompleted,TResult Function()?  encounterIntroDismissed,TResult Function()?  continuePressed,TResult Function()?  battleExited,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that.opponent,_that.isArenaFight);case _FightStartedEvent() when fightStarted != null:
return fightStarted();case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted();case _EncounterIntroDismissedEvent() when encounterIntroDismissed != null:
return encounterIntroDismissed();case _ContinuePressedEvent() when continuePressed != null:
return continuePressed();case _BattleExitedEvent() when battleExited != null:
return battleExited();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UserEquipmentProfile opponent,  bool isArenaFight)  started,required TResult Function()  fightStarted,required TResult Function()  animationCompleted,required TResult Function()  encounterIntroDismissed,required TResult Function()  continuePressed,required TResult Function()  battleExited,}) {final _that = this;
switch (_that) {
case _StartedEvent():
return started(_that.opponent,_that.isArenaFight);case _FightStartedEvent():
return fightStarted();case _AnimationCompletedEvent():
return animationCompleted();case _EncounterIntroDismissedEvent():
return encounterIntroDismissed();case _ContinuePressedEvent():
return continuePressed();case _BattleExitedEvent():
return battleExited();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UserEquipmentProfile opponent,  bool isArenaFight)?  started,TResult? Function()?  fightStarted,TResult? Function()?  animationCompleted,TResult? Function()?  encounterIntroDismissed,TResult? Function()?  continuePressed,TResult? Function()?  battleExited,}) {final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that.opponent,_that.isArenaFight);case _FightStartedEvent() when fightStarted != null:
return fightStarted();case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted();case _EncounterIntroDismissedEvent() when encounterIntroDismissed != null:
return encounterIntroDismissed();case _ContinuePressedEvent() when continuePressed != null:
return continuePressed();case _BattleExitedEvent() when battleExited != null:
return battleExited();case _:
  return null;

}
}

}

/// @nodoc


class _StartedEvent implements PvpBattleBlocEvent {
  const _StartedEvent({required this.opponent, this.isArenaFight = false});
  

 final  UserEquipmentProfile opponent;
@JsonKey() final  bool isArenaFight;

/// Create a copy of PvpBattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartedEventCopyWith<_StartedEvent> get copyWith => __$StartedEventCopyWithImpl<_StartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartedEvent&&(identical(other.opponent, opponent) || other.opponent == opponent)&&(identical(other.isArenaFight, isArenaFight) || other.isArenaFight == isArenaFight));
}


@override
int get hashCode => Object.hash(runtimeType,opponent,isArenaFight);

@override
String toString() {
  return 'PvpBattleBlocEvent.started(opponent: $opponent, isArenaFight: $isArenaFight)';
}


}

/// @nodoc
abstract mixin class _$StartedEventCopyWith<$Res> implements $PvpBattleBlocEventCopyWith<$Res> {
  factory _$StartedEventCopyWith(_StartedEvent value, $Res Function(_StartedEvent) _then) = __$StartedEventCopyWithImpl;
@useResult
$Res call({
 UserEquipmentProfile opponent, bool isArenaFight
});


$UserEquipmentProfileCopyWith<$Res> get opponent;

}
/// @nodoc
class __$StartedEventCopyWithImpl<$Res>
    implements _$StartedEventCopyWith<$Res> {
  __$StartedEventCopyWithImpl(this._self, this._then);

  final _StartedEvent _self;
  final $Res Function(_StartedEvent) _then;

/// Create a copy of PvpBattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? opponent = null,Object? isArenaFight = null,}) {
  return _then(_StartedEvent(
opponent: null == opponent ? _self.opponent : opponent // ignore: cast_nullable_to_non_nullable
as UserEquipmentProfile,isArenaFight: null == isArenaFight ? _self.isArenaFight : isArenaFight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PvpBattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEquipmentProfileCopyWith<$Res> get opponent {
  
  return $UserEquipmentProfileCopyWith<$Res>(_self.opponent, (value) {
    return _then(_self.copyWith(opponent: value));
  });
}
}

/// @nodoc


class _FightStartedEvent implements PvpBattleBlocEvent {
  const _FightStartedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FightStartedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PvpBattleBlocEvent.fightStarted()';
}


}




/// @nodoc


class _AnimationCompletedEvent implements PvpBattleBlocEvent {
  const _AnimationCompletedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimationCompletedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PvpBattleBlocEvent.animationCompleted()';
}


}




/// @nodoc


class _EncounterIntroDismissedEvent implements PvpBattleBlocEvent {
  const _EncounterIntroDismissedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EncounterIntroDismissedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PvpBattleBlocEvent.encounterIntroDismissed()';
}


}




/// @nodoc


class _ContinuePressedEvent implements PvpBattleBlocEvent {
  const _ContinuePressedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContinuePressedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PvpBattleBlocEvent.continuePressed()';
}


}




/// @nodoc


class _BattleExitedEvent implements PvpBattleBlocEvent {
  const _BattleExitedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BattleExitedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PvpBattleBlocEvent.battleExited()';
}


}




/// @nodoc
mixin _$PvpBattleBlocState {

 PvpBattleBlocPhase get phase; BattleUnit? get playerUnit; BattleUnit? get opponentUnit; List<BattleEvent> get animationQueue; BattleOutcome? get outcome; String? get errorMessage; bool get isArenaFight; bool get encounterIntroComplete;// Gold earned from arena victory (null if no reward or defeat).
 int? get arenaRewardGold; int get arenaLevelDifference;
/// Create a copy of PvpBattleBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PvpBattleBlocStateCopyWith<PvpBattleBlocState> get copyWith => _$PvpBattleBlocStateCopyWithImpl<PvpBattleBlocState>(this as PvpBattleBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PvpBattleBlocState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.playerUnit, playerUnit) || other.playerUnit == playerUnit)&&(identical(other.opponentUnit, opponentUnit) || other.opponentUnit == opponentUnit)&&const DeepCollectionEquality().equals(other.animationQueue, animationQueue)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isArenaFight, isArenaFight) || other.isArenaFight == isArenaFight)&&(identical(other.encounterIntroComplete, encounterIntroComplete) || other.encounterIntroComplete == encounterIntroComplete)&&(identical(other.arenaRewardGold, arenaRewardGold) || other.arenaRewardGold == arenaRewardGold)&&(identical(other.arenaLevelDifference, arenaLevelDifference) || other.arenaLevelDifference == arenaLevelDifference));
}


@override
int get hashCode => Object.hash(runtimeType,phase,playerUnit,opponentUnit,const DeepCollectionEquality().hash(animationQueue),outcome,errorMessage,isArenaFight,encounterIntroComplete,arenaRewardGold,arenaLevelDifference);

@override
String toString() {
  return 'PvpBattleBlocState(phase: $phase, playerUnit: $playerUnit, opponentUnit: $opponentUnit, animationQueue: $animationQueue, outcome: $outcome, errorMessage: $errorMessage, isArenaFight: $isArenaFight, encounterIntroComplete: $encounterIntroComplete, arenaRewardGold: $arenaRewardGold, arenaLevelDifference: $arenaLevelDifference)';
}


}

/// @nodoc
abstract mixin class $PvpBattleBlocStateCopyWith<$Res>  {
  factory $PvpBattleBlocStateCopyWith(PvpBattleBlocState value, $Res Function(PvpBattleBlocState) _then) = _$PvpBattleBlocStateCopyWithImpl;
@useResult
$Res call({
 PvpBattleBlocPhase phase, BattleUnit? playerUnit, BattleUnit? opponentUnit, List<BattleEvent> animationQueue, BattleOutcome? outcome, String? errorMessage, bool isArenaFight, bool encounterIntroComplete, int? arenaRewardGold, int arenaLevelDifference
});




}
/// @nodoc
class _$PvpBattleBlocStateCopyWithImpl<$Res>
    implements $PvpBattleBlocStateCopyWith<$Res> {
  _$PvpBattleBlocStateCopyWithImpl(this._self, this._then);

  final PvpBattleBlocState _self;
  final $Res Function(PvpBattleBlocState) _then;

/// Create a copy of PvpBattleBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? playerUnit = freezed,Object? opponentUnit = freezed,Object? animationQueue = null,Object? outcome = freezed,Object? errorMessage = freezed,Object? isArenaFight = null,Object? encounterIntroComplete = null,Object? arenaRewardGold = freezed,Object? arenaLevelDifference = null,}) {
  return _then(_self.copyWith(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as PvpBattleBlocPhase,playerUnit: freezed == playerUnit ? _self.playerUnit : playerUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,opponentUnit: freezed == opponentUnit ? _self.opponentUnit : opponentUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,animationQueue: null == animationQueue ? _self.animationQueue : animationQueue // ignore: cast_nullable_to_non_nullable
as List<BattleEvent>,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BattleOutcome?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isArenaFight: null == isArenaFight ? _self.isArenaFight : isArenaFight // ignore: cast_nullable_to_non_nullable
as bool,encounterIntroComplete: null == encounterIntroComplete ? _self.encounterIntroComplete : encounterIntroComplete // ignore: cast_nullable_to_non_nullable
as bool,arenaRewardGold: freezed == arenaRewardGold ? _self.arenaRewardGold : arenaRewardGold // ignore: cast_nullable_to_non_nullable
as int?,arenaLevelDifference: null == arenaLevelDifference ? _self.arenaLevelDifference : arenaLevelDifference // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PvpBattleBlocState].
extension PvpBattleBlocStatePatterns on PvpBattleBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PvpBattleBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PvpBattleBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PvpBattleBlocState value)  $default,){
final _that = this;
switch (_that) {
case _PvpBattleBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PvpBattleBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _PvpBattleBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PvpBattleBlocPhase phase,  BattleUnit? playerUnit,  BattleUnit? opponentUnit,  List<BattleEvent> animationQueue,  BattleOutcome? outcome,  String? errorMessage,  bool isArenaFight,  bool encounterIntroComplete,  int? arenaRewardGold,  int arenaLevelDifference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PvpBattleBlocState() when $default != null:
return $default(_that.phase,_that.playerUnit,_that.opponentUnit,_that.animationQueue,_that.outcome,_that.errorMessage,_that.isArenaFight,_that.encounterIntroComplete,_that.arenaRewardGold,_that.arenaLevelDifference);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PvpBattleBlocPhase phase,  BattleUnit? playerUnit,  BattleUnit? opponentUnit,  List<BattleEvent> animationQueue,  BattleOutcome? outcome,  String? errorMessage,  bool isArenaFight,  bool encounterIntroComplete,  int? arenaRewardGold,  int arenaLevelDifference)  $default,) {final _that = this;
switch (_that) {
case _PvpBattleBlocState():
return $default(_that.phase,_that.playerUnit,_that.opponentUnit,_that.animationQueue,_that.outcome,_that.errorMessage,_that.isArenaFight,_that.encounterIntroComplete,_that.arenaRewardGold,_that.arenaLevelDifference);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PvpBattleBlocPhase phase,  BattleUnit? playerUnit,  BattleUnit? opponentUnit,  List<BattleEvent> animationQueue,  BattleOutcome? outcome,  String? errorMessage,  bool isArenaFight,  bool encounterIntroComplete,  int? arenaRewardGold,  int arenaLevelDifference)?  $default,) {final _that = this;
switch (_that) {
case _PvpBattleBlocState() when $default != null:
return $default(_that.phase,_that.playerUnit,_that.opponentUnit,_that.animationQueue,_that.outcome,_that.errorMessage,_that.isArenaFight,_that.encounterIntroComplete,_that.arenaRewardGold,_that.arenaLevelDifference);case _:
  return null;

}
}

}

/// @nodoc


class _PvpBattleBlocState implements PvpBattleBlocState {
  const _PvpBattleBlocState({this.phase = PvpBattleBlocPhase.loading, this.playerUnit, this.opponentUnit, final  List<BattleEvent> animationQueue = const [], this.outcome, this.errorMessage, this.isArenaFight = false, this.encounterIntroComplete = false, this.arenaRewardGold, this.arenaLevelDifference = 0}): _animationQueue = animationQueue;
  

@override@JsonKey() final  PvpBattleBlocPhase phase;
@override final  BattleUnit? playerUnit;
@override final  BattleUnit? opponentUnit;
 final  List<BattleEvent> _animationQueue;
@override@JsonKey() List<BattleEvent> get animationQueue {
  if (_animationQueue is EqualUnmodifiableListView) return _animationQueue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_animationQueue);
}

@override final  BattleOutcome? outcome;
@override final  String? errorMessage;
@override@JsonKey() final  bool isArenaFight;
@override@JsonKey() final  bool encounterIntroComplete;
// Gold earned from arena victory (null if no reward or defeat).
@override final  int? arenaRewardGold;
@override@JsonKey() final  int arenaLevelDifference;

/// Create a copy of PvpBattleBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PvpBattleBlocStateCopyWith<_PvpBattleBlocState> get copyWith => __$PvpBattleBlocStateCopyWithImpl<_PvpBattleBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PvpBattleBlocState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.playerUnit, playerUnit) || other.playerUnit == playerUnit)&&(identical(other.opponentUnit, opponentUnit) || other.opponentUnit == opponentUnit)&&const DeepCollectionEquality().equals(other._animationQueue, _animationQueue)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isArenaFight, isArenaFight) || other.isArenaFight == isArenaFight)&&(identical(other.encounterIntroComplete, encounterIntroComplete) || other.encounterIntroComplete == encounterIntroComplete)&&(identical(other.arenaRewardGold, arenaRewardGold) || other.arenaRewardGold == arenaRewardGold)&&(identical(other.arenaLevelDifference, arenaLevelDifference) || other.arenaLevelDifference == arenaLevelDifference));
}


@override
int get hashCode => Object.hash(runtimeType,phase,playerUnit,opponentUnit,const DeepCollectionEquality().hash(_animationQueue),outcome,errorMessage,isArenaFight,encounterIntroComplete,arenaRewardGold,arenaLevelDifference);

@override
String toString() {
  return 'PvpBattleBlocState(phase: $phase, playerUnit: $playerUnit, opponentUnit: $opponentUnit, animationQueue: $animationQueue, outcome: $outcome, errorMessage: $errorMessage, isArenaFight: $isArenaFight, encounterIntroComplete: $encounterIntroComplete, arenaRewardGold: $arenaRewardGold, arenaLevelDifference: $arenaLevelDifference)';
}


}

/// @nodoc
abstract mixin class _$PvpBattleBlocStateCopyWith<$Res> implements $PvpBattleBlocStateCopyWith<$Res> {
  factory _$PvpBattleBlocStateCopyWith(_PvpBattleBlocState value, $Res Function(_PvpBattleBlocState) _then) = __$PvpBattleBlocStateCopyWithImpl;
@override @useResult
$Res call({
 PvpBattleBlocPhase phase, BattleUnit? playerUnit, BattleUnit? opponentUnit, List<BattleEvent> animationQueue, BattleOutcome? outcome, String? errorMessage, bool isArenaFight, bool encounterIntroComplete, int? arenaRewardGold, int arenaLevelDifference
});




}
/// @nodoc
class __$PvpBattleBlocStateCopyWithImpl<$Res>
    implements _$PvpBattleBlocStateCopyWith<$Res> {
  __$PvpBattleBlocStateCopyWithImpl(this._self, this._then);

  final _PvpBattleBlocState _self;
  final $Res Function(_PvpBattleBlocState) _then;

/// Create a copy of PvpBattleBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? playerUnit = freezed,Object? opponentUnit = freezed,Object? animationQueue = null,Object? outcome = freezed,Object? errorMessage = freezed,Object? isArenaFight = null,Object? encounterIntroComplete = null,Object? arenaRewardGold = freezed,Object? arenaLevelDifference = null,}) {
  return _then(_PvpBattleBlocState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as PvpBattleBlocPhase,playerUnit: freezed == playerUnit ? _self.playerUnit : playerUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,opponentUnit: freezed == opponentUnit ? _self.opponentUnit : opponentUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,animationQueue: null == animationQueue ? _self._animationQueue : animationQueue // ignore: cast_nullable_to_non_nullable
as List<BattleEvent>,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BattleOutcome?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isArenaFight: null == isArenaFight ? _self.isArenaFight : isArenaFight // ignore: cast_nullable_to_non_nullable
as bool,encounterIntroComplete: null == encounterIntroComplete ? _self.encounterIntroComplete : encounterIntroComplete // ignore: cast_nullable_to_non_nullable
as bool,arenaRewardGold: freezed == arenaRewardGold ? _self.arenaRewardGold : arenaRewardGold // ignore: cast_nullable_to_non_nullable
as int?,arenaLevelDifference: null == arenaLevelDifference ? _self.arenaLevelDifference : arenaLevelDifference // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
