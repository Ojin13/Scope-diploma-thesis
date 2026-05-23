// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'adventure_quest.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdventureQuest {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; String get templateId; String get journeyImagePath; AdventureQuestTier get tier; int get maxSoldiers; bool get hasSoldierPhase; int get timerMinutes; int get goldReward; bool get isCompleted; bool get isVictory; bool get isDefeated; bool get isDeleted; DateTime get revealAt; int? get avatarLevelAtActivation; DateTime? get timerEndTime;
/// Create a copy of AdventureQuest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdventureQuestCopyWith<AdventureQuest> get copyWith => _$AdventureQuestCopyWithImpl<AdventureQuest>(this as AdventureQuest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdventureQuest&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.journeyImagePath, journeyImagePath) || other.journeyImagePath == journeyImagePath)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.maxSoldiers, maxSoldiers) || other.maxSoldiers == maxSoldiers)&&(identical(other.hasSoldierPhase, hasSoldierPhase) || other.hasSoldierPhase == hasSoldierPhase)&&(identical(other.timerMinutes, timerMinutes) || other.timerMinutes == timerMinutes)&&(identical(other.goldReward, goldReward) || other.goldReward == goldReward)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.isDefeated, isDefeated) || other.isDefeated == isDefeated)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.revealAt, revealAt) || other.revealAt == revealAt)&&(identical(other.avatarLevelAtActivation, avatarLevelAtActivation) || other.avatarLevelAtActivation == avatarLevelAtActivation)&&(identical(other.timerEndTime, timerEndTime) || other.timerEndTime == timerEndTime));
}


@override
int get hashCode => Object.hashAll([runtimeType,createdAt,updatedAtUtc,id,name,description,templateId,journeyImagePath,tier,maxSoldiers,hasSoldierPhase,timerMinutes,goldReward,isCompleted,isVictory,isDefeated,isDeleted,revealAt,avatarLevelAtActivation,timerEndTime]);

@override
String toString() {
  return 'AdventureQuest(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, templateId: $templateId, journeyImagePath: $journeyImagePath, tier: $tier, maxSoldiers: $maxSoldiers, hasSoldierPhase: $hasSoldierPhase, timerMinutes: $timerMinutes, goldReward: $goldReward, isCompleted: $isCompleted, isVictory: $isVictory, isDefeated: $isDefeated, isDeleted: $isDeleted, revealAt: $revealAt, avatarLevelAtActivation: $avatarLevelAtActivation, timerEndTime: $timerEndTime)';
}


}

/// @nodoc
abstract mixin class $AdventureQuestCopyWith<$Res>  {
  factory $AdventureQuestCopyWith(AdventureQuest value, $Res Function(AdventureQuest) _then) = _$AdventureQuestCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String templateId, String journeyImagePath, AdventureQuestTier tier, int maxSoldiers, bool hasSoldierPhase, int timerMinutes, int goldReward, bool isCompleted, bool isVictory, bool isDefeated, bool isDeleted, DateTime revealAt, int? avatarLevelAtActivation, DateTime? timerEndTime, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$AdventureQuestCopyWithImpl<$Res>
    implements $AdventureQuestCopyWith<$Res> {
  _$AdventureQuestCopyWithImpl(this._self, this._then);

  final AdventureQuest _self;
  final $Res Function(AdventureQuest) _then;

/// Create a copy of AdventureQuest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? templateId = null,Object? journeyImagePath = null,Object? tier = null,Object? maxSoldiers = null,Object? hasSoldierPhase = null,Object? timerMinutes = null,Object? goldReward = null,Object? isCompleted = null,Object? isVictory = null,Object? isDefeated = null,Object? isDeleted = null,Object? revealAt = null,Object? avatarLevelAtActivation = freezed,Object? timerEndTime = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,journeyImagePath: null == journeyImagePath ? _self.journeyImagePath : journeyImagePath // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as AdventureQuestTier,maxSoldiers: null == maxSoldiers ? _self.maxSoldiers : maxSoldiers // ignore: cast_nullable_to_non_nullable
as int,hasSoldierPhase: null == hasSoldierPhase ? _self.hasSoldierPhase : hasSoldierPhase // ignore: cast_nullable_to_non_nullable
as bool,timerMinutes: null == timerMinutes ? _self.timerMinutes : timerMinutes // ignore: cast_nullable_to_non_nullable
as int,goldReward: null == goldReward ? _self.goldReward : goldReward // ignore: cast_nullable_to_non_nullable
as int,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,isDefeated: null == isDefeated ? _self.isDefeated : isDefeated // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,revealAt: null == revealAt ? _self.revealAt : revealAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarLevelAtActivation: freezed == avatarLevelAtActivation ? _self.avatarLevelAtActivation : avatarLevelAtActivation // ignore: cast_nullable_to_non_nullable
as int?,timerEndTime: freezed == timerEndTime ? _self.timerEndTime : timerEndTime // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdventureQuest].
extension AdventureQuestPatterns on AdventureQuest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdventureQuest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdventureQuest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdventureQuest value)  $default,){
final _that = this;
switch (_that) {
case _AdventureQuest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdventureQuest value)?  $default,){
final _that = this;
switch (_that) {
case _AdventureQuest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String templateId,  String journeyImagePath,  AdventureQuestTier tier,  int maxSoldiers,  bool hasSoldierPhase,  int timerMinutes,  int goldReward,  bool isCompleted,  bool isVictory,  bool isDefeated,  bool isDeleted,  DateTime revealAt,  int? avatarLevelAtActivation,  DateTime? timerEndTime,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdventureQuest() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.templateId,_that.journeyImagePath,_that.tier,_that.maxSoldiers,_that.hasSoldierPhase,_that.timerMinutes,_that.goldReward,_that.isCompleted,_that.isVictory,_that.isDefeated,_that.isDeleted,_that.revealAt,_that.avatarLevelAtActivation,_that.timerEndTime,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String templateId,  String journeyImagePath,  AdventureQuestTier tier,  int maxSoldiers,  bool hasSoldierPhase,  int timerMinutes,  int goldReward,  bool isCompleted,  bool isVictory,  bool isDefeated,  bool isDeleted,  DateTime revealAt,  int? avatarLevelAtActivation,  DateTime? timerEndTime,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _AdventureQuest():
return $default(_that.id,_that.name,_that.description,_that.templateId,_that.journeyImagePath,_that.tier,_that.maxSoldiers,_that.hasSoldierPhase,_that.timerMinutes,_that.goldReward,_that.isCompleted,_that.isVictory,_that.isDefeated,_that.isDeleted,_that.revealAt,_that.avatarLevelAtActivation,_that.timerEndTime,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String templateId,  String journeyImagePath,  AdventureQuestTier tier,  int maxSoldiers,  bool hasSoldierPhase,  int timerMinutes,  int goldReward,  bool isCompleted,  bool isVictory,  bool isDefeated,  bool isDeleted,  DateTime revealAt,  int? avatarLevelAtActivation,  DateTime? timerEndTime,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _AdventureQuest() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.templateId,_that.journeyImagePath,_that.tier,_that.maxSoldiers,_that.hasSoldierPhase,_that.timerMinutes,_that.goldReward,_that.isCompleted,_that.isVictory,_that.isDefeated,_that.isDeleted,_that.revealAt,_that.avatarLevelAtActivation,_that.timerEndTime,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _AdventureQuest extends AdventureQuest {
   _AdventureQuest({required this.id, required this.name, required this.description, required this.templateId, required this.journeyImagePath, required this.tier, required this.maxSoldiers, required this.hasSoldierPhase, required this.timerMinutes, required this.goldReward, required this.isCompleted, required this.isVictory, required this.isDefeated, required this.isDeleted, required this.revealAt, this.avatarLevelAtActivation, this.timerEndTime, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String templateId;
@override final  String journeyImagePath;
@override final  AdventureQuestTier tier;
@override final  int maxSoldiers;
@override final  bool hasSoldierPhase;
@override final  int timerMinutes;
@override final  int goldReward;
@override final  bool isCompleted;
@override final  bool isVictory;
@override final  bool isDefeated;
@override final  bool isDeleted;
@override final  DateTime revealAt;
@override final  int? avatarLevelAtActivation;
@override final  DateTime? timerEndTime;

/// Create a copy of AdventureQuest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdventureQuestCopyWith<_AdventureQuest> get copyWith => __$AdventureQuestCopyWithImpl<_AdventureQuest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdventureQuest&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.journeyImagePath, journeyImagePath) || other.journeyImagePath == journeyImagePath)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.maxSoldiers, maxSoldiers) || other.maxSoldiers == maxSoldiers)&&(identical(other.hasSoldierPhase, hasSoldierPhase) || other.hasSoldierPhase == hasSoldierPhase)&&(identical(other.timerMinutes, timerMinutes) || other.timerMinutes == timerMinutes)&&(identical(other.goldReward, goldReward) || other.goldReward == goldReward)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.isDefeated, isDefeated) || other.isDefeated == isDefeated)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.revealAt, revealAt) || other.revealAt == revealAt)&&(identical(other.avatarLevelAtActivation, avatarLevelAtActivation) || other.avatarLevelAtActivation == avatarLevelAtActivation)&&(identical(other.timerEndTime, timerEndTime) || other.timerEndTime == timerEndTime)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,templateId,journeyImagePath,tier,maxSoldiers,hasSoldierPhase,timerMinutes,goldReward,isCompleted,isVictory,isDefeated,isDeleted,revealAt,avatarLevelAtActivation,timerEndTime,createdAt,updatedAtUtc]);

@override
String toString() {
  return 'AdventureQuest(id: $id, name: $name, description: $description, templateId: $templateId, journeyImagePath: $journeyImagePath, tier: $tier, maxSoldiers: $maxSoldiers, hasSoldierPhase: $hasSoldierPhase, timerMinutes: $timerMinutes, goldReward: $goldReward, isCompleted: $isCompleted, isVictory: $isVictory, isDefeated: $isDefeated, isDeleted: $isDeleted, revealAt: $revealAt, avatarLevelAtActivation: $avatarLevelAtActivation, timerEndTime: $timerEndTime, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$AdventureQuestCopyWith<$Res> implements $AdventureQuestCopyWith<$Res> {
  factory _$AdventureQuestCopyWith(_AdventureQuest value, $Res Function(_AdventureQuest) _then) = __$AdventureQuestCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String templateId, String journeyImagePath, AdventureQuestTier tier, int maxSoldiers, bool hasSoldierPhase, int timerMinutes, int goldReward, bool isCompleted, bool isVictory, bool isDefeated, bool isDeleted, DateTime revealAt, int? avatarLevelAtActivation, DateTime? timerEndTime, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$AdventureQuestCopyWithImpl<$Res>
    implements _$AdventureQuestCopyWith<$Res> {
  __$AdventureQuestCopyWithImpl(this._self, this._then);

  final _AdventureQuest _self;
  final $Res Function(_AdventureQuest) _then;

/// Create a copy of AdventureQuest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? templateId = null,Object? journeyImagePath = null,Object? tier = null,Object? maxSoldiers = null,Object? hasSoldierPhase = null,Object? timerMinutes = null,Object? goldReward = null,Object? isCompleted = null,Object? isVictory = null,Object? isDefeated = null,Object? isDeleted = null,Object? revealAt = null,Object? avatarLevelAtActivation = freezed,Object? timerEndTime = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_AdventureQuest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,journeyImagePath: null == journeyImagePath ? _self.journeyImagePath : journeyImagePath // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as AdventureQuestTier,maxSoldiers: null == maxSoldiers ? _self.maxSoldiers : maxSoldiers // ignore: cast_nullable_to_non_nullable
as int,hasSoldierPhase: null == hasSoldierPhase ? _self.hasSoldierPhase : hasSoldierPhase // ignore: cast_nullable_to_non_nullable
as bool,timerMinutes: null == timerMinutes ? _self.timerMinutes : timerMinutes // ignore: cast_nullable_to_non_nullable
as int,goldReward: null == goldReward ? _self.goldReward : goldReward // ignore: cast_nullable_to_non_nullable
as int,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,isDefeated: null == isDefeated ? _self.isDefeated : isDefeated // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,revealAt: null == revealAt ? _self.revealAt : revealAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarLevelAtActivation: freezed == avatarLevelAtActivation ? _self.avatarLevelAtActivation : avatarLevelAtActivation // ignore: cast_nullable_to_non_nullable
as int?,timerEndTime: freezed == timerEndTime ? _self.timerEndTime : timerEndTime // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
