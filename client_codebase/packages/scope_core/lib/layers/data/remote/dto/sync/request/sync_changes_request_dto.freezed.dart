// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_changes_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncChangesRequestDto {

 DateTime get lastSyncTime;// Device's copy of the server's last-known ResetAt in UTC. Null
// means "never reset, as far as this device knows." Backend 409s
// RESET_REQUIRED if its ResetAt is ahead of this (or null here but
// set server-side). Kept separate from lastSyncTime so the cursor
// can be reset to epoch for a full resync without tripping reset.
 DateTime? get clientResetAtUtc; List<TaskDto> get tasksForSync; List<TimePeriodDto> get timePeriodsForSync;// Premade habits are intentionally not uploaded here - they're
// receive-only and authored via the publish/update/archive endpoints.
 List<HabitUnitDto> get habitUnitsForSync; List<HabitDto> get habitsForSync; List<HabitIntervalDto> get habitIntervalsForSync; List<HabitCompletionLogDto> get habitCompletionLogsForSync; List<HabitCompletionProjectionDto> get habitCompletionProjectionsForSync; List<SoldierDto> get soldiersForSync; List<JournalEntryDto> get journalEntriesForSync; List<GoalDto> get goalsForSync; List<ProjectDto> get projectsForSync; List<ChecklistItemDto> get checklistItemsForSync; List<GoalHabitConnectorDto> get goalHabitConnectorsForSync; List<TaskGoalConnectorDto> get taskGoalConnectorsForSync; List<InfocardDto> get infocardsForSync; List<UserAchievementDto> get userAchievementsForSync; List<ItemInstanceDto> get itemInstancesForSync; List<InventoryEntryDto> get inventoryEntriesForSync; List<EquippedItemDto> get equippedItemsForSync; List<DailyShopItemDto> get dailyShopItemsForSync; List<WishlistItemDto> get wishlistItemsForSync; List<AdventureQuestDto> get adventureQuestsForSync; List<AdventureQuestMonsterDto> get adventureQuestMonstersForSync; List<ArenaFightDto> get arenaFightsForSync; List<DungeonFightDto> get dungeonFightsForSync;
/// Create a copy of SyncChangesRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncChangesRequestDtoCopyWith<SyncChangesRequestDto> get copyWith => _$SyncChangesRequestDtoCopyWithImpl<SyncChangesRequestDto>(this as SyncChangesRequestDto, _$identity);

  /// Serializes this SyncChangesRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncChangesRequestDto&&(identical(other.lastSyncTime, lastSyncTime) || other.lastSyncTime == lastSyncTime)&&(identical(other.clientResetAtUtc, clientResetAtUtc) || other.clientResetAtUtc == clientResetAtUtc)&&const DeepCollectionEquality().equals(other.tasksForSync, tasksForSync)&&const DeepCollectionEquality().equals(other.timePeriodsForSync, timePeriodsForSync)&&const DeepCollectionEquality().equals(other.habitUnitsForSync, habitUnitsForSync)&&const DeepCollectionEquality().equals(other.habitsForSync, habitsForSync)&&const DeepCollectionEquality().equals(other.habitIntervalsForSync, habitIntervalsForSync)&&const DeepCollectionEquality().equals(other.habitCompletionLogsForSync, habitCompletionLogsForSync)&&const DeepCollectionEquality().equals(other.habitCompletionProjectionsForSync, habitCompletionProjectionsForSync)&&const DeepCollectionEquality().equals(other.soldiersForSync, soldiersForSync)&&const DeepCollectionEquality().equals(other.journalEntriesForSync, journalEntriesForSync)&&const DeepCollectionEquality().equals(other.goalsForSync, goalsForSync)&&const DeepCollectionEquality().equals(other.projectsForSync, projectsForSync)&&const DeepCollectionEquality().equals(other.checklistItemsForSync, checklistItemsForSync)&&const DeepCollectionEquality().equals(other.goalHabitConnectorsForSync, goalHabitConnectorsForSync)&&const DeepCollectionEquality().equals(other.taskGoalConnectorsForSync, taskGoalConnectorsForSync)&&const DeepCollectionEquality().equals(other.infocardsForSync, infocardsForSync)&&const DeepCollectionEquality().equals(other.userAchievementsForSync, userAchievementsForSync)&&const DeepCollectionEquality().equals(other.itemInstancesForSync, itemInstancesForSync)&&const DeepCollectionEquality().equals(other.inventoryEntriesForSync, inventoryEntriesForSync)&&const DeepCollectionEquality().equals(other.equippedItemsForSync, equippedItemsForSync)&&const DeepCollectionEquality().equals(other.dailyShopItemsForSync, dailyShopItemsForSync)&&const DeepCollectionEquality().equals(other.wishlistItemsForSync, wishlistItemsForSync)&&const DeepCollectionEquality().equals(other.adventureQuestsForSync, adventureQuestsForSync)&&const DeepCollectionEquality().equals(other.adventureQuestMonstersForSync, adventureQuestMonstersForSync)&&const DeepCollectionEquality().equals(other.arenaFightsForSync, arenaFightsForSync)&&const DeepCollectionEquality().equals(other.dungeonFightsForSync, dungeonFightsForSync));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,lastSyncTime,clientResetAtUtc,const DeepCollectionEquality().hash(tasksForSync),const DeepCollectionEquality().hash(timePeriodsForSync),const DeepCollectionEquality().hash(habitUnitsForSync),const DeepCollectionEquality().hash(habitsForSync),const DeepCollectionEquality().hash(habitIntervalsForSync),const DeepCollectionEquality().hash(habitCompletionLogsForSync),const DeepCollectionEquality().hash(habitCompletionProjectionsForSync),const DeepCollectionEquality().hash(soldiersForSync),const DeepCollectionEquality().hash(journalEntriesForSync),const DeepCollectionEquality().hash(goalsForSync),const DeepCollectionEquality().hash(projectsForSync),const DeepCollectionEquality().hash(checklistItemsForSync),const DeepCollectionEquality().hash(goalHabitConnectorsForSync),const DeepCollectionEquality().hash(taskGoalConnectorsForSync),const DeepCollectionEquality().hash(infocardsForSync),const DeepCollectionEquality().hash(userAchievementsForSync),const DeepCollectionEquality().hash(itemInstancesForSync),const DeepCollectionEquality().hash(inventoryEntriesForSync),const DeepCollectionEquality().hash(equippedItemsForSync),const DeepCollectionEquality().hash(dailyShopItemsForSync),const DeepCollectionEquality().hash(wishlistItemsForSync),const DeepCollectionEquality().hash(adventureQuestsForSync),const DeepCollectionEquality().hash(adventureQuestMonstersForSync),const DeepCollectionEquality().hash(arenaFightsForSync),const DeepCollectionEquality().hash(dungeonFightsForSync)]);

@override
String toString() {
  return 'SyncChangesRequestDto(lastSyncTime: $lastSyncTime, clientResetAtUtc: $clientResetAtUtc, tasksForSync: $tasksForSync, timePeriodsForSync: $timePeriodsForSync, habitUnitsForSync: $habitUnitsForSync, habitsForSync: $habitsForSync, habitIntervalsForSync: $habitIntervalsForSync, habitCompletionLogsForSync: $habitCompletionLogsForSync, habitCompletionProjectionsForSync: $habitCompletionProjectionsForSync, soldiersForSync: $soldiersForSync, journalEntriesForSync: $journalEntriesForSync, goalsForSync: $goalsForSync, projectsForSync: $projectsForSync, checklistItemsForSync: $checklistItemsForSync, goalHabitConnectorsForSync: $goalHabitConnectorsForSync, taskGoalConnectorsForSync: $taskGoalConnectorsForSync, infocardsForSync: $infocardsForSync, userAchievementsForSync: $userAchievementsForSync, itemInstancesForSync: $itemInstancesForSync, inventoryEntriesForSync: $inventoryEntriesForSync, equippedItemsForSync: $equippedItemsForSync, dailyShopItemsForSync: $dailyShopItemsForSync, wishlistItemsForSync: $wishlistItemsForSync, adventureQuestsForSync: $adventureQuestsForSync, adventureQuestMonstersForSync: $adventureQuestMonstersForSync, arenaFightsForSync: $arenaFightsForSync, dungeonFightsForSync: $dungeonFightsForSync)';
}


}

/// @nodoc
abstract mixin class $SyncChangesRequestDtoCopyWith<$Res>  {
  factory $SyncChangesRequestDtoCopyWith(SyncChangesRequestDto value, $Res Function(SyncChangesRequestDto) _then) = _$SyncChangesRequestDtoCopyWithImpl;
@useResult
$Res call({
 DateTime lastSyncTime, DateTime? clientResetAtUtc, List<TaskDto> tasksForSync, List<TimePeriodDto> timePeriodsForSync, List<HabitUnitDto> habitUnitsForSync, List<HabitDto> habitsForSync, List<HabitIntervalDto> habitIntervalsForSync, List<HabitCompletionLogDto> habitCompletionLogsForSync, List<HabitCompletionProjectionDto> habitCompletionProjectionsForSync, List<SoldierDto> soldiersForSync, List<JournalEntryDto> journalEntriesForSync, List<GoalDto> goalsForSync, List<ProjectDto> projectsForSync, List<ChecklistItemDto> checklistItemsForSync, List<GoalHabitConnectorDto> goalHabitConnectorsForSync, List<TaskGoalConnectorDto> taskGoalConnectorsForSync, List<InfocardDto> infocardsForSync, List<UserAchievementDto> userAchievementsForSync, List<ItemInstanceDto> itemInstancesForSync, List<InventoryEntryDto> inventoryEntriesForSync, List<EquippedItemDto> equippedItemsForSync, List<DailyShopItemDto> dailyShopItemsForSync, List<WishlistItemDto> wishlistItemsForSync, List<AdventureQuestDto> adventureQuestsForSync, List<AdventureQuestMonsterDto> adventureQuestMonstersForSync, List<ArenaFightDto> arenaFightsForSync, List<DungeonFightDto> dungeonFightsForSync
});




}
/// @nodoc
class _$SyncChangesRequestDtoCopyWithImpl<$Res>
    implements $SyncChangesRequestDtoCopyWith<$Res> {
  _$SyncChangesRequestDtoCopyWithImpl(this._self, this._then);

  final SyncChangesRequestDto _self;
  final $Res Function(SyncChangesRequestDto) _then;

/// Create a copy of SyncChangesRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lastSyncTime = null,Object? clientResetAtUtc = freezed,Object? tasksForSync = null,Object? timePeriodsForSync = null,Object? habitUnitsForSync = null,Object? habitsForSync = null,Object? habitIntervalsForSync = null,Object? habitCompletionLogsForSync = null,Object? habitCompletionProjectionsForSync = null,Object? soldiersForSync = null,Object? journalEntriesForSync = null,Object? goalsForSync = null,Object? projectsForSync = null,Object? checklistItemsForSync = null,Object? goalHabitConnectorsForSync = null,Object? taskGoalConnectorsForSync = null,Object? infocardsForSync = null,Object? userAchievementsForSync = null,Object? itemInstancesForSync = null,Object? inventoryEntriesForSync = null,Object? equippedItemsForSync = null,Object? dailyShopItemsForSync = null,Object? wishlistItemsForSync = null,Object? adventureQuestsForSync = null,Object? adventureQuestMonstersForSync = null,Object? arenaFightsForSync = null,Object? dungeonFightsForSync = null,}) {
  return _then(_self.copyWith(
lastSyncTime: null == lastSyncTime ? _self.lastSyncTime : lastSyncTime // ignore: cast_nullable_to_non_nullable
as DateTime,clientResetAtUtc: freezed == clientResetAtUtc ? _self.clientResetAtUtc : clientResetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,tasksForSync: null == tasksForSync ? _self.tasksForSync : tasksForSync // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,timePeriodsForSync: null == timePeriodsForSync ? _self.timePeriodsForSync : timePeriodsForSync // ignore: cast_nullable_to_non_nullable
as List<TimePeriodDto>,habitUnitsForSync: null == habitUnitsForSync ? _self.habitUnitsForSync : habitUnitsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitUnitDto>,habitsForSync: null == habitsForSync ? _self.habitsForSync : habitsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitDto>,habitIntervalsForSync: null == habitIntervalsForSync ? _self.habitIntervalsForSync : habitIntervalsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitIntervalDto>,habitCompletionLogsForSync: null == habitCompletionLogsForSync ? _self.habitCompletionLogsForSync : habitCompletionLogsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionLogDto>,habitCompletionProjectionsForSync: null == habitCompletionProjectionsForSync ? _self.habitCompletionProjectionsForSync : habitCompletionProjectionsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionProjectionDto>,soldiersForSync: null == soldiersForSync ? _self.soldiersForSync : soldiersForSync // ignore: cast_nullable_to_non_nullable
as List<SoldierDto>,journalEntriesForSync: null == journalEntriesForSync ? _self.journalEntriesForSync : journalEntriesForSync // ignore: cast_nullable_to_non_nullable
as List<JournalEntryDto>,goalsForSync: null == goalsForSync ? _self.goalsForSync : goalsForSync // ignore: cast_nullable_to_non_nullable
as List<GoalDto>,projectsForSync: null == projectsForSync ? _self.projectsForSync : projectsForSync // ignore: cast_nullable_to_non_nullable
as List<ProjectDto>,checklistItemsForSync: null == checklistItemsForSync ? _self.checklistItemsForSync : checklistItemsForSync // ignore: cast_nullable_to_non_nullable
as List<ChecklistItemDto>,goalHabitConnectorsForSync: null == goalHabitConnectorsForSync ? _self.goalHabitConnectorsForSync : goalHabitConnectorsForSync // ignore: cast_nullable_to_non_nullable
as List<GoalHabitConnectorDto>,taskGoalConnectorsForSync: null == taskGoalConnectorsForSync ? _self.taskGoalConnectorsForSync : taskGoalConnectorsForSync // ignore: cast_nullable_to_non_nullable
as List<TaskGoalConnectorDto>,infocardsForSync: null == infocardsForSync ? _self.infocardsForSync : infocardsForSync // ignore: cast_nullable_to_non_nullable
as List<InfocardDto>,userAchievementsForSync: null == userAchievementsForSync ? _self.userAchievementsForSync : userAchievementsForSync // ignore: cast_nullable_to_non_nullable
as List<UserAchievementDto>,itemInstancesForSync: null == itemInstancesForSync ? _self.itemInstancesForSync : itemInstancesForSync // ignore: cast_nullable_to_non_nullable
as List<ItemInstanceDto>,inventoryEntriesForSync: null == inventoryEntriesForSync ? _self.inventoryEntriesForSync : inventoryEntriesForSync // ignore: cast_nullable_to_non_nullable
as List<InventoryEntryDto>,equippedItemsForSync: null == equippedItemsForSync ? _self.equippedItemsForSync : equippedItemsForSync // ignore: cast_nullable_to_non_nullable
as List<EquippedItemDto>,dailyShopItemsForSync: null == dailyShopItemsForSync ? _self.dailyShopItemsForSync : dailyShopItemsForSync // ignore: cast_nullable_to_non_nullable
as List<DailyShopItemDto>,wishlistItemsForSync: null == wishlistItemsForSync ? _self.wishlistItemsForSync : wishlistItemsForSync // ignore: cast_nullable_to_non_nullable
as List<WishlistItemDto>,adventureQuestsForSync: null == adventureQuestsForSync ? _self.adventureQuestsForSync : adventureQuestsForSync // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestDto>,adventureQuestMonstersForSync: null == adventureQuestMonstersForSync ? _self.adventureQuestMonstersForSync : adventureQuestMonstersForSync // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestMonsterDto>,arenaFightsForSync: null == arenaFightsForSync ? _self.arenaFightsForSync : arenaFightsForSync // ignore: cast_nullable_to_non_nullable
as List<ArenaFightDto>,dungeonFightsForSync: null == dungeonFightsForSync ? _self.dungeonFightsForSync : dungeonFightsForSync // ignore: cast_nullable_to_non_nullable
as List<DungeonFightDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncChangesRequestDto].
extension SyncChangesRequestDtoPatterns on SyncChangesRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncChangesRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncChangesRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncChangesRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _SyncChangesRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncChangesRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _SyncChangesRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime lastSyncTime,  DateTime? clientResetAtUtc,  List<TaskDto> tasksForSync,  List<TimePeriodDto> timePeriodsForSync,  List<HabitUnitDto> habitUnitsForSync,  List<HabitDto> habitsForSync,  List<HabitIntervalDto> habitIntervalsForSync,  List<HabitCompletionLogDto> habitCompletionLogsForSync,  List<HabitCompletionProjectionDto> habitCompletionProjectionsForSync,  List<SoldierDto> soldiersForSync,  List<JournalEntryDto> journalEntriesForSync,  List<GoalDto> goalsForSync,  List<ProjectDto> projectsForSync,  List<ChecklistItemDto> checklistItemsForSync,  List<GoalHabitConnectorDto> goalHabitConnectorsForSync,  List<TaskGoalConnectorDto> taskGoalConnectorsForSync,  List<InfocardDto> infocardsForSync,  List<UserAchievementDto> userAchievementsForSync,  List<ItemInstanceDto> itemInstancesForSync,  List<InventoryEntryDto> inventoryEntriesForSync,  List<EquippedItemDto> equippedItemsForSync,  List<DailyShopItemDto> dailyShopItemsForSync,  List<WishlistItemDto> wishlistItemsForSync,  List<AdventureQuestDto> adventureQuestsForSync,  List<AdventureQuestMonsterDto> adventureQuestMonstersForSync,  List<ArenaFightDto> arenaFightsForSync,  List<DungeonFightDto> dungeonFightsForSync)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncChangesRequestDto() when $default != null:
return $default(_that.lastSyncTime,_that.clientResetAtUtc,_that.tasksForSync,_that.timePeriodsForSync,_that.habitUnitsForSync,_that.habitsForSync,_that.habitIntervalsForSync,_that.habitCompletionLogsForSync,_that.habitCompletionProjectionsForSync,_that.soldiersForSync,_that.journalEntriesForSync,_that.goalsForSync,_that.projectsForSync,_that.checklistItemsForSync,_that.goalHabitConnectorsForSync,_that.taskGoalConnectorsForSync,_that.infocardsForSync,_that.userAchievementsForSync,_that.itemInstancesForSync,_that.inventoryEntriesForSync,_that.equippedItemsForSync,_that.dailyShopItemsForSync,_that.wishlistItemsForSync,_that.adventureQuestsForSync,_that.adventureQuestMonstersForSync,_that.arenaFightsForSync,_that.dungeonFightsForSync);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime lastSyncTime,  DateTime? clientResetAtUtc,  List<TaskDto> tasksForSync,  List<TimePeriodDto> timePeriodsForSync,  List<HabitUnitDto> habitUnitsForSync,  List<HabitDto> habitsForSync,  List<HabitIntervalDto> habitIntervalsForSync,  List<HabitCompletionLogDto> habitCompletionLogsForSync,  List<HabitCompletionProjectionDto> habitCompletionProjectionsForSync,  List<SoldierDto> soldiersForSync,  List<JournalEntryDto> journalEntriesForSync,  List<GoalDto> goalsForSync,  List<ProjectDto> projectsForSync,  List<ChecklistItemDto> checklistItemsForSync,  List<GoalHabitConnectorDto> goalHabitConnectorsForSync,  List<TaskGoalConnectorDto> taskGoalConnectorsForSync,  List<InfocardDto> infocardsForSync,  List<UserAchievementDto> userAchievementsForSync,  List<ItemInstanceDto> itemInstancesForSync,  List<InventoryEntryDto> inventoryEntriesForSync,  List<EquippedItemDto> equippedItemsForSync,  List<DailyShopItemDto> dailyShopItemsForSync,  List<WishlistItemDto> wishlistItemsForSync,  List<AdventureQuestDto> adventureQuestsForSync,  List<AdventureQuestMonsterDto> adventureQuestMonstersForSync,  List<ArenaFightDto> arenaFightsForSync,  List<DungeonFightDto> dungeonFightsForSync)  $default,) {final _that = this;
switch (_that) {
case _SyncChangesRequestDto():
return $default(_that.lastSyncTime,_that.clientResetAtUtc,_that.tasksForSync,_that.timePeriodsForSync,_that.habitUnitsForSync,_that.habitsForSync,_that.habitIntervalsForSync,_that.habitCompletionLogsForSync,_that.habitCompletionProjectionsForSync,_that.soldiersForSync,_that.journalEntriesForSync,_that.goalsForSync,_that.projectsForSync,_that.checklistItemsForSync,_that.goalHabitConnectorsForSync,_that.taskGoalConnectorsForSync,_that.infocardsForSync,_that.userAchievementsForSync,_that.itemInstancesForSync,_that.inventoryEntriesForSync,_that.equippedItemsForSync,_that.dailyShopItemsForSync,_that.wishlistItemsForSync,_that.adventureQuestsForSync,_that.adventureQuestMonstersForSync,_that.arenaFightsForSync,_that.dungeonFightsForSync);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime lastSyncTime,  DateTime? clientResetAtUtc,  List<TaskDto> tasksForSync,  List<TimePeriodDto> timePeriodsForSync,  List<HabitUnitDto> habitUnitsForSync,  List<HabitDto> habitsForSync,  List<HabitIntervalDto> habitIntervalsForSync,  List<HabitCompletionLogDto> habitCompletionLogsForSync,  List<HabitCompletionProjectionDto> habitCompletionProjectionsForSync,  List<SoldierDto> soldiersForSync,  List<JournalEntryDto> journalEntriesForSync,  List<GoalDto> goalsForSync,  List<ProjectDto> projectsForSync,  List<ChecklistItemDto> checklistItemsForSync,  List<GoalHabitConnectorDto> goalHabitConnectorsForSync,  List<TaskGoalConnectorDto> taskGoalConnectorsForSync,  List<InfocardDto> infocardsForSync,  List<UserAchievementDto> userAchievementsForSync,  List<ItemInstanceDto> itemInstancesForSync,  List<InventoryEntryDto> inventoryEntriesForSync,  List<EquippedItemDto> equippedItemsForSync,  List<DailyShopItemDto> dailyShopItemsForSync,  List<WishlistItemDto> wishlistItemsForSync,  List<AdventureQuestDto> adventureQuestsForSync,  List<AdventureQuestMonsterDto> adventureQuestMonstersForSync,  List<ArenaFightDto> arenaFightsForSync,  List<DungeonFightDto> dungeonFightsForSync)?  $default,) {final _that = this;
switch (_that) {
case _SyncChangesRequestDto() when $default != null:
return $default(_that.lastSyncTime,_that.clientResetAtUtc,_that.tasksForSync,_that.timePeriodsForSync,_that.habitUnitsForSync,_that.habitsForSync,_that.habitIntervalsForSync,_that.habitCompletionLogsForSync,_that.habitCompletionProjectionsForSync,_that.soldiersForSync,_that.journalEntriesForSync,_that.goalsForSync,_that.projectsForSync,_that.checklistItemsForSync,_that.goalHabitConnectorsForSync,_that.taskGoalConnectorsForSync,_that.infocardsForSync,_that.userAchievementsForSync,_that.itemInstancesForSync,_that.inventoryEntriesForSync,_that.equippedItemsForSync,_that.dailyShopItemsForSync,_that.wishlistItemsForSync,_that.adventureQuestsForSync,_that.adventureQuestMonstersForSync,_that.arenaFightsForSync,_that.dungeonFightsForSync);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncChangesRequestDto implements SyncChangesRequestDto {
  const _SyncChangesRequestDto({required this.lastSyncTime, this.clientResetAtUtc, final  List<TaskDto> tasksForSync = const [], final  List<TimePeriodDto> timePeriodsForSync = const [], final  List<HabitUnitDto> habitUnitsForSync = const [], final  List<HabitDto> habitsForSync = const [], final  List<HabitIntervalDto> habitIntervalsForSync = const [], final  List<HabitCompletionLogDto> habitCompletionLogsForSync = const [], final  List<HabitCompletionProjectionDto> habitCompletionProjectionsForSync = const [], final  List<SoldierDto> soldiersForSync = const [], final  List<JournalEntryDto> journalEntriesForSync = const [], final  List<GoalDto> goalsForSync = const [], final  List<ProjectDto> projectsForSync = const [], final  List<ChecklistItemDto> checklistItemsForSync = const [], final  List<GoalHabitConnectorDto> goalHabitConnectorsForSync = const [], final  List<TaskGoalConnectorDto> taskGoalConnectorsForSync = const [], final  List<InfocardDto> infocardsForSync = const [], final  List<UserAchievementDto> userAchievementsForSync = const [], final  List<ItemInstanceDto> itemInstancesForSync = const [], final  List<InventoryEntryDto> inventoryEntriesForSync = const [], final  List<EquippedItemDto> equippedItemsForSync = const [], final  List<DailyShopItemDto> dailyShopItemsForSync = const [], final  List<WishlistItemDto> wishlistItemsForSync = const [], final  List<AdventureQuestDto> adventureQuestsForSync = const [], final  List<AdventureQuestMonsterDto> adventureQuestMonstersForSync = const [], final  List<ArenaFightDto> arenaFightsForSync = const [], final  List<DungeonFightDto> dungeonFightsForSync = const []}): _tasksForSync = tasksForSync,_timePeriodsForSync = timePeriodsForSync,_habitUnitsForSync = habitUnitsForSync,_habitsForSync = habitsForSync,_habitIntervalsForSync = habitIntervalsForSync,_habitCompletionLogsForSync = habitCompletionLogsForSync,_habitCompletionProjectionsForSync = habitCompletionProjectionsForSync,_soldiersForSync = soldiersForSync,_journalEntriesForSync = journalEntriesForSync,_goalsForSync = goalsForSync,_projectsForSync = projectsForSync,_checklistItemsForSync = checklistItemsForSync,_goalHabitConnectorsForSync = goalHabitConnectorsForSync,_taskGoalConnectorsForSync = taskGoalConnectorsForSync,_infocardsForSync = infocardsForSync,_userAchievementsForSync = userAchievementsForSync,_itemInstancesForSync = itemInstancesForSync,_inventoryEntriesForSync = inventoryEntriesForSync,_equippedItemsForSync = equippedItemsForSync,_dailyShopItemsForSync = dailyShopItemsForSync,_wishlistItemsForSync = wishlistItemsForSync,_adventureQuestsForSync = adventureQuestsForSync,_adventureQuestMonstersForSync = adventureQuestMonstersForSync,_arenaFightsForSync = arenaFightsForSync,_dungeonFightsForSync = dungeonFightsForSync;
  factory _SyncChangesRequestDto.fromJson(Map<String, dynamic> json) => _$SyncChangesRequestDtoFromJson(json);

@override final  DateTime lastSyncTime;
// Device's copy of the server's last-known ResetAt in UTC. Null
// means "never reset, as far as this device knows." Backend 409s
// RESET_REQUIRED if its ResetAt is ahead of this (or null here but
// set server-side). Kept separate from lastSyncTime so the cursor
// can be reset to epoch for a full resync without tripping reset.
@override final  DateTime? clientResetAtUtc;
 final  List<TaskDto> _tasksForSync;
@override@JsonKey() List<TaskDto> get tasksForSync {
  if (_tasksForSync is EqualUnmodifiableListView) return _tasksForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasksForSync);
}

 final  List<TimePeriodDto> _timePeriodsForSync;
@override@JsonKey() List<TimePeriodDto> get timePeriodsForSync {
  if (_timePeriodsForSync is EqualUnmodifiableListView) return _timePeriodsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timePeriodsForSync);
}

// Premade habits are intentionally not uploaded here - they're
// receive-only and authored via the publish/update/archive endpoints.
 final  List<HabitUnitDto> _habitUnitsForSync;
// Premade habits are intentionally not uploaded here - they're
// receive-only and authored via the publish/update/archive endpoints.
@override@JsonKey() List<HabitUnitDto> get habitUnitsForSync {
  if (_habitUnitsForSync is EqualUnmodifiableListView) return _habitUnitsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitUnitsForSync);
}

 final  List<HabitDto> _habitsForSync;
@override@JsonKey() List<HabitDto> get habitsForSync {
  if (_habitsForSync is EqualUnmodifiableListView) return _habitsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitsForSync);
}

 final  List<HabitIntervalDto> _habitIntervalsForSync;
@override@JsonKey() List<HabitIntervalDto> get habitIntervalsForSync {
  if (_habitIntervalsForSync is EqualUnmodifiableListView) return _habitIntervalsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitIntervalsForSync);
}

 final  List<HabitCompletionLogDto> _habitCompletionLogsForSync;
@override@JsonKey() List<HabitCompletionLogDto> get habitCompletionLogsForSync {
  if (_habitCompletionLogsForSync is EqualUnmodifiableListView) return _habitCompletionLogsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitCompletionLogsForSync);
}

 final  List<HabitCompletionProjectionDto> _habitCompletionProjectionsForSync;
@override@JsonKey() List<HabitCompletionProjectionDto> get habitCompletionProjectionsForSync {
  if (_habitCompletionProjectionsForSync is EqualUnmodifiableListView) return _habitCompletionProjectionsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitCompletionProjectionsForSync);
}

 final  List<SoldierDto> _soldiersForSync;
@override@JsonKey() List<SoldierDto> get soldiersForSync {
  if (_soldiersForSync is EqualUnmodifiableListView) return _soldiersForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_soldiersForSync);
}

 final  List<JournalEntryDto> _journalEntriesForSync;
@override@JsonKey() List<JournalEntryDto> get journalEntriesForSync {
  if (_journalEntriesForSync is EqualUnmodifiableListView) return _journalEntriesForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_journalEntriesForSync);
}

 final  List<GoalDto> _goalsForSync;
@override@JsonKey() List<GoalDto> get goalsForSync {
  if (_goalsForSync is EqualUnmodifiableListView) return _goalsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_goalsForSync);
}

 final  List<ProjectDto> _projectsForSync;
@override@JsonKey() List<ProjectDto> get projectsForSync {
  if (_projectsForSync is EqualUnmodifiableListView) return _projectsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_projectsForSync);
}

 final  List<ChecklistItemDto> _checklistItemsForSync;
@override@JsonKey() List<ChecklistItemDto> get checklistItemsForSync {
  if (_checklistItemsForSync is EqualUnmodifiableListView) return _checklistItemsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_checklistItemsForSync);
}

 final  List<GoalHabitConnectorDto> _goalHabitConnectorsForSync;
@override@JsonKey() List<GoalHabitConnectorDto> get goalHabitConnectorsForSync {
  if (_goalHabitConnectorsForSync is EqualUnmodifiableListView) return _goalHabitConnectorsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_goalHabitConnectorsForSync);
}

 final  List<TaskGoalConnectorDto> _taskGoalConnectorsForSync;
@override@JsonKey() List<TaskGoalConnectorDto> get taskGoalConnectorsForSync {
  if (_taskGoalConnectorsForSync is EqualUnmodifiableListView) return _taskGoalConnectorsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_taskGoalConnectorsForSync);
}

 final  List<InfocardDto> _infocardsForSync;
@override@JsonKey() List<InfocardDto> get infocardsForSync {
  if (_infocardsForSync is EqualUnmodifiableListView) return _infocardsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_infocardsForSync);
}

 final  List<UserAchievementDto> _userAchievementsForSync;
@override@JsonKey() List<UserAchievementDto> get userAchievementsForSync {
  if (_userAchievementsForSync is EqualUnmodifiableListView) return _userAchievementsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_userAchievementsForSync);
}

 final  List<ItemInstanceDto> _itemInstancesForSync;
@override@JsonKey() List<ItemInstanceDto> get itemInstancesForSync {
  if (_itemInstancesForSync is EqualUnmodifiableListView) return _itemInstancesForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemInstancesForSync);
}

 final  List<InventoryEntryDto> _inventoryEntriesForSync;
@override@JsonKey() List<InventoryEntryDto> get inventoryEntriesForSync {
  if (_inventoryEntriesForSync is EqualUnmodifiableListView) return _inventoryEntriesForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inventoryEntriesForSync);
}

 final  List<EquippedItemDto> _equippedItemsForSync;
@override@JsonKey() List<EquippedItemDto> get equippedItemsForSync {
  if (_equippedItemsForSync is EqualUnmodifiableListView) return _equippedItemsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equippedItemsForSync);
}

 final  List<DailyShopItemDto> _dailyShopItemsForSync;
@override@JsonKey() List<DailyShopItemDto> get dailyShopItemsForSync {
  if (_dailyShopItemsForSync is EqualUnmodifiableListView) return _dailyShopItemsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailyShopItemsForSync);
}

 final  List<WishlistItemDto> _wishlistItemsForSync;
@override@JsonKey() List<WishlistItemDto> get wishlistItemsForSync {
  if (_wishlistItemsForSync is EqualUnmodifiableListView) return _wishlistItemsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_wishlistItemsForSync);
}

 final  List<AdventureQuestDto> _adventureQuestsForSync;
@override@JsonKey() List<AdventureQuestDto> get adventureQuestsForSync {
  if (_adventureQuestsForSync is EqualUnmodifiableListView) return _adventureQuestsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_adventureQuestsForSync);
}

 final  List<AdventureQuestMonsterDto> _adventureQuestMonstersForSync;
@override@JsonKey() List<AdventureQuestMonsterDto> get adventureQuestMonstersForSync {
  if (_adventureQuestMonstersForSync is EqualUnmodifiableListView) return _adventureQuestMonstersForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_adventureQuestMonstersForSync);
}

 final  List<ArenaFightDto> _arenaFightsForSync;
@override@JsonKey() List<ArenaFightDto> get arenaFightsForSync {
  if (_arenaFightsForSync is EqualUnmodifiableListView) return _arenaFightsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_arenaFightsForSync);
}

 final  List<DungeonFightDto> _dungeonFightsForSync;
@override@JsonKey() List<DungeonFightDto> get dungeonFightsForSync {
  if (_dungeonFightsForSync is EqualUnmodifiableListView) return _dungeonFightsForSync;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dungeonFightsForSync);
}


/// Create a copy of SyncChangesRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncChangesRequestDtoCopyWith<_SyncChangesRequestDto> get copyWith => __$SyncChangesRequestDtoCopyWithImpl<_SyncChangesRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncChangesRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncChangesRequestDto&&(identical(other.lastSyncTime, lastSyncTime) || other.lastSyncTime == lastSyncTime)&&(identical(other.clientResetAtUtc, clientResetAtUtc) || other.clientResetAtUtc == clientResetAtUtc)&&const DeepCollectionEquality().equals(other._tasksForSync, _tasksForSync)&&const DeepCollectionEquality().equals(other._timePeriodsForSync, _timePeriodsForSync)&&const DeepCollectionEquality().equals(other._habitUnitsForSync, _habitUnitsForSync)&&const DeepCollectionEquality().equals(other._habitsForSync, _habitsForSync)&&const DeepCollectionEquality().equals(other._habitIntervalsForSync, _habitIntervalsForSync)&&const DeepCollectionEquality().equals(other._habitCompletionLogsForSync, _habitCompletionLogsForSync)&&const DeepCollectionEquality().equals(other._habitCompletionProjectionsForSync, _habitCompletionProjectionsForSync)&&const DeepCollectionEquality().equals(other._soldiersForSync, _soldiersForSync)&&const DeepCollectionEquality().equals(other._journalEntriesForSync, _journalEntriesForSync)&&const DeepCollectionEquality().equals(other._goalsForSync, _goalsForSync)&&const DeepCollectionEquality().equals(other._projectsForSync, _projectsForSync)&&const DeepCollectionEquality().equals(other._checklistItemsForSync, _checklistItemsForSync)&&const DeepCollectionEquality().equals(other._goalHabitConnectorsForSync, _goalHabitConnectorsForSync)&&const DeepCollectionEquality().equals(other._taskGoalConnectorsForSync, _taskGoalConnectorsForSync)&&const DeepCollectionEquality().equals(other._infocardsForSync, _infocardsForSync)&&const DeepCollectionEquality().equals(other._userAchievementsForSync, _userAchievementsForSync)&&const DeepCollectionEquality().equals(other._itemInstancesForSync, _itemInstancesForSync)&&const DeepCollectionEquality().equals(other._inventoryEntriesForSync, _inventoryEntriesForSync)&&const DeepCollectionEquality().equals(other._equippedItemsForSync, _equippedItemsForSync)&&const DeepCollectionEquality().equals(other._dailyShopItemsForSync, _dailyShopItemsForSync)&&const DeepCollectionEquality().equals(other._wishlistItemsForSync, _wishlistItemsForSync)&&const DeepCollectionEquality().equals(other._adventureQuestsForSync, _adventureQuestsForSync)&&const DeepCollectionEquality().equals(other._adventureQuestMonstersForSync, _adventureQuestMonstersForSync)&&const DeepCollectionEquality().equals(other._arenaFightsForSync, _arenaFightsForSync)&&const DeepCollectionEquality().equals(other._dungeonFightsForSync, _dungeonFightsForSync));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,lastSyncTime,clientResetAtUtc,const DeepCollectionEquality().hash(_tasksForSync),const DeepCollectionEquality().hash(_timePeriodsForSync),const DeepCollectionEquality().hash(_habitUnitsForSync),const DeepCollectionEquality().hash(_habitsForSync),const DeepCollectionEquality().hash(_habitIntervalsForSync),const DeepCollectionEquality().hash(_habitCompletionLogsForSync),const DeepCollectionEquality().hash(_habitCompletionProjectionsForSync),const DeepCollectionEquality().hash(_soldiersForSync),const DeepCollectionEquality().hash(_journalEntriesForSync),const DeepCollectionEquality().hash(_goalsForSync),const DeepCollectionEquality().hash(_projectsForSync),const DeepCollectionEquality().hash(_checklistItemsForSync),const DeepCollectionEquality().hash(_goalHabitConnectorsForSync),const DeepCollectionEquality().hash(_taskGoalConnectorsForSync),const DeepCollectionEquality().hash(_infocardsForSync),const DeepCollectionEquality().hash(_userAchievementsForSync),const DeepCollectionEquality().hash(_itemInstancesForSync),const DeepCollectionEquality().hash(_inventoryEntriesForSync),const DeepCollectionEquality().hash(_equippedItemsForSync),const DeepCollectionEquality().hash(_dailyShopItemsForSync),const DeepCollectionEquality().hash(_wishlistItemsForSync),const DeepCollectionEquality().hash(_adventureQuestsForSync),const DeepCollectionEquality().hash(_adventureQuestMonstersForSync),const DeepCollectionEquality().hash(_arenaFightsForSync),const DeepCollectionEquality().hash(_dungeonFightsForSync)]);

@override
String toString() {
  return 'SyncChangesRequestDto(lastSyncTime: $lastSyncTime, clientResetAtUtc: $clientResetAtUtc, tasksForSync: $tasksForSync, timePeriodsForSync: $timePeriodsForSync, habitUnitsForSync: $habitUnitsForSync, habitsForSync: $habitsForSync, habitIntervalsForSync: $habitIntervalsForSync, habitCompletionLogsForSync: $habitCompletionLogsForSync, habitCompletionProjectionsForSync: $habitCompletionProjectionsForSync, soldiersForSync: $soldiersForSync, journalEntriesForSync: $journalEntriesForSync, goalsForSync: $goalsForSync, projectsForSync: $projectsForSync, checklistItemsForSync: $checklistItemsForSync, goalHabitConnectorsForSync: $goalHabitConnectorsForSync, taskGoalConnectorsForSync: $taskGoalConnectorsForSync, infocardsForSync: $infocardsForSync, userAchievementsForSync: $userAchievementsForSync, itemInstancesForSync: $itemInstancesForSync, inventoryEntriesForSync: $inventoryEntriesForSync, equippedItemsForSync: $equippedItemsForSync, dailyShopItemsForSync: $dailyShopItemsForSync, wishlistItemsForSync: $wishlistItemsForSync, adventureQuestsForSync: $adventureQuestsForSync, adventureQuestMonstersForSync: $adventureQuestMonstersForSync, arenaFightsForSync: $arenaFightsForSync, dungeonFightsForSync: $dungeonFightsForSync)';
}


}

/// @nodoc
abstract mixin class _$SyncChangesRequestDtoCopyWith<$Res> implements $SyncChangesRequestDtoCopyWith<$Res> {
  factory _$SyncChangesRequestDtoCopyWith(_SyncChangesRequestDto value, $Res Function(_SyncChangesRequestDto) _then) = __$SyncChangesRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime lastSyncTime, DateTime? clientResetAtUtc, List<TaskDto> tasksForSync, List<TimePeriodDto> timePeriodsForSync, List<HabitUnitDto> habitUnitsForSync, List<HabitDto> habitsForSync, List<HabitIntervalDto> habitIntervalsForSync, List<HabitCompletionLogDto> habitCompletionLogsForSync, List<HabitCompletionProjectionDto> habitCompletionProjectionsForSync, List<SoldierDto> soldiersForSync, List<JournalEntryDto> journalEntriesForSync, List<GoalDto> goalsForSync, List<ProjectDto> projectsForSync, List<ChecklistItemDto> checklistItemsForSync, List<GoalHabitConnectorDto> goalHabitConnectorsForSync, List<TaskGoalConnectorDto> taskGoalConnectorsForSync, List<InfocardDto> infocardsForSync, List<UserAchievementDto> userAchievementsForSync, List<ItemInstanceDto> itemInstancesForSync, List<InventoryEntryDto> inventoryEntriesForSync, List<EquippedItemDto> equippedItemsForSync, List<DailyShopItemDto> dailyShopItemsForSync, List<WishlistItemDto> wishlistItemsForSync, List<AdventureQuestDto> adventureQuestsForSync, List<AdventureQuestMonsterDto> adventureQuestMonstersForSync, List<ArenaFightDto> arenaFightsForSync, List<DungeonFightDto> dungeonFightsForSync
});




}
/// @nodoc
class __$SyncChangesRequestDtoCopyWithImpl<$Res>
    implements _$SyncChangesRequestDtoCopyWith<$Res> {
  __$SyncChangesRequestDtoCopyWithImpl(this._self, this._then);

  final _SyncChangesRequestDto _self;
  final $Res Function(_SyncChangesRequestDto) _then;

/// Create a copy of SyncChangesRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lastSyncTime = null,Object? clientResetAtUtc = freezed,Object? tasksForSync = null,Object? timePeriodsForSync = null,Object? habitUnitsForSync = null,Object? habitsForSync = null,Object? habitIntervalsForSync = null,Object? habitCompletionLogsForSync = null,Object? habitCompletionProjectionsForSync = null,Object? soldiersForSync = null,Object? journalEntriesForSync = null,Object? goalsForSync = null,Object? projectsForSync = null,Object? checklistItemsForSync = null,Object? goalHabitConnectorsForSync = null,Object? taskGoalConnectorsForSync = null,Object? infocardsForSync = null,Object? userAchievementsForSync = null,Object? itemInstancesForSync = null,Object? inventoryEntriesForSync = null,Object? equippedItemsForSync = null,Object? dailyShopItemsForSync = null,Object? wishlistItemsForSync = null,Object? adventureQuestsForSync = null,Object? adventureQuestMonstersForSync = null,Object? arenaFightsForSync = null,Object? dungeonFightsForSync = null,}) {
  return _then(_SyncChangesRequestDto(
lastSyncTime: null == lastSyncTime ? _self.lastSyncTime : lastSyncTime // ignore: cast_nullable_to_non_nullable
as DateTime,clientResetAtUtc: freezed == clientResetAtUtc ? _self.clientResetAtUtc : clientResetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,tasksForSync: null == tasksForSync ? _self._tasksForSync : tasksForSync // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,timePeriodsForSync: null == timePeriodsForSync ? _self._timePeriodsForSync : timePeriodsForSync // ignore: cast_nullable_to_non_nullable
as List<TimePeriodDto>,habitUnitsForSync: null == habitUnitsForSync ? _self._habitUnitsForSync : habitUnitsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitUnitDto>,habitsForSync: null == habitsForSync ? _self._habitsForSync : habitsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitDto>,habitIntervalsForSync: null == habitIntervalsForSync ? _self._habitIntervalsForSync : habitIntervalsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitIntervalDto>,habitCompletionLogsForSync: null == habitCompletionLogsForSync ? _self._habitCompletionLogsForSync : habitCompletionLogsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionLogDto>,habitCompletionProjectionsForSync: null == habitCompletionProjectionsForSync ? _self._habitCompletionProjectionsForSync : habitCompletionProjectionsForSync // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionProjectionDto>,soldiersForSync: null == soldiersForSync ? _self._soldiersForSync : soldiersForSync // ignore: cast_nullable_to_non_nullable
as List<SoldierDto>,journalEntriesForSync: null == journalEntriesForSync ? _self._journalEntriesForSync : journalEntriesForSync // ignore: cast_nullable_to_non_nullable
as List<JournalEntryDto>,goalsForSync: null == goalsForSync ? _self._goalsForSync : goalsForSync // ignore: cast_nullable_to_non_nullable
as List<GoalDto>,projectsForSync: null == projectsForSync ? _self._projectsForSync : projectsForSync // ignore: cast_nullable_to_non_nullable
as List<ProjectDto>,checklistItemsForSync: null == checklistItemsForSync ? _self._checklistItemsForSync : checklistItemsForSync // ignore: cast_nullable_to_non_nullable
as List<ChecklistItemDto>,goalHabitConnectorsForSync: null == goalHabitConnectorsForSync ? _self._goalHabitConnectorsForSync : goalHabitConnectorsForSync // ignore: cast_nullable_to_non_nullable
as List<GoalHabitConnectorDto>,taskGoalConnectorsForSync: null == taskGoalConnectorsForSync ? _self._taskGoalConnectorsForSync : taskGoalConnectorsForSync // ignore: cast_nullable_to_non_nullable
as List<TaskGoalConnectorDto>,infocardsForSync: null == infocardsForSync ? _self._infocardsForSync : infocardsForSync // ignore: cast_nullable_to_non_nullable
as List<InfocardDto>,userAchievementsForSync: null == userAchievementsForSync ? _self._userAchievementsForSync : userAchievementsForSync // ignore: cast_nullable_to_non_nullable
as List<UserAchievementDto>,itemInstancesForSync: null == itemInstancesForSync ? _self._itemInstancesForSync : itemInstancesForSync // ignore: cast_nullable_to_non_nullable
as List<ItemInstanceDto>,inventoryEntriesForSync: null == inventoryEntriesForSync ? _self._inventoryEntriesForSync : inventoryEntriesForSync // ignore: cast_nullable_to_non_nullable
as List<InventoryEntryDto>,equippedItemsForSync: null == equippedItemsForSync ? _self._equippedItemsForSync : equippedItemsForSync // ignore: cast_nullable_to_non_nullable
as List<EquippedItemDto>,dailyShopItemsForSync: null == dailyShopItemsForSync ? _self._dailyShopItemsForSync : dailyShopItemsForSync // ignore: cast_nullable_to_non_nullable
as List<DailyShopItemDto>,wishlistItemsForSync: null == wishlistItemsForSync ? _self._wishlistItemsForSync : wishlistItemsForSync // ignore: cast_nullable_to_non_nullable
as List<WishlistItemDto>,adventureQuestsForSync: null == adventureQuestsForSync ? _self._adventureQuestsForSync : adventureQuestsForSync // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestDto>,adventureQuestMonstersForSync: null == adventureQuestMonstersForSync ? _self._adventureQuestMonstersForSync : adventureQuestMonstersForSync // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestMonsterDto>,arenaFightsForSync: null == arenaFightsForSync ? _self._arenaFightsForSync : arenaFightsForSync // ignore: cast_nullable_to_non_nullable
as List<ArenaFightDto>,dungeonFightsForSync: null == dungeonFightsForSync ? _self._dungeonFightsForSync : dungeonFightsForSync // ignore: cast_nullable_to_non_nullable
as List<DungeonFightDto>,
  ));
}


}

// dart format on
