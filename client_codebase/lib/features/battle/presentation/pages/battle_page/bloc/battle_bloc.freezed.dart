// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'battle_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BattleBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BattleBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent()';
}


}

/// @nodoc
class $BattleBlocEventCopyWith<$Res>  {
$BattleBlocEventCopyWith(BattleBlocEvent _, $Res Function(BattleBlocEvent) __);
}


/// Adds pattern-matching-related methods to [BattleBlocEvent].
extension BattleBlocEventPatterns on BattleBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _BattleStartedEvent value)?  battleStarted,TResult Function( _AdventureBattleStartedEvent value)?  adventureBattleStarted,TResult Function( _PlayerActionSelectedEvent value)?  playerActionSelected,TResult Function( _AnimationCompletedEvent value)?  animationCompleted,TResult Function( _BossPhaseStartedEvent value)?  bossPhaseStarted,TResult Function( _SwapModeToggledEvent value)?  swapModeToggled,TResult Function( _BattleExitedEvent value)?  battleExited,TResult Function( _SkillSelectedEvent value)?  skillSelected,TResult Function( _SkillTargetSelectedEvent value)?  skillTargetSelected,TResult Function( _SkillCancelledEvent value)?  skillCancelled,TResult Function( _SkillConfirmedEvent value)?  skillConfirmed,TResult Function( _SkipModeToggledEvent value)?  skipModeToggled,TResult Function( _SkipTurnSelectedEvent value)?  skipTurnSelected,TResult Function( _UnitTappedEvent value)?  unitTapped,TResult Function( _InspectedSkillSelectedEvent value)?  inspectedSkillSelected,TResult Function( _BattleForfeitedEvent value)?  battleForfeited,TResult Function( _StartCtaDismissedEvent value)?  startCtaDismissed,TResult Function( _AnimationQueueStartedEvent value)?  animationQueueStarted,TResult Function( _AutoBattleToggledEvent value)?  autoBattleToggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BattleStartedEvent() when battleStarted != null:
return battleStarted(_that);case _AdventureBattleStartedEvent() when adventureBattleStarted != null:
return adventureBattleStarted(_that);case _PlayerActionSelectedEvent() when playerActionSelected != null:
return playerActionSelected(_that);case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted(_that);case _BossPhaseStartedEvent() when bossPhaseStarted != null:
return bossPhaseStarted(_that);case _SwapModeToggledEvent() when swapModeToggled != null:
return swapModeToggled(_that);case _BattleExitedEvent() when battleExited != null:
return battleExited(_that);case _SkillSelectedEvent() when skillSelected != null:
return skillSelected(_that);case _SkillTargetSelectedEvent() when skillTargetSelected != null:
return skillTargetSelected(_that);case _SkillCancelledEvent() when skillCancelled != null:
return skillCancelled(_that);case _SkillConfirmedEvent() when skillConfirmed != null:
return skillConfirmed(_that);case _SkipModeToggledEvent() when skipModeToggled != null:
return skipModeToggled(_that);case _SkipTurnSelectedEvent() when skipTurnSelected != null:
return skipTurnSelected(_that);case _UnitTappedEvent() when unitTapped != null:
return unitTapped(_that);case _InspectedSkillSelectedEvent() when inspectedSkillSelected != null:
return inspectedSkillSelected(_that);case _BattleForfeitedEvent() when battleForfeited != null:
return battleForfeited(_that);case _StartCtaDismissedEvent() when startCtaDismissed != null:
return startCtaDismissed(_that);case _AnimationQueueStartedEvent() when animationQueueStarted != null:
return animationQueueStarted(_that);case _AutoBattleToggledEvent() when autoBattleToggled != null:
return autoBattleToggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _BattleStartedEvent value)  battleStarted,required TResult Function( _AdventureBattleStartedEvent value)  adventureBattleStarted,required TResult Function( _PlayerActionSelectedEvent value)  playerActionSelected,required TResult Function( _AnimationCompletedEvent value)  animationCompleted,required TResult Function( _BossPhaseStartedEvent value)  bossPhaseStarted,required TResult Function( _SwapModeToggledEvent value)  swapModeToggled,required TResult Function( _BattleExitedEvent value)  battleExited,required TResult Function( _SkillSelectedEvent value)  skillSelected,required TResult Function( _SkillTargetSelectedEvent value)  skillTargetSelected,required TResult Function( _SkillCancelledEvent value)  skillCancelled,required TResult Function( _SkillConfirmedEvent value)  skillConfirmed,required TResult Function( _SkipModeToggledEvent value)  skipModeToggled,required TResult Function( _SkipTurnSelectedEvent value)  skipTurnSelected,required TResult Function( _UnitTappedEvent value)  unitTapped,required TResult Function( _InspectedSkillSelectedEvent value)  inspectedSkillSelected,required TResult Function( _BattleForfeitedEvent value)  battleForfeited,required TResult Function( _StartCtaDismissedEvent value)  startCtaDismissed,required TResult Function( _AnimationQueueStartedEvent value)  animationQueueStarted,required TResult Function( _AutoBattleToggledEvent value)  autoBattleToggled,}){
final _that = this;
switch (_that) {
case _BattleStartedEvent():
return battleStarted(_that);case _AdventureBattleStartedEvent():
return adventureBattleStarted(_that);case _PlayerActionSelectedEvent():
return playerActionSelected(_that);case _AnimationCompletedEvent():
return animationCompleted(_that);case _BossPhaseStartedEvent():
return bossPhaseStarted(_that);case _SwapModeToggledEvent():
return swapModeToggled(_that);case _BattleExitedEvent():
return battleExited(_that);case _SkillSelectedEvent():
return skillSelected(_that);case _SkillTargetSelectedEvent():
return skillTargetSelected(_that);case _SkillCancelledEvent():
return skillCancelled(_that);case _SkillConfirmedEvent():
return skillConfirmed(_that);case _SkipModeToggledEvent():
return skipModeToggled(_that);case _SkipTurnSelectedEvent():
return skipTurnSelected(_that);case _UnitTappedEvent():
return unitTapped(_that);case _InspectedSkillSelectedEvent():
return inspectedSkillSelected(_that);case _BattleForfeitedEvent():
return battleForfeited(_that);case _StartCtaDismissedEvent():
return startCtaDismissed(_that);case _AnimationQueueStartedEvent():
return animationQueueStarted(_that);case _AutoBattleToggledEvent():
return autoBattleToggled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _BattleStartedEvent value)?  battleStarted,TResult? Function( _AdventureBattleStartedEvent value)?  adventureBattleStarted,TResult? Function( _PlayerActionSelectedEvent value)?  playerActionSelected,TResult? Function( _AnimationCompletedEvent value)?  animationCompleted,TResult? Function( _BossPhaseStartedEvent value)?  bossPhaseStarted,TResult? Function( _SwapModeToggledEvent value)?  swapModeToggled,TResult? Function( _BattleExitedEvent value)?  battleExited,TResult? Function( _SkillSelectedEvent value)?  skillSelected,TResult? Function( _SkillTargetSelectedEvent value)?  skillTargetSelected,TResult? Function( _SkillCancelledEvent value)?  skillCancelled,TResult? Function( _SkillConfirmedEvent value)?  skillConfirmed,TResult? Function( _SkipModeToggledEvent value)?  skipModeToggled,TResult? Function( _SkipTurnSelectedEvent value)?  skipTurnSelected,TResult? Function( _UnitTappedEvent value)?  unitTapped,TResult? Function( _InspectedSkillSelectedEvent value)?  inspectedSkillSelected,TResult? Function( _BattleForfeitedEvent value)?  battleForfeited,TResult? Function( _StartCtaDismissedEvent value)?  startCtaDismissed,TResult? Function( _AnimationQueueStartedEvent value)?  animationQueueStarted,TResult? Function( _AutoBattleToggledEvent value)?  autoBattleToggled,}){
final _that = this;
switch (_that) {
case _BattleStartedEvent() when battleStarted != null:
return battleStarted(_that);case _AdventureBattleStartedEvent() when adventureBattleStarted != null:
return adventureBattleStarted(_that);case _PlayerActionSelectedEvent() when playerActionSelected != null:
return playerActionSelected(_that);case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted(_that);case _BossPhaseStartedEvent() when bossPhaseStarted != null:
return bossPhaseStarted(_that);case _SwapModeToggledEvent() when swapModeToggled != null:
return swapModeToggled(_that);case _BattleExitedEvent() when battleExited != null:
return battleExited(_that);case _SkillSelectedEvent() when skillSelected != null:
return skillSelected(_that);case _SkillTargetSelectedEvent() when skillTargetSelected != null:
return skillTargetSelected(_that);case _SkillCancelledEvent() when skillCancelled != null:
return skillCancelled(_that);case _SkillConfirmedEvent() when skillConfirmed != null:
return skillConfirmed(_that);case _SkipModeToggledEvent() when skipModeToggled != null:
return skipModeToggled(_that);case _SkipTurnSelectedEvent() when skipTurnSelected != null:
return skipTurnSelected(_that);case _UnitTappedEvent() when unitTapped != null:
return unitTapped(_that);case _InspectedSkillSelectedEvent() when inspectedSkillSelected != null:
return inspectedSkillSelected(_that);case _BattleForfeitedEvent() when battleForfeited != null:
return battleForfeited(_that);case _StartCtaDismissedEvent() when startCtaDismissed != null:
return startCtaDismissed(_that);case _AnimationQueueStartedEvent() when animationQueueStarted != null:
return animationQueueStarted(_that);case _AutoBattleToggledEvent() when autoBattleToggled != null:
return autoBattleToggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( StartBattleDto dto)?  battleStarted,TResult Function( StartAdventureBattleDto dto)?  adventureBattleStarted,TResult Function( BattleAction action)?  playerActionSelected,TResult Function()?  animationCompleted,TResult Function()?  bossPhaseStarted,TResult Function()?  swapModeToggled,TResult Function()?  battleExited,TResult Function( String skillId)?  skillSelected,TResult Function( String targetId)?  skillTargetSelected,TResult Function()?  skillCancelled,TResult Function()?  skillConfirmed,TResult Function()?  skipModeToggled,TResult Function()?  skipTurnSelected,TResult Function( String unitId)?  unitTapped,TResult Function( String skillId)?  inspectedSkillSelected,TResult Function()?  battleForfeited,TResult Function()?  startCtaDismissed,TResult Function()?  animationQueueStarted,TResult Function()?  autoBattleToggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BattleStartedEvent() when battleStarted != null:
return battleStarted(_that.dto);case _AdventureBattleStartedEvent() when adventureBattleStarted != null:
return adventureBattleStarted(_that.dto);case _PlayerActionSelectedEvent() when playerActionSelected != null:
return playerActionSelected(_that.action);case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted();case _BossPhaseStartedEvent() when bossPhaseStarted != null:
return bossPhaseStarted();case _SwapModeToggledEvent() when swapModeToggled != null:
return swapModeToggled();case _BattleExitedEvent() when battleExited != null:
return battleExited();case _SkillSelectedEvent() when skillSelected != null:
return skillSelected(_that.skillId);case _SkillTargetSelectedEvent() when skillTargetSelected != null:
return skillTargetSelected(_that.targetId);case _SkillCancelledEvent() when skillCancelled != null:
return skillCancelled();case _SkillConfirmedEvent() when skillConfirmed != null:
return skillConfirmed();case _SkipModeToggledEvent() when skipModeToggled != null:
return skipModeToggled();case _SkipTurnSelectedEvent() when skipTurnSelected != null:
return skipTurnSelected();case _UnitTappedEvent() when unitTapped != null:
return unitTapped(_that.unitId);case _InspectedSkillSelectedEvent() when inspectedSkillSelected != null:
return inspectedSkillSelected(_that.skillId);case _BattleForfeitedEvent() when battleForfeited != null:
return battleForfeited();case _StartCtaDismissedEvent() when startCtaDismissed != null:
return startCtaDismissed();case _AnimationQueueStartedEvent() when animationQueueStarted != null:
return animationQueueStarted();case _AutoBattleToggledEvent() when autoBattleToggled != null:
return autoBattleToggled();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( StartBattleDto dto)  battleStarted,required TResult Function( StartAdventureBattleDto dto)  adventureBattleStarted,required TResult Function( BattleAction action)  playerActionSelected,required TResult Function()  animationCompleted,required TResult Function()  bossPhaseStarted,required TResult Function()  swapModeToggled,required TResult Function()  battleExited,required TResult Function( String skillId)  skillSelected,required TResult Function( String targetId)  skillTargetSelected,required TResult Function()  skillCancelled,required TResult Function()  skillConfirmed,required TResult Function()  skipModeToggled,required TResult Function()  skipTurnSelected,required TResult Function( String unitId)  unitTapped,required TResult Function( String skillId)  inspectedSkillSelected,required TResult Function()  battleForfeited,required TResult Function()  startCtaDismissed,required TResult Function()  animationQueueStarted,required TResult Function()  autoBattleToggled,}) {final _that = this;
switch (_that) {
case _BattleStartedEvent():
return battleStarted(_that.dto);case _AdventureBattleStartedEvent():
return adventureBattleStarted(_that.dto);case _PlayerActionSelectedEvent():
return playerActionSelected(_that.action);case _AnimationCompletedEvent():
return animationCompleted();case _BossPhaseStartedEvent():
return bossPhaseStarted();case _SwapModeToggledEvent():
return swapModeToggled();case _BattleExitedEvent():
return battleExited();case _SkillSelectedEvent():
return skillSelected(_that.skillId);case _SkillTargetSelectedEvent():
return skillTargetSelected(_that.targetId);case _SkillCancelledEvent():
return skillCancelled();case _SkillConfirmedEvent():
return skillConfirmed();case _SkipModeToggledEvent():
return skipModeToggled();case _SkipTurnSelectedEvent():
return skipTurnSelected();case _UnitTappedEvent():
return unitTapped(_that.unitId);case _InspectedSkillSelectedEvent():
return inspectedSkillSelected(_that.skillId);case _BattleForfeitedEvent():
return battleForfeited();case _StartCtaDismissedEvent():
return startCtaDismissed();case _AnimationQueueStartedEvent():
return animationQueueStarted();case _AutoBattleToggledEvent():
return autoBattleToggled();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( StartBattleDto dto)?  battleStarted,TResult? Function( StartAdventureBattleDto dto)?  adventureBattleStarted,TResult? Function( BattleAction action)?  playerActionSelected,TResult? Function()?  animationCompleted,TResult? Function()?  bossPhaseStarted,TResult? Function()?  swapModeToggled,TResult? Function()?  battleExited,TResult? Function( String skillId)?  skillSelected,TResult? Function( String targetId)?  skillTargetSelected,TResult? Function()?  skillCancelled,TResult? Function()?  skillConfirmed,TResult? Function()?  skipModeToggled,TResult? Function()?  skipTurnSelected,TResult? Function( String unitId)?  unitTapped,TResult? Function( String skillId)?  inspectedSkillSelected,TResult? Function()?  battleForfeited,TResult? Function()?  startCtaDismissed,TResult? Function()?  animationQueueStarted,TResult? Function()?  autoBattleToggled,}) {final _that = this;
switch (_that) {
case _BattleStartedEvent() when battleStarted != null:
return battleStarted(_that.dto);case _AdventureBattleStartedEvent() when adventureBattleStarted != null:
return adventureBattleStarted(_that.dto);case _PlayerActionSelectedEvent() when playerActionSelected != null:
return playerActionSelected(_that.action);case _AnimationCompletedEvent() when animationCompleted != null:
return animationCompleted();case _BossPhaseStartedEvent() when bossPhaseStarted != null:
return bossPhaseStarted();case _SwapModeToggledEvent() when swapModeToggled != null:
return swapModeToggled();case _BattleExitedEvent() when battleExited != null:
return battleExited();case _SkillSelectedEvent() when skillSelected != null:
return skillSelected(_that.skillId);case _SkillTargetSelectedEvent() when skillTargetSelected != null:
return skillTargetSelected(_that.targetId);case _SkillCancelledEvent() when skillCancelled != null:
return skillCancelled();case _SkillConfirmedEvent() when skillConfirmed != null:
return skillConfirmed();case _SkipModeToggledEvent() when skipModeToggled != null:
return skipModeToggled();case _SkipTurnSelectedEvent() when skipTurnSelected != null:
return skipTurnSelected();case _UnitTappedEvent() when unitTapped != null:
return unitTapped(_that.unitId);case _InspectedSkillSelectedEvent() when inspectedSkillSelected != null:
return inspectedSkillSelected(_that.skillId);case _BattleForfeitedEvent() when battleForfeited != null:
return battleForfeited();case _StartCtaDismissedEvent() when startCtaDismissed != null:
return startCtaDismissed();case _AnimationQueueStartedEvent() when animationQueueStarted != null:
return animationQueueStarted();case _AutoBattleToggledEvent() when autoBattleToggled != null:
return autoBattleToggled();case _:
  return null;

}
}

}

/// @nodoc


class _BattleStartedEvent implements BattleBlocEvent {
  const _BattleStartedEvent({required this.dto});
  

 final  StartBattleDto dto;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BattleStartedEventCopyWith<_BattleStartedEvent> get copyWith => __$BattleStartedEventCopyWithImpl<_BattleStartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BattleStartedEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'BattleBlocEvent.battleStarted(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$BattleStartedEventCopyWith<$Res> implements $BattleBlocEventCopyWith<$Res> {
  factory _$BattleStartedEventCopyWith(_BattleStartedEvent value, $Res Function(_BattleStartedEvent) _then) = __$BattleStartedEventCopyWithImpl;
@useResult
$Res call({
 StartBattleDto dto
});




}
/// @nodoc
class __$BattleStartedEventCopyWithImpl<$Res>
    implements _$BattleStartedEventCopyWith<$Res> {
  __$BattleStartedEventCopyWithImpl(this._self, this._then);

  final _BattleStartedEvent _self;
  final $Res Function(_BattleStartedEvent) _then;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_BattleStartedEvent(
dto: null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as StartBattleDto,
  ));
}


}

/// @nodoc


class _AdventureBattleStartedEvent implements BattleBlocEvent {
  const _AdventureBattleStartedEvent({required this.dto});
  

 final  StartAdventureBattleDto dto;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdventureBattleStartedEventCopyWith<_AdventureBattleStartedEvent> get copyWith => __$AdventureBattleStartedEventCopyWithImpl<_AdventureBattleStartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdventureBattleStartedEvent&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'BattleBlocEvent.adventureBattleStarted(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$AdventureBattleStartedEventCopyWith<$Res> implements $BattleBlocEventCopyWith<$Res> {
  factory _$AdventureBattleStartedEventCopyWith(_AdventureBattleStartedEvent value, $Res Function(_AdventureBattleStartedEvent) _then) = __$AdventureBattleStartedEventCopyWithImpl;
@useResult
$Res call({
 StartAdventureBattleDto dto
});




}
/// @nodoc
class __$AdventureBattleStartedEventCopyWithImpl<$Res>
    implements _$AdventureBattleStartedEventCopyWith<$Res> {
  __$AdventureBattleStartedEventCopyWithImpl(this._self, this._then);

  final _AdventureBattleStartedEvent _self;
  final $Res Function(_AdventureBattleStartedEvent) _then;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_AdventureBattleStartedEvent(
dto: null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as StartAdventureBattleDto,
  ));
}


}

/// @nodoc


class _PlayerActionSelectedEvent implements BattleBlocEvent {
  const _PlayerActionSelectedEvent({required this.action});
  

 final  BattleAction action;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerActionSelectedEventCopyWith<_PlayerActionSelectedEvent> get copyWith => __$PlayerActionSelectedEventCopyWithImpl<_PlayerActionSelectedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerActionSelectedEvent&&(identical(other.action, action) || other.action == action));
}


@override
int get hashCode => Object.hash(runtimeType,action);

@override
String toString() {
  return 'BattleBlocEvent.playerActionSelected(action: $action)';
}


}

/// @nodoc
abstract mixin class _$PlayerActionSelectedEventCopyWith<$Res> implements $BattleBlocEventCopyWith<$Res> {
  factory _$PlayerActionSelectedEventCopyWith(_PlayerActionSelectedEvent value, $Res Function(_PlayerActionSelectedEvent) _then) = __$PlayerActionSelectedEventCopyWithImpl;
@useResult
$Res call({
 BattleAction action
});




}
/// @nodoc
class __$PlayerActionSelectedEventCopyWithImpl<$Res>
    implements _$PlayerActionSelectedEventCopyWith<$Res> {
  __$PlayerActionSelectedEventCopyWithImpl(this._self, this._then);

  final _PlayerActionSelectedEvent _self;
  final $Res Function(_PlayerActionSelectedEvent) _then;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? action = null,}) {
  return _then(_PlayerActionSelectedEvent(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as BattleAction,
  ));
}


}

/// @nodoc


class _AnimationCompletedEvent implements BattleBlocEvent {
  const _AnimationCompletedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimationCompletedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.animationCompleted()';
}


}




/// @nodoc


class _BossPhaseStartedEvent implements BattleBlocEvent {
  const _BossPhaseStartedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BossPhaseStartedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.bossPhaseStarted()';
}


}




/// @nodoc


class _SwapModeToggledEvent implements BattleBlocEvent {
  const _SwapModeToggledEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SwapModeToggledEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.swapModeToggled()';
}


}




/// @nodoc


class _BattleExitedEvent implements BattleBlocEvent {
  const _BattleExitedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BattleExitedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.battleExited()';
}


}




/// @nodoc


class _SkillSelectedEvent implements BattleBlocEvent {
  const _SkillSelectedEvent({required this.skillId});
  

 final  String skillId;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillSelectedEventCopyWith<_SkillSelectedEvent> get copyWith => __$SkillSelectedEventCopyWithImpl<_SkillSelectedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillSelectedEvent&&(identical(other.skillId, skillId) || other.skillId == skillId));
}


@override
int get hashCode => Object.hash(runtimeType,skillId);

@override
String toString() {
  return 'BattleBlocEvent.skillSelected(skillId: $skillId)';
}


}

/// @nodoc
abstract mixin class _$SkillSelectedEventCopyWith<$Res> implements $BattleBlocEventCopyWith<$Res> {
  factory _$SkillSelectedEventCopyWith(_SkillSelectedEvent value, $Res Function(_SkillSelectedEvent) _then) = __$SkillSelectedEventCopyWithImpl;
@useResult
$Res call({
 String skillId
});




}
/// @nodoc
class __$SkillSelectedEventCopyWithImpl<$Res>
    implements _$SkillSelectedEventCopyWith<$Res> {
  __$SkillSelectedEventCopyWithImpl(this._self, this._then);

  final _SkillSelectedEvent _self;
  final $Res Function(_SkillSelectedEvent) _then;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? skillId = null,}) {
  return _then(_SkillSelectedEvent(
skillId: null == skillId ? _self.skillId : skillId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SkillTargetSelectedEvent implements BattleBlocEvent {
  const _SkillTargetSelectedEvent({required this.targetId});
  

 final  String targetId;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillTargetSelectedEventCopyWith<_SkillTargetSelectedEvent> get copyWith => __$SkillTargetSelectedEventCopyWithImpl<_SkillTargetSelectedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillTargetSelectedEvent&&(identical(other.targetId, targetId) || other.targetId == targetId));
}


@override
int get hashCode => Object.hash(runtimeType,targetId);

@override
String toString() {
  return 'BattleBlocEvent.skillTargetSelected(targetId: $targetId)';
}


}

/// @nodoc
abstract mixin class _$SkillTargetSelectedEventCopyWith<$Res> implements $BattleBlocEventCopyWith<$Res> {
  factory _$SkillTargetSelectedEventCopyWith(_SkillTargetSelectedEvent value, $Res Function(_SkillTargetSelectedEvent) _then) = __$SkillTargetSelectedEventCopyWithImpl;
@useResult
$Res call({
 String targetId
});




}
/// @nodoc
class __$SkillTargetSelectedEventCopyWithImpl<$Res>
    implements _$SkillTargetSelectedEventCopyWith<$Res> {
  __$SkillTargetSelectedEventCopyWithImpl(this._self, this._then);

  final _SkillTargetSelectedEvent _self;
  final $Res Function(_SkillTargetSelectedEvent) _then;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? targetId = null,}) {
  return _then(_SkillTargetSelectedEvent(
targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SkillCancelledEvent implements BattleBlocEvent {
  const _SkillCancelledEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillCancelledEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.skillCancelled()';
}


}




/// @nodoc


class _SkillConfirmedEvent implements BattleBlocEvent {
  const _SkillConfirmedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillConfirmedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.skillConfirmed()';
}


}




/// @nodoc


class _SkipModeToggledEvent implements BattleBlocEvent {
  const _SkipModeToggledEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkipModeToggledEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.skipModeToggled()';
}


}




/// @nodoc


class _SkipTurnSelectedEvent implements BattleBlocEvent {
  const _SkipTurnSelectedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkipTurnSelectedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.skipTurnSelected()';
}


}




/// @nodoc


class _UnitTappedEvent implements BattleBlocEvent {
  const _UnitTappedEvent({required this.unitId});
  

 final  String unitId;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitTappedEventCopyWith<_UnitTappedEvent> get copyWith => __$UnitTappedEventCopyWithImpl<_UnitTappedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitTappedEvent&&(identical(other.unitId, unitId) || other.unitId == unitId));
}


@override
int get hashCode => Object.hash(runtimeType,unitId);

@override
String toString() {
  return 'BattleBlocEvent.unitTapped(unitId: $unitId)';
}


}

/// @nodoc
abstract mixin class _$UnitTappedEventCopyWith<$Res> implements $BattleBlocEventCopyWith<$Res> {
  factory _$UnitTappedEventCopyWith(_UnitTappedEvent value, $Res Function(_UnitTappedEvent) _then) = __$UnitTappedEventCopyWithImpl;
@useResult
$Res call({
 String unitId
});




}
/// @nodoc
class __$UnitTappedEventCopyWithImpl<$Res>
    implements _$UnitTappedEventCopyWith<$Res> {
  __$UnitTappedEventCopyWithImpl(this._self, this._then);

  final _UnitTappedEvent _self;
  final $Res Function(_UnitTappedEvent) _then;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unitId = null,}) {
  return _then(_UnitTappedEvent(
unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _InspectedSkillSelectedEvent implements BattleBlocEvent {
  const _InspectedSkillSelectedEvent({required this.skillId});
  

 final  String skillId;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InspectedSkillSelectedEventCopyWith<_InspectedSkillSelectedEvent> get copyWith => __$InspectedSkillSelectedEventCopyWithImpl<_InspectedSkillSelectedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InspectedSkillSelectedEvent&&(identical(other.skillId, skillId) || other.skillId == skillId));
}


@override
int get hashCode => Object.hash(runtimeType,skillId);

@override
String toString() {
  return 'BattleBlocEvent.inspectedSkillSelected(skillId: $skillId)';
}


}

/// @nodoc
abstract mixin class _$InspectedSkillSelectedEventCopyWith<$Res> implements $BattleBlocEventCopyWith<$Res> {
  factory _$InspectedSkillSelectedEventCopyWith(_InspectedSkillSelectedEvent value, $Res Function(_InspectedSkillSelectedEvent) _then) = __$InspectedSkillSelectedEventCopyWithImpl;
@useResult
$Res call({
 String skillId
});




}
/// @nodoc
class __$InspectedSkillSelectedEventCopyWithImpl<$Res>
    implements _$InspectedSkillSelectedEventCopyWith<$Res> {
  __$InspectedSkillSelectedEventCopyWithImpl(this._self, this._then);

  final _InspectedSkillSelectedEvent _self;
  final $Res Function(_InspectedSkillSelectedEvent) _then;

/// Create a copy of BattleBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? skillId = null,}) {
  return _then(_InspectedSkillSelectedEvent(
skillId: null == skillId ? _self.skillId : skillId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _BattleForfeitedEvent implements BattleBlocEvent {
  const _BattleForfeitedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BattleForfeitedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.battleForfeited()';
}


}




/// @nodoc


class _StartCtaDismissedEvent implements BattleBlocEvent {
  const _StartCtaDismissedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartCtaDismissedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.startCtaDismissed()';
}


}




/// @nodoc


class _AnimationQueueStartedEvent implements BattleBlocEvent {
  const _AnimationQueueStartedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimationQueueStartedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.animationQueueStarted()';
}


}




/// @nodoc


class _AutoBattleToggledEvent implements BattleBlocEvent {
  const _AutoBattleToggledEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoBattleToggledEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BattleBlocEvent.autoBattleToggled()';
}


}




/// @nodoc
mixin _$BattleBlocState {

 BattleBlocPhase get phase; List<BattleUnit> get playerUnits; List<BattleUnit> get enemyUnits; List<TimelineEntry> get timelinePreview; BattleUnit? get activeUnit; List<BattleEvent> get animationQueue; List<BattleUnit> get validTargets; List<BattleUnit> get validSwapTargets; bool get isSwapMode; BattleOutcome? get outcome; String? get errorMessage; BattleUnit? get bossUnit; BattleUnit? get avatarUnit; String? get selectedSkillId; List<SkillDefinition> get availableSkills; bool get skillPendingConfirmation; bool get isSkipSelected; String? get questImagePath; String? get inspectedUnitId; List<SkillDefinition> get inspectedUnitSkills; String? get inspectedSelectedSkillId; bool get showStartCta; bool get animationQueueStarted; List<BattleEvent> get allBattleEvents; int get initialPlayerUnitCount; BattleRewards? get rewards; bool get isAutoBattleEnabled;
/// Create a copy of BattleBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BattleBlocStateCopyWith<BattleBlocState> get copyWith => _$BattleBlocStateCopyWithImpl<BattleBlocState>(this as BattleBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BattleBlocState&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.playerUnits, playerUnits)&&const DeepCollectionEquality().equals(other.enemyUnits, enemyUnits)&&const DeepCollectionEquality().equals(other.timelinePreview, timelinePreview)&&(identical(other.activeUnit, activeUnit) || other.activeUnit == activeUnit)&&const DeepCollectionEquality().equals(other.animationQueue, animationQueue)&&const DeepCollectionEquality().equals(other.validTargets, validTargets)&&const DeepCollectionEquality().equals(other.validSwapTargets, validSwapTargets)&&(identical(other.isSwapMode, isSwapMode) || other.isSwapMode == isSwapMode)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.bossUnit, bossUnit) || other.bossUnit == bossUnit)&&(identical(other.avatarUnit, avatarUnit) || other.avatarUnit == avatarUnit)&&(identical(other.selectedSkillId, selectedSkillId) || other.selectedSkillId == selectedSkillId)&&const DeepCollectionEquality().equals(other.availableSkills, availableSkills)&&(identical(other.skillPendingConfirmation, skillPendingConfirmation) || other.skillPendingConfirmation == skillPendingConfirmation)&&(identical(other.isSkipSelected, isSkipSelected) || other.isSkipSelected == isSkipSelected)&&(identical(other.questImagePath, questImagePath) || other.questImagePath == questImagePath)&&(identical(other.inspectedUnitId, inspectedUnitId) || other.inspectedUnitId == inspectedUnitId)&&const DeepCollectionEquality().equals(other.inspectedUnitSkills, inspectedUnitSkills)&&(identical(other.inspectedSelectedSkillId, inspectedSelectedSkillId) || other.inspectedSelectedSkillId == inspectedSelectedSkillId)&&(identical(other.showStartCta, showStartCta) || other.showStartCta == showStartCta)&&(identical(other.animationQueueStarted, animationQueueStarted) || other.animationQueueStarted == animationQueueStarted)&&const DeepCollectionEquality().equals(other.allBattleEvents, allBattleEvents)&&(identical(other.initialPlayerUnitCount, initialPlayerUnitCount) || other.initialPlayerUnitCount == initialPlayerUnitCount)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.isAutoBattleEnabled, isAutoBattleEnabled) || other.isAutoBattleEnabled == isAutoBattleEnabled));
}


@override
int get hashCode => Object.hashAll([runtimeType,phase,const DeepCollectionEquality().hash(playerUnits),const DeepCollectionEquality().hash(enemyUnits),const DeepCollectionEquality().hash(timelinePreview),activeUnit,const DeepCollectionEquality().hash(animationQueue),const DeepCollectionEquality().hash(validTargets),const DeepCollectionEquality().hash(validSwapTargets),isSwapMode,outcome,errorMessage,bossUnit,avatarUnit,selectedSkillId,const DeepCollectionEquality().hash(availableSkills),skillPendingConfirmation,isSkipSelected,questImagePath,inspectedUnitId,const DeepCollectionEquality().hash(inspectedUnitSkills),inspectedSelectedSkillId,showStartCta,animationQueueStarted,const DeepCollectionEquality().hash(allBattleEvents),initialPlayerUnitCount,rewards,isAutoBattleEnabled]);

@override
String toString() {
  return 'BattleBlocState(phase: $phase, playerUnits: $playerUnits, enemyUnits: $enemyUnits, timelinePreview: $timelinePreview, activeUnit: $activeUnit, animationQueue: $animationQueue, validTargets: $validTargets, validSwapTargets: $validSwapTargets, isSwapMode: $isSwapMode, outcome: $outcome, errorMessage: $errorMessage, bossUnit: $bossUnit, avatarUnit: $avatarUnit, selectedSkillId: $selectedSkillId, availableSkills: $availableSkills, skillPendingConfirmation: $skillPendingConfirmation, isSkipSelected: $isSkipSelected, questImagePath: $questImagePath, inspectedUnitId: $inspectedUnitId, inspectedUnitSkills: $inspectedUnitSkills, inspectedSelectedSkillId: $inspectedSelectedSkillId, showStartCta: $showStartCta, animationQueueStarted: $animationQueueStarted, allBattleEvents: $allBattleEvents, initialPlayerUnitCount: $initialPlayerUnitCount, rewards: $rewards, isAutoBattleEnabled: $isAutoBattleEnabled)';
}


}

/// @nodoc
abstract mixin class $BattleBlocStateCopyWith<$Res>  {
  factory $BattleBlocStateCopyWith(BattleBlocState value, $Res Function(BattleBlocState) _then) = _$BattleBlocStateCopyWithImpl;
@useResult
$Res call({
 BattleBlocPhase phase, List<BattleUnit> playerUnits, List<BattleUnit> enemyUnits, List<TimelineEntry> timelinePreview, BattleUnit? activeUnit, List<BattleEvent> animationQueue, List<BattleUnit> validTargets, List<BattleUnit> validSwapTargets, bool isSwapMode, BattleOutcome? outcome, String? errorMessage, BattleUnit? bossUnit, BattleUnit? avatarUnit, String? selectedSkillId, List<SkillDefinition> availableSkills, bool skillPendingConfirmation, bool isSkipSelected, String? questImagePath, String? inspectedUnitId, List<SkillDefinition> inspectedUnitSkills, String? inspectedSelectedSkillId, bool showStartCta, bool animationQueueStarted, List<BattleEvent> allBattleEvents, int initialPlayerUnitCount, BattleRewards? rewards, bool isAutoBattleEnabled
});




}
/// @nodoc
class _$BattleBlocStateCopyWithImpl<$Res>
    implements $BattleBlocStateCopyWith<$Res> {
  _$BattleBlocStateCopyWithImpl(this._self, this._then);

  final BattleBlocState _self;
  final $Res Function(BattleBlocState) _then;

/// Create a copy of BattleBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? playerUnits = null,Object? enemyUnits = null,Object? timelinePreview = null,Object? activeUnit = freezed,Object? animationQueue = null,Object? validTargets = null,Object? validSwapTargets = null,Object? isSwapMode = null,Object? outcome = freezed,Object? errorMessage = freezed,Object? bossUnit = freezed,Object? avatarUnit = freezed,Object? selectedSkillId = freezed,Object? availableSkills = null,Object? skillPendingConfirmation = null,Object? isSkipSelected = null,Object? questImagePath = freezed,Object? inspectedUnitId = freezed,Object? inspectedUnitSkills = null,Object? inspectedSelectedSkillId = freezed,Object? showStartCta = null,Object? animationQueueStarted = null,Object? allBattleEvents = null,Object? initialPlayerUnitCount = null,Object? rewards = freezed,Object? isAutoBattleEnabled = null,}) {
  return _then(_self.copyWith(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as BattleBlocPhase,playerUnits: null == playerUnits ? _self.playerUnits : playerUnits // ignore: cast_nullable_to_non_nullable
as List<BattleUnit>,enemyUnits: null == enemyUnits ? _self.enemyUnits : enemyUnits // ignore: cast_nullable_to_non_nullable
as List<BattleUnit>,timelinePreview: null == timelinePreview ? _self.timelinePreview : timelinePreview // ignore: cast_nullable_to_non_nullable
as List<TimelineEntry>,activeUnit: freezed == activeUnit ? _self.activeUnit : activeUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,animationQueue: null == animationQueue ? _self.animationQueue : animationQueue // ignore: cast_nullable_to_non_nullable
as List<BattleEvent>,validTargets: null == validTargets ? _self.validTargets : validTargets // ignore: cast_nullable_to_non_nullable
as List<BattleUnit>,validSwapTargets: null == validSwapTargets ? _self.validSwapTargets : validSwapTargets // ignore: cast_nullable_to_non_nullable
as List<BattleUnit>,isSwapMode: null == isSwapMode ? _self.isSwapMode : isSwapMode // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BattleOutcome?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,bossUnit: freezed == bossUnit ? _self.bossUnit : bossUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,avatarUnit: freezed == avatarUnit ? _self.avatarUnit : avatarUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,selectedSkillId: freezed == selectedSkillId ? _self.selectedSkillId : selectedSkillId // ignore: cast_nullable_to_non_nullable
as String?,availableSkills: null == availableSkills ? _self.availableSkills : availableSkills // ignore: cast_nullable_to_non_nullable
as List<SkillDefinition>,skillPendingConfirmation: null == skillPendingConfirmation ? _self.skillPendingConfirmation : skillPendingConfirmation // ignore: cast_nullable_to_non_nullable
as bool,isSkipSelected: null == isSkipSelected ? _self.isSkipSelected : isSkipSelected // ignore: cast_nullable_to_non_nullable
as bool,questImagePath: freezed == questImagePath ? _self.questImagePath : questImagePath // ignore: cast_nullable_to_non_nullable
as String?,inspectedUnitId: freezed == inspectedUnitId ? _self.inspectedUnitId : inspectedUnitId // ignore: cast_nullable_to_non_nullable
as String?,inspectedUnitSkills: null == inspectedUnitSkills ? _self.inspectedUnitSkills : inspectedUnitSkills // ignore: cast_nullable_to_non_nullable
as List<SkillDefinition>,inspectedSelectedSkillId: freezed == inspectedSelectedSkillId ? _self.inspectedSelectedSkillId : inspectedSelectedSkillId // ignore: cast_nullable_to_non_nullable
as String?,showStartCta: null == showStartCta ? _self.showStartCta : showStartCta // ignore: cast_nullable_to_non_nullable
as bool,animationQueueStarted: null == animationQueueStarted ? _self.animationQueueStarted : animationQueueStarted // ignore: cast_nullable_to_non_nullable
as bool,allBattleEvents: null == allBattleEvents ? _self.allBattleEvents : allBattleEvents // ignore: cast_nullable_to_non_nullable
as List<BattleEvent>,initialPlayerUnitCount: null == initialPlayerUnitCount ? _self.initialPlayerUnitCount : initialPlayerUnitCount // ignore: cast_nullable_to_non_nullable
as int,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as BattleRewards?,isAutoBattleEnabled: null == isAutoBattleEnabled ? _self.isAutoBattleEnabled : isAutoBattleEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BattleBlocState].
extension BattleBlocStatePatterns on BattleBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BattleBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BattleBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BattleBlocState value)  $default,){
final _that = this;
switch (_that) {
case _BattleBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BattleBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _BattleBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BattleBlocPhase phase,  List<BattleUnit> playerUnits,  List<BattleUnit> enemyUnits,  List<TimelineEntry> timelinePreview,  BattleUnit? activeUnit,  List<BattleEvent> animationQueue,  List<BattleUnit> validTargets,  List<BattleUnit> validSwapTargets,  bool isSwapMode,  BattleOutcome? outcome,  String? errorMessage,  BattleUnit? bossUnit,  BattleUnit? avatarUnit,  String? selectedSkillId,  List<SkillDefinition> availableSkills,  bool skillPendingConfirmation,  bool isSkipSelected,  String? questImagePath,  String? inspectedUnitId,  List<SkillDefinition> inspectedUnitSkills,  String? inspectedSelectedSkillId,  bool showStartCta,  bool animationQueueStarted,  List<BattleEvent> allBattleEvents,  int initialPlayerUnitCount,  BattleRewards? rewards,  bool isAutoBattleEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BattleBlocState() when $default != null:
return $default(_that.phase,_that.playerUnits,_that.enemyUnits,_that.timelinePreview,_that.activeUnit,_that.animationQueue,_that.validTargets,_that.validSwapTargets,_that.isSwapMode,_that.outcome,_that.errorMessage,_that.bossUnit,_that.avatarUnit,_that.selectedSkillId,_that.availableSkills,_that.skillPendingConfirmation,_that.isSkipSelected,_that.questImagePath,_that.inspectedUnitId,_that.inspectedUnitSkills,_that.inspectedSelectedSkillId,_that.showStartCta,_that.animationQueueStarted,_that.allBattleEvents,_that.initialPlayerUnitCount,_that.rewards,_that.isAutoBattleEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BattleBlocPhase phase,  List<BattleUnit> playerUnits,  List<BattleUnit> enemyUnits,  List<TimelineEntry> timelinePreview,  BattleUnit? activeUnit,  List<BattleEvent> animationQueue,  List<BattleUnit> validTargets,  List<BattleUnit> validSwapTargets,  bool isSwapMode,  BattleOutcome? outcome,  String? errorMessage,  BattleUnit? bossUnit,  BattleUnit? avatarUnit,  String? selectedSkillId,  List<SkillDefinition> availableSkills,  bool skillPendingConfirmation,  bool isSkipSelected,  String? questImagePath,  String? inspectedUnitId,  List<SkillDefinition> inspectedUnitSkills,  String? inspectedSelectedSkillId,  bool showStartCta,  bool animationQueueStarted,  List<BattleEvent> allBattleEvents,  int initialPlayerUnitCount,  BattleRewards? rewards,  bool isAutoBattleEnabled)  $default,) {final _that = this;
switch (_that) {
case _BattleBlocState():
return $default(_that.phase,_that.playerUnits,_that.enemyUnits,_that.timelinePreview,_that.activeUnit,_that.animationQueue,_that.validTargets,_that.validSwapTargets,_that.isSwapMode,_that.outcome,_that.errorMessage,_that.bossUnit,_that.avatarUnit,_that.selectedSkillId,_that.availableSkills,_that.skillPendingConfirmation,_that.isSkipSelected,_that.questImagePath,_that.inspectedUnitId,_that.inspectedUnitSkills,_that.inspectedSelectedSkillId,_that.showStartCta,_that.animationQueueStarted,_that.allBattleEvents,_that.initialPlayerUnitCount,_that.rewards,_that.isAutoBattleEnabled);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BattleBlocPhase phase,  List<BattleUnit> playerUnits,  List<BattleUnit> enemyUnits,  List<TimelineEntry> timelinePreview,  BattleUnit? activeUnit,  List<BattleEvent> animationQueue,  List<BattleUnit> validTargets,  List<BattleUnit> validSwapTargets,  bool isSwapMode,  BattleOutcome? outcome,  String? errorMessage,  BattleUnit? bossUnit,  BattleUnit? avatarUnit,  String? selectedSkillId,  List<SkillDefinition> availableSkills,  bool skillPendingConfirmation,  bool isSkipSelected,  String? questImagePath,  String? inspectedUnitId,  List<SkillDefinition> inspectedUnitSkills,  String? inspectedSelectedSkillId,  bool showStartCta,  bool animationQueueStarted,  List<BattleEvent> allBattleEvents,  int initialPlayerUnitCount,  BattleRewards? rewards,  bool isAutoBattleEnabled)?  $default,) {final _that = this;
switch (_that) {
case _BattleBlocState() when $default != null:
return $default(_that.phase,_that.playerUnits,_that.enemyUnits,_that.timelinePreview,_that.activeUnit,_that.animationQueue,_that.validTargets,_that.validSwapTargets,_that.isSwapMode,_that.outcome,_that.errorMessage,_that.bossUnit,_that.avatarUnit,_that.selectedSkillId,_that.availableSkills,_that.skillPendingConfirmation,_that.isSkipSelected,_that.questImagePath,_that.inspectedUnitId,_that.inspectedUnitSkills,_that.inspectedSelectedSkillId,_that.showStartCta,_that.animationQueueStarted,_that.allBattleEvents,_that.initialPlayerUnitCount,_that.rewards,_that.isAutoBattleEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _BattleBlocState extends BattleBlocState {
  const _BattleBlocState({required this.phase, final  List<BattleUnit> playerUnits = const [], final  List<BattleUnit> enemyUnits = const [], final  List<TimelineEntry> timelinePreview = const [], this.activeUnit, final  List<BattleEvent> animationQueue = const [], final  List<BattleUnit> validTargets = const [], final  List<BattleUnit> validSwapTargets = const [], this.isSwapMode = false, this.outcome, this.errorMessage, this.bossUnit, this.avatarUnit, this.selectedSkillId = null, final  List<SkillDefinition> availableSkills = const [], this.skillPendingConfirmation = false, this.isSkipSelected = false, this.questImagePath, this.inspectedUnitId = null, final  List<SkillDefinition> inspectedUnitSkills = const [], this.inspectedSelectedSkillId = null, this.showStartCta = true, this.animationQueueStarted = false, final  List<BattleEvent> allBattleEvents = const [], this.initialPlayerUnitCount = 0, this.rewards, this.isAutoBattleEnabled = false}): _playerUnits = playerUnits,_enemyUnits = enemyUnits,_timelinePreview = timelinePreview,_animationQueue = animationQueue,_validTargets = validTargets,_validSwapTargets = validSwapTargets,_availableSkills = availableSkills,_inspectedUnitSkills = inspectedUnitSkills,_allBattleEvents = allBattleEvents,super._();
  

@override final  BattleBlocPhase phase;
 final  List<BattleUnit> _playerUnits;
@override@JsonKey() List<BattleUnit> get playerUnits {
  if (_playerUnits is EqualUnmodifiableListView) return _playerUnits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playerUnits);
}

 final  List<BattleUnit> _enemyUnits;
@override@JsonKey() List<BattleUnit> get enemyUnits {
  if (_enemyUnits is EqualUnmodifiableListView) return _enemyUnits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_enemyUnits);
}

 final  List<TimelineEntry> _timelinePreview;
@override@JsonKey() List<TimelineEntry> get timelinePreview {
  if (_timelinePreview is EqualUnmodifiableListView) return _timelinePreview;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timelinePreview);
}

@override final  BattleUnit? activeUnit;
 final  List<BattleEvent> _animationQueue;
@override@JsonKey() List<BattleEvent> get animationQueue {
  if (_animationQueue is EqualUnmodifiableListView) return _animationQueue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_animationQueue);
}

 final  List<BattleUnit> _validTargets;
@override@JsonKey() List<BattleUnit> get validTargets {
  if (_validTargets is EqualUnmodifiableListView) return _validTargets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_validTargets);
}

 final  List<BattleUnit> _validSwapTargets;
@override@JsonKey() List<BattleUnit> get validSwapTargets {
  if (_validSwapTargets is EqualUnmodifiableListView) return _validSwapTargets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_validSwapTargets);
}

@override@JsonKey() final  bool isSwapMode;
@override final  BattleOutcome? outcome;
@override final  String? errorMessage;
@override final  BattleUnit? bossUnit;
@override final  BattleUnit? avatarUnit;
@override@JsonKey() final  String? selectedSkillId;
 final  List<SkillDefinition> _availableSkills;
@override@JsonKey() List<SkillDefinition> get availableSkills {
  if (_availableSkills is EqualUnmodifiableListView) return _availableSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableSkills);
}

@override@JsonKey() final  bool skillPendingConfirmation;
@override@JsonKey() final  bool isSkipSelected;
@override final  String? questImagePath;
@override@JsonKey() final  String? inspectedUnitId;
 final  List<SkillDefinition> _inspectedUnitSkills;
@override@JsonKey() List<SkillDefinition> get inspectedUnitSkills {
  if (_inspectedUnitSkills is EqualUnmodifiableListView) return _inspectedUnitSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inspectedUnitSkills);
}

@override@JsonKey() final  String? inspectedSelectedSkillId;
@override@JsonKey() final  bool showStartCta;
@override@JsonKey() final  bool animationQueueStarted;
 final  List<BattleEvent> _allBattleEvents;
@override@JsonKey() List<BattleEvent> get allBattleEvents {
  if (_allBattleEvents is EqualUnmodifiableListView) return _allBattleEvents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allBattleEvents);
}

@override@JsonKey() final  int initialPlayerUnitCount;
@override final  BattleRewards? rewards;
@override@JsonKey() final  bool isAutoBattleEnabled;

/// Create a copy of BattleBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BattleBlocStateCopyWith<_BattleBlocState> get copyWith => __$BattleBlocStateCopyWithImpl<_BattleBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BattleBlocState&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other._playerUnits, _playerUnits)&&const DeepCollectionEquality().equals(other._enemyUnits, _enemyUnits)&&const DeepCollectionEquality().equals(other._timelinePreview, _timelinePreview)&&(identical(other.activeUnit, activeUnit) || other.activeUnit == activeUnit)&&const DeepCollectionEquality().equals(other._animationQueue, _animationQueue)&&const DeepCollectionEquality().equals(other._validTargets, _validTargets)&&const DeepCollectionEquality().equals(other._validSwapTargets, _validSwapTargets)&&(identical(other.isSwapMode, isSwapMode) || other.isSwapMode == isSwapMode)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.bossUnit, bossUnit) || other.bossUnit == bossUnit)&&(identical(other.avatarUnit, avatarUnit) || other.avatarUnit == avatarUnit)&&(identical(other.selectedSkillId, selectedSkillId) || other.selectedSkillId == selectedSkillId)&&const DeepCollectionEquality().equals(other._availableSkills, _availableSkills)&&(identical(other.skillPendingConfirmation, skillPendingConfirmation) || other.skillPendingConfirmation == skillPendingConfirmation)&&(identical(other.isSkipSelected, isSkipSelected) || other.isSkipSelected == isSkipSelected)&&(identical(other.questImagePath, questImagePath) || other.questImagePath == questImagePath)&&(identical(other.inspectedUnitId, inspectedUnitId) || other.inspectedUnitId == inspectedUnitId)&&const DeepCollectionEquality().equals(other._inspectedUnitSkills, _inspectedUnitSkills)&&(identical(other.inspectedSelectedSkillId, inspectedSelectedSkillId) || other.inspectedSelectedSkillId == inspectedSelectedSkillId)&&(identical(other.showStartCta, showStartCta) || other.showStartCta == showStartCta)&&(identical(other.animationQueueStarted, animationQueueStarted) || other.animationQueueStarted == animationQueueStarted)&&const DeepCollectionEquality().equals(other._allBattleEvents, _allBattleEvents)&&(identical(other.initialPlayerUnitCount, initialPlayerUnitCount) || other.initialPlayerUnitCount == initialPlayerUnitCount)&&(identical(other.rewards, rewards) || other.rewards == rewards)&&(identical(other.isAutoBattleEnabled, isAutoBattleEnabled) || other.isAutoBattleEnabled == isAutoBattleEnabled));
}


@override
int get hashCode => Object.hashAll([runtimeType,phase,const DeepCollectionEquality().hash(_playerUnits),const DeepCollectionEquality().hash(_enemyUnits),const DeepCollectionEquality().hash(_timelinePreview),activeUnit,const DeepCollectionEquality().hash(_animationQueue),const DeepCollectionEquality().hash(_validTargets),const DeepCollectionEquality().hash(_validSwapTargets),isSwapMode,outcome,errorMessage,bossUnit,avatarUnit,selectedSkillId,const DeepCollectionEquality().hash(_availableSkills),skillPendingConfirmation,isSkipSelected,questImagePath,inspectedUnitId,const DeepCollectionEquality().hash(_inspectedUnitSkills),inspectedSelectedSkillId,showStartCta,animationQueueStarted,const DeepCollectionEquality().hash(_allBattleEvents),initialPlayerUnitCount,rewards,isAutoBattleEnabled]);

@override
String toString() {
  return 'BattleBlocState(phase: $phase, playerUnits: $playerUnits, enemyUnits: $enemyUnits, timelinePreview: $timelinePreview, activeUnit: $activeUnit, animationQueue: $animationQueue, validTargets: $validTargets, validSwapTargets: $validSwapTargets, isSwapMode: $isSwapMode, outcome: $outcome, errorMessage: $errorMessage, bossUnit: $bossUnit, avatarUnit: $avatarUnit, selectedSkillId: $selectedSkillId, availableSkills: $availableSkills, skillPendingConfirmation: $skillPendingConfirmation, isSkipSelected: $isSkipSelected, questImagePath: $questImagePath, inspectedUnitId: $inspectedUnitId, inspectedUnitSkills: $inspectedUnitSkills, inspectedSelectedSkillId: $inspectedSelectedSkillId, showStartCta: $showStartCta, animationQueueStarted: $animationQueueStarted, allBattleEvents: $allBattleEvents, initialPlayerUnitCount: $initialPlayerUnitCount, rewards: $rewards, isAutoBattleEnabled: $isAutoBattleEnabled)';
}


}

/// @nodoc
abstract mixin class _$BattleBlocStateCopyWith<$Res> implements $BattleBlocStateCopyWith<$Res> {
  factory _$BattleBlocStateCopyWith(_BattleBlocState value, $Res Function(_BattleBlocState) _then) = __$BattleBlocStateCopyWithImpl;
@override @useResult
$Res call({
 BattleBlocPhase phase, List<BattleUnit> playerUnits, List<BattleUnit> enemyUnits, List<TimelineEntry> timelinePreview, BattleUnit? activeUnit, List<BattleEvent> animationQueue, List<BattleUnit> validTargets, List<BattleUnit> validSwapTargets, bool isSwapMode, BattleOutcome? outcome, String? errorMessage, BattleUnit? bossUnit, BattleUnit? avatarUnit, String? selectedSkillId, List<SkillDefinition> availableSkills, bool skillPendingConfirmation, bool isSkipSelected, String? questImagePath, String? inspectedUnitId, List<SkillDefinition> inspectedUnitSkills, String? inspectedSelectedSkillId, bool showStartCta, bool animationQueueStarted, List<BattleEvent> allBattleEvents, int initialPlayerUnitCount, BattleRewards? rewards, bool isAutoBattleEnabled
});




}
/// @nodoc
class __$BattleBlocStateCopyWithImpl<$Res>
    implements _$BattleBlocStateCopyWith<$Res> {
  __$BattleBlocStateCopyWithImpl(this._self, this._then);

  final _BattleBlocState _self;
  final $Res Function(_BattleBlocState) _then;

/// Create a copy of BattleBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? playerUnits = null,Object? enemyUnits = null,Object? timelinePreview = null,Object? activeUnit = freezed,Object? animationQueue = null,Object? validTargets = null,Object? validSwapTargets = null,Object? isSwapMode = null,Object? outcome = freezed,Object? errorMessage = freezed,Object? bossUnit = freezed,Object? avatarUnit = freezed,Object? selectedSkillId = freezed,Object? availableSkills = null,Object? skillPendingConfirmation = null,Object? isSkipSelected = null,Object? questImagePath = freezed,Object? inspectedUnitId = freezed,Object? inspectedUnitSkills = null,Object? inspectedSelectedSkillId = freezed,Object? showStartCta = null,Object? animationQueueStarted = null,Object? allBattleEvents = null,Object? initialPlayerUnitCount = null,Object? rewards = freezed,Object? isAutoBattleEnabled = null,}) {
  return _then(_BattleBlocState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as BattleBlocPhase,playerUnits: null == playerUnits ? _self._playerUnits : playerUnits // ignore: cast_nullable_to_non_nullable
as List<BattleUnit>,enemyUnits: null == enemyUnits ? _self._enemyUnits : enemyUnits // ignore: cast_nullable_to_non_nullable
as List<BattleUnit>,timelinePreview: null == timelinePreview ? _self._timelinePreview : timelinePreview // ignore: cast_nullable_to_non_nullable
as List<TimelineEntry>,activeUnit: freezed == activeUnit ? _self.activeUnit : activeUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,animationQueue: null == animationQueue ? _self._animationQueue : animationQueue // ignore: cast_nullable_to_non_nullable
as List<BattleEvent>,validTargets: null == validTargets ? _self._validTargets : validTargets // ignore: cast_nullable_to_non_nullable
as List<BattleUnit>,validSwapTargets: null == validSwapTargets ? _self._validSwapTargets : validSwapTargets // ignore: cast_nullable_to_non_nullable
as List<BattleUnit>,isSwapMode: null == isSwapMode ? _self.isSwapMode : isSwapMode // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BattleOutcome?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,bossUnit: freezed == bossUnit ? _self.bossUnit : bossUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,avatarUnit: freezed == avatarUnit ? _self.avatarUnit : avatarUnit // ignore: cast_nullable_to_non_nullable
as BattleUnit?,selectedSkillId: freezed == selectedSkillId ? _self.selectedSkillId : selectedSkillId // ignore: cast_nullable_to_non_nullable
as String?,availableSkills: null == availableSkills ? _self._availableSkills : availableSkills // ignore: cast_nullable_to_non_nullable
as List<SkillDefinition>,skillPendingConfirmation: null == skillPendingConfirmation ? _self.skillPendingConfirmation : skillPendingConfirmation // ignore: cast_nullable_to_non_nullable
as bool,isSkipSelected: null == isSkipSelected ? _self.isSkipSelected : isSkipSelected // ignore: cast_nullable_to_non_nullable
as bool,questImagePath: freezed == questImagePath ? _self.questImagePath : questImagePath // ignore: cast_nullable_to_non_nullable
as String?,inspectedUnitId: freezed == inspectedUnitId ? _self.inspectedUnitId : inspectedUnitId // ignore: cast_nullable_to_non_nullable
as String?,inspectedUnitSkills: null == inspectedUnitSkills ? _self._inspectedUnitSkills : inspectedUnitSkills // ignore: cast_nullable_to_non_nullable
as List<SkillDefinition>,inspectedSelectedSkillId: freezed == inspectedSelectedSkillId ? _self.inspectedSelectedSkillId : inspectedSelectedSkillId // ignore: cast_nullable_to_non_nullable
as String?,showStartCta: null == showStartCta ? _self.showStartCta : showStartCta // ignore: cast_nullable_to_non_nullable
as bool,animationQueueStarted: null == animationQueueStarted ? _self.animationQueueStarted : animationQueueStarted // ignore: cast_nullable_to_non_nullable
as bool,allBattleEvents: null == allBattleEvents ? _self._allBattleEvents : allBattleEvents // ignore: cast_nullable_to_non_nullable
as List<BattleEvent>,initialPlayerUnitCount: null == initialPlayerUnitCount ? _self.initialPlayerUnitCount : initialPlayerUnitCount // ignore: cast_nullable_to_non_nullable
as int,rewards: freezed == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as BattleRewards?,isAutoBattleEnabled: null == isAutoBattleEnabled ? _self.isAutoBattleEnabled : isAutoBattleEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
