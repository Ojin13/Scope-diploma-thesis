// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncResponseDto {

 List<TaskDto> get syncedTasks; List<TimePeriodDto> get syncedTimePeriods; List<HabitUnitDto> get syncedHabitUnits; List<PremadeHabitDto> get syncedPremadeHabits; List<HabitDto> get syncedHabits; List<HabitIntervalDto> get syncedHabitIntervals; List<HabitCompletionLogDto> get syncedHabitCompletionLogs; List<HabitCompletionProjectionDto> get syncedHabitCompletionProjections; List<SoldierDto> get syncedSoldiers; List<JournalEntryDto> get syncedJournalEntries; List<GoalDto> get syncedGoals; List<UserDto> get syncedUsers; DateTime get syncPerformedAtUtc; List<GoalHabitConnectorDto> get syncedGoalHabitConnectors; List<TaskGoalConnectorDto> get syncedTaskGoalConnectors; List<PremadeGoalDto> get syncedPremadeGoals; List<PremadeTaskDto> get syncedPremadeTasks; List<PremadeGoalHabitConnectorDto> get syncedPremadeGoalHabitConnectors; List<ProjectDto> get syncedProjects; List<PremadeInfocardDto> get syncedPremadeInfocards; List<InfocardDto> get syncedInfocards; List<GuidedJournalQuestionSetDto> get syncedGuidedJournalQuestionSets; List<PremadeGoalGuidedJournalDto> get syncedPremadeGoalGuidedJournals; List<ChecklistItemDto> get syncedChecklistItems; List<UserAchievementDto> get syncedUserAchievements; List<PremadeMonsterDto> get syncedPremadeMonsters; List<PremadeDungeonDto> get syncedPremadeDungeons; List<PremadeDungeonEncounterDto> get syncedPremadeDungeonEncounters; List<PremadeDungeonMonsterDto> get syncedPremadeDungeonMonsters; List<ItemInstanceDto> get syncedItemInstances; List<InventoryEntryDto> get syncedInventoryEntries; List<EquippedItemDto> get syncedEquippedItems; List<DailyShopItemDto> get syncedDailyShopItems; List<WishlistItemDto> get syncedWishlistItems; List<AdventureQuestDto> get syncedAdventureQuests; List<AdventureQuestMonsterDto> get syncedAdventureQuestMonsters; List<ArenaFightDto> get syncedArenaFights; List<DungeonFightDto> get syncedDungeonFights; List<PremadeDungeonRequiredHabitDto> get syncedPremadeDungeonRequiredHabits;// Server's ResetAt in UTC, null if never reset. Client mirrors this
// into lastResetAtUtc after every successful sync so the next
// clientResetAtUtc matches the server.
 DateTime? get serverResetAtUtc;
/// Create a copy of SyncResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncResponseDtoCopyWith<SyncResponseDto> get copyWith => _$SyncResponseDtoCopyWithImpl<SyncResponseDto>(this as SyncResponseDto, _$identity);

  /// Serializes this SyncResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncResponseDto&&const DeepCollectionEquality().equals(other.syncedTasks, syncedTasks)&&const DeepCollectionEquality().equals(other.syncedTimePeriods, syncedTimePeriods)&&const DeepCollectionEquality().equals(other.syncedHabitUnits, syncedHabitUnits)&&const DeepCollectionEquality().equals(other.syncedPremadeHabits, syncedPremadeHabits)&&const DeepCollectionEquality().equals(other.syncedHabits, syncedHabits)&&const DeepCollectionEquality().equals(other.syncedHabitIntervals, syncedHabitIntervals)&&const DeepCollectionEquality().equals(other.syncedHabitCompletionLogs, syncedHabitCompletionLogs)&&const DeepCollectionEquality().equals(other.syncedHabitCompletionProjections, syncedHabitCompletionProjections)&&const DeepCollectionEquality().equals(other.syncedSoldiers, syncedSoldiers)&&const DeepCollectionEquality().equals(other.syncedJournalEntries, syncedJournalEntries)&&const DeepCollectionEquality().equals(other.syncedGoals, syncedGoals)&&const DeepCollectionEquality().equals(other.syncedUsers, syncedUsers)&&(identical(other.syncPerformedAtUtc, syncPerformedAtUtc) || other.syncPerformedAtUtc == syncPerformedAtUtc)&&const DeepCollectionEquality().equals(other.syncedGoalHabitConnectors, syncedGoalHabitConnectors)&&const DeepCollectionEquality().equals(other.syncedTaskGoalConnectors, syncedTaskGoalConnectors)&&const DeepCollectionEquality().equals(other.syncedPremadeGoals, syncedPremadeGoals)&&const DeepCollectionEquality().equals(other.syncedPremadeTasks, syncedPremadeTasks)&&const DeepCollectionEquality().equals(other.syncedPremadeGoalHabitConnectors, syncedPremadeGoalHabitConnectors)&&const DeepCollectionEquality().equals(other.syncedProjects, syncedProjects)&&const DeepCollectionEquality().equals(other.syncedPremadeInfocards, syncedPremadeInfocards)&&const DeepCollectionEquality().equals(other.syncedInfocards, syncedInfocards)&&const DeepCollectionEquality().equals(other.syncedGuidedJournalQuestionSets, syncedGuidedJournalQuestionSets)&&const DeepCollectionEquality().equals(other.syncedPremadeGoalGuidedJournals, syncedPremadeGoalGuidedJournals)&&const DeepCollectionEquality().equals(other.syncedChecklistItems, syncedChecklistItems)&&const DeepCollectionEquality().equals(other.syncedUserAchievements, syncedUserAchievements)&&const DeepCollectionEquality().equals(other.syncedPremadeMonsters, syncedPremadeMonsters)&&const DeepCollectionEquality().equals(other.syncedPremadeDungeons, syncedPremadeDungeons)&&const DeepCollectionEquality().equals(other.syncedPremadeDungeonEncounters, syncedPremadeDungeonEncounters)&&const DeepCollectionEquality().equals(other.syncedPremadeDungeonMonsters, syncedPremadeDungeonMonsters)&&const DeepCollectionEquality().equals(other.syncedItemInstances, syncedItemInstances)&&const DeepCollectionEquality().equals(other.syncedInventoryEntries, syncedInventoryEntries)&&const DeepCollectionEquality().equals(other.syncedEquippedItems, syncedEquippedItems)&&const DeepCollectionEquality().equals(other.syncedDailyShopItems, syncedDailyShopItems)&&const DeepCollectionEquality().equals(other.syncedWishlistItems, syncedWishlistItems)&&const DeepCollectionEquality().equals(other.syncedAdventureQuests, syncedAdventureQuests)&&const DeepCollectionEquality().equals(other.syncedAdventureQuestMonsters, syncedAdventureQuestMonsters)&&const DeepCollectionEquality().equals(other.syncedArenaFights, syncedArenaFights)&&const DeepCollectionEquality().equals(other.syncedDungeonFights, syncedDungeonFights)&&const DeepCollectionEquality().equals(other.syncedPremadeDungeonRequiredHabits, syncedPremadeDungeonRequiredHabits)&&(identical(other.serverResetAtUtc, serverResetAtUtc) || other.serverResetAtUtc == serverResetAtUtc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(syncedTasks),const DeepCollectionEquality().hash(syncedTimePeriods),const DeepCollectionEquality().hash(syncedHabitUnits),const DeepCollectionEquality().hash(syncedPremadeHabits),const DeepCollectionEquality().hash(syncedHabits),const DeepCollectionEquality().hash(syncedHabitIntervals),const DeepCollectionEquality().hash(syncedHabitCompletionLogs),const DeepCollectionEquality().hash(syncedHabitCompletionProjections),const DeepCollectionEquality().hash(syncedSoldiers),const DeepCollectionEquality().hash(syncedJournalEntries),const DeepCollectionEquality().hash(syncedGoals),const DeepCollectionEquality().hash(syncedUsers),syncPerformedAtUtc,const DeepCollectionEquality().hash(syncedGoalHabitConnectors),const DeepCollectionEquality().hash(syncedTaskGoalConnectors),const DeepCollectionEquality().hash(syncedPremadeGoals),const DeepCollectionEquality().hash(syncedPremadeTasks),const DeepCollectionEquality().hash(syncedPremadeGoalHabitConnectors),const DeepCollectionEquality().hash(syncedProjects),const DeepCollectionEquality().hash(syncedPremadeInfocards),const DeepCollectionEquality().hash(syncedInfocards),const DeepCollectionEquality().hash(syncedGuidedJournalQuestionSets),const DeepCollectionEquality().hash(syncedPremadeGoalGuidedJournals),const DeepCollectionEquality().hash(syncedChecklistItems),const DeepCollectionEquality().hash(syncedUserAchievements),const DeepCollectionEquality().hash(syncedPremadeMonsters),const DeepCollectionEquality().hash(syncedPremadeDungeons),const DeepCollectionEquality().hash(syncedPremadeDungeonEncounters),const DeepCollectionEquality().hash(syncedPremadeDungeonMonsters),const DeepCollectionEquality().hash(syncedItemInstances),const DeepCollectionEquality().hash(syncedInventoryEntries),const DeepCollectionEquality().hash(syncedEquippedItems),const DeepCollectionEquality().hash(syncedDailyShopItems),const DeepCollectionEquality().hash(syncedWishlistItems),const DeepCollectionEquality().hash(syncedAdventureQuests),const DeepCollectionEquality().hash(syncedAdventureQuestMonsters),const DeepCollectionEquality().hash(syncedArenaFights),const DeepCollectionEquality().hash(syncedDungeonFights),const DeepCollectionEquality().hash(syncedPremadeDungeonRequiredHabits),serverResetAtUtc]);

@override
String toString() {
  return 'SyncResponseDto(syncedTasks: $syncedTasks, syncedTimePeriods: $syncedTimePeriods, syncedHabitUnits: $syncedHabitUnits, syncedPremadeHabits: $syncedPremadeHabits, syncedHabits: $syncedHabits, syncedHabitIntervals: $syncedHabitIntervals, syncedHabitCompletionLogs: $syncedHabitCompletionLogs, syncedHabitCompletionProjections: $syncedHabitCompletionProjections, syncedSoldiers: $syncedSoldiers, syncedJournalEntries: $syncedJournalEntries, syncedGoals: $syncedGoals, syncedUsers: $syncedUsers, syncPerformedAtUtc: $syncPerformedAtUtc, syncedGoalHabitConnectors: $syncedGoalHabitConnectors, syncedTaskGoalConnectors: $syncedTaskGoalConnectors, syncedPremadeGoals: $syncedPremadeGoals, syncedPremadeTasks: $syncedPremadeTasks, syncedPremadeGoalHabitConnectors: $syncedPremadeGoalHabitConnectors, syncedProjects: $syncedProjects, syncedPremadeInfocards: $syncedPremadeInfocards, syncedInfocards: $syncedInfocards, syncedGuidedJournalQuestionSets: $syncedGuidedJournalQuestionSets, syncedPremadeGoalGuidedJournals: $syncedPremadeGoalGuidedJournals, syncedChecklistItems: $syncedChecklistItems, syncedUserAchievements: $syncedUserAchievements, syncedPremadeMonsters: $syncedPremadeMonsters, syncedPremadeDungeons: $syncedPremadeDungeons, syncedPremadeDungeonEncounters: $syncedPremadeDungeonEncounters, syncedPremadeDungeonMonsters: $syncedPremadeDungeonMonsters, syncedItemInstances: $syncedItemInstances, syncedInventoryEntries: $syncedInventoryEntries, syncedEquippedItems: $syncedEquippedItems, syncedDailyShopItems: $syncedDailyShopItems, syncedWishlistItems: $syncedWishlistItems, syncedAdventureQuests: $syncedAdventureQuests, syncedAdventureQuestMonsters: $syncedAdventureQuestMonsters, syncedArenaFights: $syncedArenaFights, syncedDungeonFights: $syncedDungeonFights, syncedPremadeDungeonRequiredHabits: $syncedPremadeDungeonRequiredHabits, serverResetAtUtc: $serverResetAtUtc)';
}


}

/// @nodoc
abstract mixin class $SyncResponseDtoCopyWith<$Res>  {
  factory $SyncResponseDtoCopyWith(SyncResponseDto value, $Res Function(SyncResponseDto) _then) = _$SyncResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<TaskDto> syncedTasks, List<TimePeriodDto> syncedTimePeriods, List<HabitUnitDto> syncedHabitUnits, List<PremadeHabitDto> syncedPremadeHabits, List<HabitDto> syncedHabits, List<HabitIntervalDto> syncedHabitIntervals, List<HabitCompletionLogDto> syncedHabitCompletionLogs, List<HabitCompletionProjectionDto> syncedHabitCompletionProjections, List<SoldierDto> syncedSoldiers, List<JournalEntryDto> syncedJournalEntries, List<GoalDto> syncedGoals, List<UserDto> syncedUsers, DateTime syncPerformedAtUtc, List<GoalHabitConnectorDto> syncedGoalHabitConnectors, List<TaskGoalConnectorDto> syncedTaskGoalConnectors, List<PremadeGoalDto> syncedPremadeGoals, List<PremadeTaskDto> syncedPremadeTasks, List<PremadeGoalHabitConnectorDto> syncedPremadeGoalHabitConnectors, List<ProjectDto> syncedProjects, List<PremadeInfocardDto> syncedPremadeInfocards, List<InfocardDto> syncedInfocards, List<GuidedJournalQuestionSetDto> syncedGuidedJournalQuestionSets, List<PremadeGoalGuidedJournalDto> syncedPremadeGoalGuidedJournals, List<ChecklistItemDto> syncedChecklistItems, List<UserAchievementDto> syncedUserAchievements, List<PremadeMonsterDto> syncedPremadeMonsters, List<PremadeDungeonDto> syncedPremadeDungeons, List<PremadeDungeonEncounterDto> syncedPremadeDungeonEncounters, List<PremadeDungeonMonsterDto> syncedPremadeDungeonMonsters, List<ItemInstanceDto> syncedItemInstances, List<InventoryEntryDto> syncedInventoryEntries, List<EquippedItemDto> syncedEquippedItems, List<DailyShopItemDto> syncedDailyShopItems, List<WishlistItemDto> syncedWishlistItems, List<AdventureQuestDto> syncedAdventureQuests, List<AdventureQuestMonsterDto> syncedAdventureQuestMonsters, List<ArenaFightDto> syncedArenaFights, List<DungeonFightDto> syncedDungeonFights, List<PremadeDungeonRequiredHabitDto> syncedPremadeDungeonRequiredHabits, DateTime? serverResetAtUtc
});




}
/// @nodoc
class _$SyncResponseDtoCopyWithImpl<$Res>
    implements $SyncResponseDtoCopyWith<$Res> {
  _$SyncResponseDtoCopyWithImpl(this._self, this._then);

  final SyncResponseDto _self;
  final $Res Function(SyncResponseDto) _then;

/// Create a copy of SyncResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? syncedTasks = null,Object? syncedTimePeriods = null,Object? syncedHabitUnits = null,Object? syncedPremadeHabits = null,Object? syncedHabits = null,Object? syncedHabitIntervals = null,Object? syncedHabitCompletionLogs = null,Object? syncedHabitCompletionProjections = null,Object? syncedSoldiers = null,Object? syncedJournalEntries = null,Object? syncedGoals = null,Object? syncedUsers = null,Object? syncPerformedAtUtc = null,Object? syncedGoalHabitConnectors = null,Object? syncedTaskGoalConnectors = null,Object? syncedPremadeGoals = null,Object? syncedPremadeTasks = null,Object? syncedPremadeGoalHabitConnectors = null,Object? syncedProjects = null,Object? syncedPremadeInfocards = null,Object? syncedInfocards = null,Object? syncedGuidedJournalQuestionSets = null,Object? syncedPremadeGoalGuidedJournals = null,Object? syncedChecklistItems = null,Object? syncedUserAchievements = null,Object? syncedPremadeMonsters = null,Object? syncedPremadeDungeons = null,Object? syncedPremadeDungeonEncounters = null,Object? syncedPremadeDungeonMonsters = null,Object? syncedItemInstances = null,Object? syncedInventoryEntries = null,Object? syncedEquippedItems = null,Object? syncedDailyShopItems = null,Object? syncedWishlistItems = null,Object? syncedAdventureQuests = null,Object? syncedAdventureQuestMonsters = null,Object? syncedArenaFights = null,Object? syncedDungeonFights = null,Object? syncedPremadeDungeonRequiredHabits = null,Object? serverResetAtUtc = freezed,}) {
  return _then(_self.copyWith(
syncedTasks: null == syncedTasks ? _self.syncedTasks : syncedTasks // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,syncedTimePeriods: null == syncedTimePeriods ? _self.syncedTimePeriods : syncedTimePeriods // ignore: cast_nullable_to_non_nullable
as List<TimePeriodDto>,syncedHabitUnits: null == syncedHabitUnits ? _self.syncedHabitUnits : syncedHabitUnits // ignore: cast_nullable_to_non_nullable
as List<HabitUnitDto>,syncedPremadeHabits: null == syncedPremadeHabits ? _self.syncedPremadeHabits : syncedPremadeHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeHabitDto>,syncedHabits: null == syncedHabits ? _self.syncedHabits : syncedHabits // ignore: cast_nullable_to_non_nullable
as List<HabitDto>,syncedHabitIntervals: null == syncedHabitIntervals ? _self.syncedHabitIntervals : syncedHabitIntervals // ignore: cast_nullable_to_non_nullable
as List<HabitIntervalDto>,syncedHabitCompletionLogs: null == syncedHabitCompletionLogs ? _self.syncedHabitCompletionLogs : syncedHabitCompletionLogs // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionLogDto>,syncedHabitCompletionProjections: null == syncedHabitCompletionProjections ? _self.syncedHabitCompletionProjections : syncedHabitCompletionProjections // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionProjectionDto>,syncedSoldiers: null == syncedSoldiers ? _self.syncedSoldiers : syncedSoldiers // ignore: cast_nullable_to_non_nullable
as List<SoldierDto>,syncedJournalEntries: null == syncedJournalEntries ? _self.syncedJournalEntries : syncedJournalEntries // ignore: cast_nullable_to_non_nullable
as List<JournalEntryDto>,syncedGoals: null == syncedGoals ? _self.syncedGoals : syncedGoals // ignore: cast_nullable_to_non_nullable
as List<GoalDto>,syncedUsers: null == syncedUsers ? _self.syncedUsers : syncedUsers // ignore: cast_nullable_to_non_nullable
as List<UserDto>,syncPerformedAtUtc: null == syncPerformedAtUtc ? _self.syncPerformedAtUtc : syncPerformedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime,syncedGoalHabitConnectors: null == syncedGoalHabitConnectors ? _self.syncedGoalHabitConnectors : syncedGoalHabitConnectors // ignore: cast_nullable_to_non_nullable
as List<GoalHabitConnectorDto>,syncedTaskGoalConnectors: null == syncedTaskGoalConnectors ? _self.syncedTaskGoalConnectors : syncedTaskGoalConnectors // ignore: cast_nullable_to_non_nullable
as List<TaskGoalConnectorDto>,syncedPremadeGoals: null == syncedPremadeGoals ? _self.syncedPremadeGoals : syncedPremadeGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoalDto>,syncedPremadeTasks: null == syncedPremadeTasks ? _self.syncedPremadeTasks : syncedPremadeTasks // ignore: cast_nullable_to_non_nullable
as List<PremadeTaskDto>,syncedPremadeGoalHabitConnectors: null == syncedPremadeGoalHabitConnectors ? _self.syncedPremadeGoalHabitConnectors : syncedPremadeGoalHabitConnectors // ignore: cast_nullable_to_non_nullable
as List<PremadeGoalHabitConnectorDto>,syncedProjects: null == syncedProjects ? _self.syncedProjects : syncedProjects // ignore: cast_nullable_to_non_nullable
as List<ProjectDto>,syncedPremadeInfocards: null == syncedPremadeInfocards ? _self.syncedPremadeInfocards : syncedPremadeInfocards // ignore: cast_nullable_to_non_nullable
as List<PremadeInfocardDto>,syncedInfocards: null == syncedInfocards ? _self.syncedInfocards : syncedInfocards // ignore: cast_nullable_to_non_nullable
as List<InfocardDto>,syncedGuidedJournalQuestionSets: null == syncedGuidedJournalQuestionSets ? _self.syncedGuidedJournalQuestionSets : syncedGuidedJournalQuestionSets // ignore: cast_nullable_to_non_nullable
as List<GuidedJournalQuestionSetDto>,syncedPremadeGoalGuidedJournals: null == syncedPremadeGoalGuidedJournals ? _self.syncedPremadeGoalGuidedJournals : syncedPremadeGoalGuidedJournals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoalGuidedJournalDto>,syncedChecklistItems: null == syncedChecklistItems ? _self.syncedChecklistItems : syncedChecklistItems // ignore: cast_nullable_to_non_nullable
as List<ChecklistItemDto>,syncedUserAchievements: null == syncedUserAchievements ? _self.syncedUserAchievements : syncedUserAchievements // ignore: cast_nullable_to_non_nullable
as List<UserAchievementDto>,syncedPremadeMonsters: null == syncedPremadeMonsters ? _self.syncedPremadeMonsters : syncedPremadeMonsters // ignore: cast_nullable_to_non_nullable
as List<PremadeMonsterDto>,syncedPremadeDungeons: null == syncedPremadeDungeons ? _self.syncedPremadeDungeons : syncedPremadeDungeons // ignore: cast_nullable_to_non_nullable
as List<PremadeDungeonDto>,syncedPremadeDungeonEncounters: null == syncedPremadeDungeonEncounters ? _self.syncedPremadeDungeonEncounters : syncedPremadeDungeonEncounters // ignore: cast_nullable_to_non_nullable
as List<PremadeDungeonEncounterDto>,syncedPremadeDungeonMonsters: null == syncedPremadeDungeonMonsters ? _self.syncedPremadeDungeonMonsters : syncedPremadeDungeonMonsters // ignore: cast_nullable_to_non_nullable
as List<PremadeDungeonMonsterDto>,syncedItemInstances: null == syncedItemInstances ? _self.syncedItemInstances : syncedItemInstances // ignore: cast_nullable_to_non_nullable
as List<ItemInstanceDto>,syncedInventoryEntries: null == syncedInventoryEntries ? _self.syncedInventoryEntries : syncedInventoryEntries // ignore: cast_nullable_to_non_nullable
as List<InventoryEntryDto>,syncedEquippedItems: null == syncedEquippedItems ? _self.syncedEquippedItems : syncedEquippedItems // ignore: cast_nullable_to_non_nullable
as List<EquippedItemDto>,syncedDailyShopItems: null == syncedDailyShopItems ? _self.syncedDailyShopItems : syncedDailyShopItems // ignore: cast_nullable_to_non_nullable
as List<DailyShopItemDto>,syncedWishlistItems: null == syncedWishlistItems ? _self.syncedWishlistItems : syncedWishlistItems // ignore: cast_nullable_to_non_nullable
as List<WishlistItemDto>,syncedAdventureQuests: null == syncedAdventureQuests ? _self.syncedAdventureQuests : syncedAdventureQuests // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestDto>,syncedAdventureQuestMonsters: null == syncedAdventureQuestMonsters ? _self.syncedAdventureQuestMonsters : syncedAdventureQuestMonsters // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestMonsterDto>,syncedArenaFights: null == syncedArenaFights ? _self.syncedArenaFights : syncedArenaFights // ignore: cast_nullable_to_non_nullable
as List<ArenaFightDto>,syncedDungeonFights: null == syncedDungeonFights ? _self.syncedDungeonFights : syncedDungeonFights // ignore: cast_nullable_to_non_nullable
as List<DungeonFightDto>,syncedPremadeDungeonRequiredHabits: null == syncedPremadeDungeonRequiredHabits ? _self.syncedPremadeDungeonRequiredHabits : syncedPremadeDungeonRequiredHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeDungeonRequiredHabitDto>,serverResetAtUtc: freezed == serverResetAtUtc ? _self.serverResetAtUtc : serverResetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncResponseDto].
extension SyncResponseDtoPatterns on SyncResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _SyncResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _SyncResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TaskDto> syncedTasks,  List<TimePeriodDto> syncedTimePeriods,  List<HabitUnitDto> syncedHabitUnits,  List<PremadeHabitDto> syncedPremadeHabits,  List<HabitDto> syncedHabits,  List<HabitIntervalDto> syncedHabitIntervals,  List<HabitCompletionLogDto> syncedHabitCompletionLogs,  List<HabitCompletionProjectionDto> syncedHabitCompletionProjections,  List<SoldierDto> syncedSoldiers,  List<JournalEntryDto> syncedJournalEntries,  List<GoalDto> syncedGoals,  List<UserDto> syncedUsers,  DateTime syncPerformedAtUtc,  List<GoalHabitConnectorDto> syncedGoalHabitConnectors,  List<TaskGoalConnectorDto> syncedTaskGoalConnectors,  List<PremadeGoalDto> syncedPremadeGoals,  List<PremadeTaskDto> syncedPremadeTasks,  List<PremadeGoalHabitConnectorDto> syncedPremadeGoalHabitConnectors,  List<ProjectDto> syncedProjects,  List<PremadeInfocardDto> syncedPremadeInfocards,  List<InfocardDto> syncedInfocards,  List<GuidedJournalQuestionSetDto> syncedGuidedJournalQuestionSets,  List<PremadeGoalGuidedJournalDto> syncedPremadeGoalGuidedJournals,  List<ChecklistItemDto> syncedChecklistItems,  List<UserAchievementDto> syncedUserAchievements,  List<PremadeMonsterDto> syncedPremadeMonsters,  List<PremadeDungeonDto> syncedPremadeDungeons,  List<PremadeDungeonEncounterDto> syncedPremadeDungeonEncounters,  List<PremadeDungeonMonsterDto> syncedPremadeDungeonMonsters,  List<ItemInstanceDto> syncedItemInstances,  List<InventoryEntryDto> syncedInventoryEntries,  List<EquippedItemDto> syncedEquippedItems,  List<DailyShopItemDto> syncedDailyShopItems,  List<WishlistItemDto> syncedWishlistItems,  List<AdventureQuestDto> syncedAdventureQuests,  List<AdventureQuestMonsterDto> syncedAdventureQuestMonsters,  List<ArenaFightDto> syncedArenaFights,  List<DungeonFightDto> syncedDungeonFights,  List<PremadeDungeonRequiredHabitDto> syncedPremadeDungeonRequiredHabits,  DateTime? serverResetAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncResponseDto() when $default != null:
return $default(_that.syncedTasks,_that.syncedTimePeriods,_that.syncedHabitUnits,_that.syncedPremadeHabits,_that.syncedHabits,_that.syncedHabitIntervals,_that.syncedHabitCompletionLogs,_that.syncedHabitCompletionProjections,_that.syncedSoldiers,_that.syncedJournalEntries,_that.syncedGoals,_that.syncedUsers,_that.syncPerformedAtUtc,_that.syncedGoalHabitConnectors,_that.syncedTaskGoalConnectors,_that.syncedPremadeGoals,_that.syncedPremadeTasks,_that.syncedPremadeGoalHabitConnectors,_that.syncedProjects,_that.syncedPremadeInfocards,_that.syncedInfocards,_that.syncedGuidedJournalQuestionSets,_that.syncedPremadeGoalGuidedJournals,_that.syncedChecklistItems,_that.syncedUserAchievements,_that.syncedPremadeMonsters,_that.syncedPremadeDungeons,_that.syncedPremadeDungeonEncounters,_that.syncedPremadeDungeonMonsters,_that.syncedItemInstances,_that.syncedInventoryEntries,_that.syncedEquippedItems,_that.syncedDailyShopItems,_that.syncedWishlistItems,_that.syncedAdventureQuests,_that.syncedAdventureQuestMonsters,_that.syncedArenaFights,_that.syncedDungeonFights,_that.syncedPremadeDungeonRequiredHabits,_that.serverResetAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TaskDto> syncedTasks,  List<TimePeriodDto> syncedTimePeriods,  List<HabitUnitDto> syncedHabitUnits,  List<PremadeHabitDto> syncedPremadeHabits,  List<HabitDto> syncedHabits,  List<HabitIntervalDto> syncedHabitIntervals,  List<HabitCompletionLogDto> syncedHabitCompletionLogs,  List<HabitCompletionProjectionDto> syncedHabitCompletionProjections,  List<SoldierDto> syncedSoldiers,  List<JournalEntryDto> syncedJournalEntries,  List<GoalDto> syncedGoals,  List<UserDto> syncedUsers,  DateTime syncPerformedAtUtc,  List<GoalHabitConnectorDto> syncedGoalHabitConnectors,  List<TaskGoalConnectorDto> syncedTaskGoalConnectors,  List<PremadeGoalDto> syncedPremadeGoals,  List<PremadeTaskDto> syncedPremadeTasks,  List<PremadeGoalHabitConnectorDto> syncedPremadeGoalHabitConnectors,  List<ProjectDto> syncedProjects,  List<PremadeInfocardDto> syncedPremadeInfocards,  List<InfocardDto> syncedInfocards,  List<GuidedJournalQuestionSetDto> syncedGuidedJournalQuestionSets,  List<PremadeGoalGuidedJournalDto> syncedPremadeGoalGuidedJournals,  List<ChecklistItemDto> syncedChecklistItems,  List<UserAchievementDto> syncedUserAchievements,  List<PremadeMonsterDto> syncedPremadeMonsters,  List<PremadeDungeonDto> syncedPremadeDungeons,  List<PremadeDungeonEncounterDto> syncedPremadeDungeonEncounters,  List<PremadeDungeonMonsterDto> syncedPremadeDungeonMonsters,  List<ItemInstanceDto> syncedItemInstances,  List<InventoryEntryDto> syncedInventoryEntries,  List<EquippedItemDto> syncedEquippedItems,  List<DailyShopItemDto> syncedDailyShopItems,  List<WishlistItemDto> syncedWishlistItems,  List<AdventureQuestDto> syncedAdventureQuests,  List<AdventureQuestMonsterDto> syncedAdventureQuestMonsters,  List<ArenaFightDto> syncedArenaFights,  List<DungeonFightDto> syncedDungeonFights,  List<PremadeDungeonRequiredHabitDto> syncedPremadeDungeonRequiredHabits,  DateTime? serverResetAtUtc)  $default,) {final _that = this;
switch (_that) {
case _SyncResponseDto():
return $default(_that.syncedTasks,_that.syncedTimePeriods,_that.syncedHabitUnits,_that.syncedPremadeHabits,_that.syncedHabits,_that.syncedHabitIntervals,_that.syncedHabitCompletionLogs,_that.syncedHabitCompletionProjections,_that.syncedSoldiers,_that.syncedJournalEntries,_that.syncedGoals,_that.syncedUsers,_that.syncPerformedAtUtc,_that.syncedGoalHabitConnectors,_that.syncedTaskGoalConnectors,_that.syncedPremadeGoals,_that.syncedPremadeTasks,_that.syncedPremadeGoalHabitConnectors,_that.syncedProjects,_that.syncedPremadeInfocards,_that.syncedInfocards,_that.syncedGuidedJournalQuestionSets,_that.syncedPremadeGoalGuidedJournals,_that.syncedChecklistItems,_that.syncedUserAchievements,_that.syncedPremadeMonsters,_that.syncedPremadeDungeons,_that.syncedPremadeDungeonEncounters,_that.syncedPremadeDungeonMonsters,_that.syncedItemInstances,_that.syncedInventoryEntries,_that.syncedEquippedItems,_that.syncedDailyShopItems,_that.syncedWishlistItems,_that.syncedAdventureQuests,_that.syncedAdventureQuestMonsters,_that.syncedArenaFights,_that.syncedDungeonFights,_that.syncedPremadeDungeonRequiredHabits,_that.serverResetAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TaskDto> syncedTasks,  List<TimePeriodDto> syncedTimePeriods,  List<HabitUnitDto> syncedHabitUnits,  List<PremadeHabitDto> syncedPremadeHabits,  List<HabitDto> syncedHabits,  List<HabitIntervalDto> syncedHabitIntervals,  List<HabitCompletionLogDto> syncedHabitCompletionLogs,  List<HabitCompletionProjectionDto> syncedHabitCompletionProjections,  List<SoldierDto> syncedSoldiers,  List<JournalEntryDto> syncedJournalEntries,  List<GoalDto> syncedGoals,  List<UserDto> syncedUsers,  DateTime syncPerformedAtUtc,  List<GoalHabitConnectorDto> syncedGoalHabitConnectors,  List<TaskGoalConnectorDto> syncedTaskGoalConnectors,  List<PremadeGoalDto> syncedPremadeGoals,  List<PremadeTaskDto> syncedPremadeTasks,  List<PremadeGoalHabitConnectorDto> syncedPremadeGoalHabitConnectors,  List<ProjectDto> syncedProjects,  List<PremadeInfocardDto> syncedPremadeInfocards,  List<InfocardDto> syncedInfocards,  List<GuidedJournalQuestionSetDto> syncedGuidedJournalQuestionSets,  List<PremadeGoalGuidedJournalDto> syncedPremadeGoalGuidedJournals,  List<ChecklistItemDto> syncedChecklistItems,  List<UserAchievementDto> syncedUserAchievements,  List<PremadeMonsterDto> syncedPremadeMonsters,  List<PremadeDungeonDto> syncedPremadeDungeons,  List<PremadeDungeonEncounterDto> syncedPremadeDungeonEncounters,  List<PremadeDungeonMonsterDto> syncedPremadeDungeonMonsters,  List<ItemInstanceDto> syncedItemInstances,  List<InventoryEntryDto> syncedInventoryEntries,  List<EquippedItemDto> syncedEquippedItems,  List<DailyShopItemDto> syncedDailyShopItems,  List<WishlistItemDto> syncedWishlistItems,  List<AdventureQuestDto> syncedAdventureQuests,  List<AdventureQuestMonsterDto> syncedAdventureQuestMonsters,  List<ArenaFightDto> syncedArenaFights,  List<DungeonFightDto> syncedDungeonFights,  List<PremadeDungeonRequiredHabitDto> syncedPremadeDungeonRequiredHabits,  DateTime? serverResetAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _SyncResponseDto() when $default != null:
return $default(_that.syncedTasks,_that.syncedTimePeriods,_that.syncedHabitUnits,_that.syncedPremadeHabits,_that.syncedHabits,_that.syncedHabitIntervals,_that.syncedHabitCompletionLogs,_that.syncedHabitCompletionProjections,_that.syncedSoldiers,_that.syncedJournalEntries,_that.syncedGoals,_that.syncedUsers,_that.syncPerformedAtUtc,_that.syncedGoalHabitConnectors,_that.syncedTaskGoalConnectors,_that.syncedPremadeGoals,_that.syncedPremadeTasks,_that.syncedPremadeGoalHabitConnectors,_that.syncedProjects,_that.syncedPremadeInfocards,_that.syncedInfocards,_that.syncedGuidedJournalQuestionSets,_that.syncedPremadeGoalGuidedJournals,_that.syncedChecklistItems,_that.syncedUserAchievements,_that.syncedPremadeMonsters,_that.syncedPremadeDungeons,_that.syncedPremadeDungeonEncounters,_that.syncedPremadeDungeonMonsters,_that.syncedItemInstances,_that.syncedInventoryEntries,_that.syncedEquippedItems,_that.syncedDailyShopItems,_that.syncedWishlistItems,_that.syncedAdventureQuests,_that.syncedAdventureQuestMonsters,_that.syncedArenaFights,_that.syncedDungeonFights,_that.syncedPremadeDungeonRequiredHabits,_that.serverResetAtUtc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncResponseDto implements SyncResponseDto {
  const _SyncResponseDto({required final  List<TaskDto> syncedTasks, required final  List<TimePeriodDto> syncedTimePeriods, required final  List<HabitUnitDto> syncedHabitUnits, required final  List<PremadeHabitDto> syncedPremadeHabits, required final  List<HabitDto> syncedHabits, required final  List<HabitIntervalDto> syncedHabitIntervals, required final  List<HabitCompletionLogDto> syncedHabitCompletionLogs, required final  List<HabitCompletionProjectionDto> syncedHabitCompletionProjections, required final  List<SoldierDto> syncedSoldiers, required final  List<JournalEntryDto> syncedJournalEntries, required final  List<GoalDto> syncedGoals, required final  List<UserDto> syncedUsers, required this.syncPerformedAtUtc, required final  List<GoalHabitConnectorDto> syncedGoalHabitConnectors, required final  List<TaskGoalConnectorDto> syncedTaskGoalConnectors, required final  List<PremadeGoalDto> syncedPremadeGoals, required final  List<PremadeTaskDto> syncedPremadeTasks, required final  List<PremadeGoalHabitConnectorDto> syncedPremadeGoalHabitConnectors, required final  List<ProjectDto> syncedProjects, final  List<PremadeInfocardDto> syncedPremadeInfocards = const [], final  List<InfocardDto> syncedInfocards = const [], final  List<GuidedJournalQuestionSetDto> syncedGuidedJournalQuestionSets = const [], final  List<PremadeGoalGuidedJournalDto> syncedPremadeGoalGuidedJournals = const [], final  List<ChecklistItemDto> syncedChecklistItems = const [], final  List<UserAchievementDto> syncedUserAchievements = const [], final  List<PremadeMonsterDto> syncedPremadeMonsters = const [], final  List<PremadeDungeonDto> syncedPremadeDungeons = const [], final  List<PremadeDungeonEncounterDto> syncedPremadeDungeonEncounters = const [], final  List<PremadeDungeonMonsterDto> syncedPremadeDungeonMonsters = const [], final  List<ItemInstanceDto> syncedItemInstances = const [], final  List<InventoryEntryDto> syncedInventoryEntries = const [], final  List<EquippedItemDto> syncedEquippedItems = const [], final  List<DailyShopItemDto> syncedDailyShopItems = const [], final  List<WishlistItemDto> syncedWishlistItems = const [], final  List<AdventureQuestDto> syncedAdventureQuests = const [], final  List<AdventureQuestMonsterDto> syncedAdventureQuestMonsters = const [], final  List<ArenaFightDto> syncedArenaFights = const [], final  List<DungeonFightDto> syncedDungeonFights = const [], final  List<PremadeDungeonRequiredHabitDto> syncedPremadeDungeonRequiredHabits = const [], this.serverResetAtUtc}): _syncedTasks = syncedTasks,_syncedTimePeriods = syncedTimePeriods,_syncedHabitUnits = syncedHabitUnits,_syncedPremadeHabits = syncedPremadeHabits,_syncedHabits = syncedHabits,_syncedHabitIntervals = syncedHabitIntervals,_syncedHabitCompletionLogs = syncedHabitCompletionLogs,_syncedHabitCompletionProjections = syncedHabitCompletionProjections,_syncedSoldiers = syncedSoldiers,_syncedJournalEntries = syncedJournalEntries,_syncedGoals = syncedGoals,_syncedUsers = syncedUsers,_syncedGoalHabitConnectors = syncedGoalHabitConnectors,_syncedTaskGoalConnectors = syncedTaskGoalConnectors,_syncedPremadeGoals = syncedPremadeGoals,_syncedPremadeTasks = syncedPremadeTasks,_syncedPremadeGoalHabitConnectors = syncedPremadeGoalHabitConnectors,_syncedProjects = syncedProjects,_syncedPremadeInfocards = syncedPremadeInfocards,_syncedInfocards = syncedInfocards,_syncedGuidedJournalQuestionSets = syncedGuidedJournalQuestionSets,_syncedPremadeGoalGuidedJournals = syncedPremadeGoalGuidedJournals,_syncedChecklistItems = syncedChecklistItems,_syncedUserAchievements = syncedUserAchievements,_syncedPremadeMonsters = syncedPremadeMonsters,_syncedPremadeDungeons = syncedPremadeDungeons,_syncedPremadeDungeonEncounters = syncedPremadeDungeonEncounters,_syncedPremadeDungeonMonsters = syncedPremadeDungeonMonsters,_syncedItemInstances = syncedItemInstances,_syncedInventoryEntries = syncedInventoryEntries,_syncedEquippedItems = syncedEquippedItems,_syncedDailyShopItems = syncedDailyShopItems,_syncedWishlistItems = syncedWishlistItems,_syncedAdventureQuests = syncedAdventureQuests,_syncedAdventureQuestMonsters = syncedAdventureQuestMonsters,_syncedArenaFights = syncedArenaFights,_syncedDungeonFights = syncedDungeonFights,_syncedPremadeDungeonRequiredHabits = syncedPremadeDungeonRequiredHabits;
  factory _SyncResponseDto.fromJson(Map<String, dynamic> json) => _$SyncResponseDtoFromJson(json);

 final  List<TaskDto> _syncedTasks;
@override List<TaskDto> get syncedTasks {
  if (_syncedTasks is EqualUnmodifiableListView) return _syncedTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedTasks);
}

 final  List<TimePeriodDto> _syncedTimePeriods;
@override List<TimePeriodDto> get syncedTimePeriods {
  if (_syncedTimePeriods is EqualUnmodifiableListView) return _syncedTimePeriods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedTimePeriods);
}

 final  List<HabitUnitDto> _syncedHabitUnits;
@override List<HabitUnitDto> get syncedHabitUnits {
  if (_syncedHabitUnits is EqualUnmodifiableListView) return _syncedHabitUnits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedHabitUnits);
}

 final  List<PremadeHabitDto> _syncedPremadeHabits;
@override List<PremadeHabitDto> get syncedPremadeHabits {
  if (_syncedPremadeHabits is EqualUnmodifiableListView) return _syncedPremadeHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeHabits);
}

 final  List<HabitDto> _syncedHabits;
@override List<HabitDto> get syncedHabits {
  if (_syncedHabits is EqualUnmodifiableListView) return _syncedHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedHabits);
}

 final  List<HabitIntervalDto> _syncedHabitIntervals;
@override List<HabitIntervalDto> get syncedHabitIntervals {
  if (_syncedHabitIntervals is EqualUnmodifiableListView) return _syncedHabitIntervals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedHabitIntervals);
}

 final  List<HabitCompletionLogDto> _syncedHabitCompletionLogs;
@override List<HabitCompletionLogDto> get syncedHabitCompletionLogs {
  if (_syncedHabitCompletionLogs is EqualUnmodifiableListView) return _syncedHabitCompletionLogs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedHabitCompletionLogs);
}

 final  List<HabitCompletionProjectionDto> _syncedHabitCompletionProjections;
@override List<HabitCompletionProjectionDto> get syncedHabitCompletionProjections {
  if (_syncedHabitCompletionProjections is EqualUnmodifiableListView) return _syncedHabitCompletionProjections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedHabitCompletionProjections);
}

 final  List<SoldierDto> _syncedSoldiers;
@override List<SoldierDto> get syncedSoldiers {
  if (_syncedSoldiers is EqualUnmodifiableListView) return _syncedSoldiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedSoldiers);
}

 final  List<JournalEntryDto> _syncedJournalEntries;
@override List<JournalEntryDto> get syncedJournalEntries {
  if (_syncedJournalEntries is EqualUnmodifiableListView) return _syncedJournalEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedJournalEntries);
}

 final  List<GoalDto> _syncedGoals;
@override List<GoalDto> get syncedGoals {
  if (_syncedGoals is EqualUnmodifiableListView) return _syncedGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedGoals);
}

 final  List<UserDto> _syncedUsers;
@override List<UserDto> get syncedUsers {
  if (_syncedUsers is EqualUnmodifiableListView) return _syncedUsers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedUsers);
}

@override final  DateTime syncPerformedAtUtc;
 final  List<GoalHabitConnectorDto> _syncedGoalHabitConnectors;
@override List<GoalHabitConnectorDto> get syncedGoalHabitConnectors {
  if (_syncedGoalHabitConnectors is EqualUnmodifiableListView) return _syncedGoalHabitConnectors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedGoalHabitConnectors);
}

 final  List<TaskGoalConnectorDto> _syncedTaskGoalConnectors;
@override List<TaskGoalConnectorDto> get syncedTaskGoalConnectors {
  if (_syncedTaskGoalConnectors is EqualUnmodifiableListView) return _syncedTaskGoalConnectors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedTaskGoalConnectors);
}

 final  List<PremadeGoalDto> _syncedPremadeGoals;
@override List<PremadeGoalDto> get syncedPremadeGoals {
  if (_syncedPremadeGoals is EqualUnmodifiableListView) return _syncedPremadeGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeGoals);
}

 final  List<PremadeTaskDto> _syncedPremadeTasks;
@override List<PremadeTaskDto> get syncedPremadeTasks {
  if (_syncedPremadeTasks is EqualUnmodifiableListView) return _syncedPremadeTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeTasks);
}

 final  List<PremadeGoalHabitConnectorDto> _syncedPremadeGoalHabitConnectors;
@override List<PremadeGoalHabitConnectorDto> get syncedPremadeGoalHabitConnectors {
  if (_syncedPremadeGoalHabitConnectors is EqualUnmodifiableListView) return _syncedPremadeGoalHabitConnectors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeGoalHabitConnectors);
}

 final  List<ProjectDto> _syncedProjects;
@override List<ProjectDto> get syncedProjects {
  if (_syncedProjects is EqualUnmodifiableListView) return _syncedProjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedProjects);
}

 final  List<PremadeInfocardDto> _syncedPremadeInfocards;
@override@JsonKey() List<PremadeInfocardDto> get syncedPremadeInfocards {
  if (_syncedPremadeInfocards is EqualUnmodifiableListView) return _syncedPremadeInfocards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeInfocards);
}

 final  List<InfocardDto> _syncedInfocards;
@override@JsonKey() List<InfocardDto> get syncedInfocards {
  if (_syncedInfocards is EqualUnmodifiableListView) return _syncedInfocards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedInfocards);
}

 final  List<GuidedJournalQuestionSetDto> _syncedGuidedJournalQuestionSets;
@override@JsonKey() List<GuidedJournalQuestionSetDto> get syncedGuidedJournalQuestionSets {
  if (_syncedGuidedJournalQuestionSets is EqualUnmodifiableListView) return _syncedGuidedJournalQuestionSets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedGuidedJournalQuestionSets);
}

 final  List<PremadeGoalGuidedJournalDto> _syncedPremadeGoalGuidedJournals;
@override@JsonKey() List<PremadeGoalGuidedJournalDto> get syncedPremadeGoalGuidedJournals {
  if (_syncedPremadeGoalGuidedJournals is EqualUnmodifiableListView) return _syncedPremadeGoalGuidedJournals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeGoalGuidedJournals);
}

 final  List<ChecklistItemDto> _syncedChecklistItems;
@override@JsonKey() List<ChecklistItemDto> get syncedChecklistItems {
  if (_syncedChecklistItems is EqualUnmodifiableListView) return _syncedChecklistItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedChecklistItems);
}

 final  List<UserAchievementDto> _syncedUserAchievements;
@override@JsonKey() List<UserAchievementDto> get syncedUserAchievements {
  if (_syncedUserAchievements is EqualUnmodifiableListView) return _syncedUserAchievements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedUserAchievements);
}

 final  List<PremadeMonsterDto> _syncedPremadeMonsters;
@override@JsonKey() List<PremadeMonsterDto> get syncedPremadeMonsters {
  if (_syncedPremadeMonsters is EqualUnmodifiableListView) return _syncedPremadeMonsters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeMonsters);
}

 final  List<PremadeDungeonDto> _syncedPremadeDungeons;
@override@JsonKey() List<PremadeDungeonDto> get syncedPremadeDungeons {
  if (_syncedPremadeDungeons is EqualUnmodifiableListView) return _syncedPremadeDungeons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeDungeons);
}

 final  List<PremadeDungeonEncounterDto> _syncedPremadeDungeonEncounters;
@override@JsonKey() List<PremadeDungeonEncounterDto> get syncedPremadeDungeonEncounters {
  if (_syncedPremadeDungeonEncounters is EqualUnmodifiableListView) return _syncedPremadeDungeonEncounters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeDungeonEncounters);
}

 final  List<PremadeDungeonMonsterDto> _syncedPremadeDungeonMonsters;
@override@JsonKey() List<PremadeDungeonMonsterDto> get syncedPremadeDungeonMonsters {
  if (_syncedPremadeDungeonMonsters is EqualUnmodifiableListView) return _syncedPremadeDungeonMonsters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeDungeonMonsters);
}

 final  List<ItemInstanceDto> _syncedItemInstances;
@override@JsonKey() List<ItemInstanceDto> get syncedItemInstances {
  if (_syncedItemInstances is EqualUnmodifiableListView) return _syncedItemInstances;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedItemInstances);
}

 final  List<InventoryEntryDto> _syncedInventoryEntries;
@override@JsonKey() List<InventoryEntryDto> get syncedInventoryEntries {
  if (_syncedInventoryEntries is EqualUnmodifiableListView) return _syncedInventoryEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedInventoryEntries);
}

 final  List<EquippedItemDto> _syncedEquippedItems;
@override@JsonKey() List<EquippedItemDto> get syncedEquippedItems {
  if (_syncedEquippedItems is EqualUnmodifiableListView) return _syncedEquippedItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedEquippedItems);
}

 final  List<DailyShopItemDto> _syncedDailyShopItems;
@override@JsonKey() List<DailyShopItemDto> get syncedDailyShopItems {
  if (_syncedDailyShopItems is EqualUnmodifiableListView) return _syncedDailyShopItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedDailyShopItems);
}

 final  List<WishlistItemDto> _syncedWishlistItems;
@override@JsonKey() List<WishlistItemDto> get syncedWishlistItems {
  if (_syncedWishlistItems is EqualUnmodifiableListView) return _syncedWishlistItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedWishlistItems);
}

 final  List<AdventureQuestDto> _syncedAdventureQuests;
@override@JsonKey() List<AdventureQuestDto> get syncedAdventureQuests {
  if (_syncedAdventureQuests is EqualUnmodifiableListView) return _syncedAdventureQuests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedAdventureQuests);
}

 final  List<AdventureQuestMonsterDto> _syncedAdventureQuestMonsters;
@override@JsonKey() List<AdventureQuestMonsterDto> get syncedAdventureQuestMonsters {
  if (_syncedAdventureQuestMonsters is EqualUnmodifiableListView) return _syncedAdventureQuestMonsters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedAdventureQuestMonsters);
}

 final  List<ArenaFightDto> _syncedArenaFights;
@override@JsonKey() List<ArenaFightDto> get syncedArenaFights {
  if (_syncedArenaFights is EqualUnmodifiableListView) return _syncedArenaFights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedArenaFights);
}

 final  List<DungeonFightDto> _syncedDungeonFights;
@override@JsonKey() List<DungeonFightDto> get syncedDungeonFights {
  if (_syncedDungeonFights is EqualUnmodifiableListView) return _syncedDungeonFights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedDungeonFights);
}

 final  List<PremadeDungeonRequiredHabitDto> _syncedPremadeDungeonRequiredHabits;
@override@JsonKey() List<PremadeDungeonRequiredHabitDto> get syncedPremadeDungeonRequiredHabits {
  if (_syncedPremadeDungeonRequiredHabits is EqualUnmodifiableListView) return _syncedPremadeDungeonRequiredHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncedPremadeDungeonRequiredHabits);
}

// Server's ResetAt in UTC, null if never reset. Client mirrors this
// into lastResetAtUtc after every successful sync so the next
// clientResetAtUtc matches the server.
@override final  DateTime? serverResetAtUtc;

/// Create a copy of SyncResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncResponseDtoCopyWith<_SyncResponseDto> get copyWith => __$SyncResponseDtoCopyWithImpl<_SyncResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncResponseDto&&const DeepCollectionEquality().equals(other._syncedTasks, _syncedTasks)&&const DeepCollectionEquality().equals(other._syncedTimePeriods, _syncedTimePeriods)&&const DeepCollectionEquality().equals(other._syncedHabitUnits, _syncedHabitUnits)&&const DeepCollectionEquality().equals(other._syncedPremadeHabits, _syncedPremadeHabits)&&const DeepCollectionEquality().equals(other._syncedHabits, _syncedHabits)&&const DeepCollectionEquality().equals(other._syncedHabitIntervals, _syncedHabitIntervals)&&const DeepCollectionEquality().equals(other._syncedHabitCompletionLogs, _syncedHabitCompletionLogs)&&const DeepCollectionEquality().equals(other._syncedHabitCompletionProjections, _syncedHabitCompletionProjections)&&const DeepCollectionEquality().equals(other._syncedSoldiers, _syncedSoldiers)&&const DeepCollectionEquality().equals(other._syncedJournalEntries, _syncedJournalEntries)&&const DeepCollectionEquality().equals(other._syncedGoals, _syncedGoals)&&const DeepCollectionEquality().equals(other._syncedUsers, _syncedUsers)&&(identical(other.syncPerformedAtUtc, syncPerformedAtUtc) || other.syncPerformedAtUtc == syncPerformedAtUtc)&&const DeepCollectionEquality().equals(other._syncedGoalHabitConnectors, _syncedGoalHabitConnectors)&&const DeepCollectionEquality().equals(other._syncedTaskGoalConnectors, _syncedTaskGoalConnectors)&&const DeepCollectionEquality().equals(other._syncedPremadeGoals, _syncedPremadeGoals)&&const DeepCollectionEquality().equals(other._syncedPremadeTasks, _syncedPremadeTasks)&&const DeepCollectionEquality().equals(other._syncedPremadeGoalHabitConnectors, _syncedPremadeGoalHabitConnectors)&&const DeepCollectionEquality().equals(other._syncedProjects, _syncedProjects)&&const DeepCollectionEquality().equals(other._syncedPremadeInfocards, _syncedPremadeInfocards)&&const DeepCollectionEquality().equals(other._syncedInfocards, _syncedInfocards)&&const DeepCollectionEquality().equals(other._syncedGuidedJournalQuestionSets, _syncedGuidedJournalQuestionSets)&&const DeepCollectionEquality().equals(other._syncedPremadeGoalGuidedJournals, _syncedPremadeGoalGuidedJournals)&&const DeepCollectionEquality().equals(other._syncedChecklistItems, _syncedChecklistItems)&&const DeepCollectionEquality().equals(other._syncedUserAchievements, _syncedUserAchievements)&&const DeepCollectionEquality().equals(other._syncedPremadeMonsters, _syncedPremadeMonsters)&&const DeepCollectionEquality().equals(other._syncedPremadeDungeons, _syncedPremadeDungeons)&&const DeepCollectionEquality().equals(other._syncedPremadeDungeonEncounters, _syncedPremadeDungeonEncounters)&&const DeepCollectionEquality().equals(other._syncedPremadeDungeonMonsters, _syncedPremadeDungeonMonsters)&&const DeepCollectionEquality().equals(other._syncedItemInstances, _syncedItemInstances)&&const DeepCollectionEquality().equals(other._syncedInventoryEntries, _syncedInventoryEntries)&&const DeepCollectionEquality().equals(other._syncedEquippedItems, _syncedEquippedItems)&&const DeepCollectionEquality().equals(other._syncedDailyShopItems, _syncedDailyShopItems)&&const DeepCollectionEquality().equals(other._syncedWishlistItems, _syncedWishlistItems)&&const DeepCollectionEquality().equals(other._syncedAdventureQuests, _syncedAdventureQuests)&&const DeepCollectionEquality().equals(other._syncedAdventureQuestMonsters, _syncedAdventureQuestMonsters)&&const DeepCollectionEquality().equals(other._syncedArenaFights, _syncedArenaFights)&&const DeepCollectionEquality().equals(other._syncedDungeonFights, _syncedDungeonFights)&&const DeepCollectionEquality().equals(other._syncedPremadeDungeonRequiredHabits, _syncedPremadeDungeonRequiredHabits)&&(identical(other.serverResetAtUtc, serverResetAtUtc) || other.serverResetAtUtc == serverResetAtUtc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_syncedTasks),const DeepCollectionEquality().hash(_syncedTimePeriods),const DeepCollectionEquality().hash(_syncedHabitUnits),const DeepCollectionEquality().hash(_syncedPremadeHabits),const DeepCollectionEquality().hash(_syncedHabits),const DeepCollectionEquality().hash(_syncedHabitIntervals),const DeepCollectionEquality().hash(_syncedHabitCompletionLogs),const DeepCollectionEquality().hash(_syncedHabitCompletionProjections),const DeepCollectionEquality().hash(_syncedSoldiers),const DeepCollectionEquality().hash(_syncedJournalEntries),const DeepCollectionEquality().hash(_syncedGoals),const DeepCollectionEquality().hash(_syncedUsers),syncPerformedAtUtc,const DeepCollectionEquality().hash(_syncedGoalHabitConnectors),const DeepCollectionEquality().hash(_syncedTaskGoalConnectors),const DeepCollectionEquality().hash(_syncedPremadeGoals),const DeepCollectionEquality().hash(_syncedPremadeTasks),const DeepCollectionEquality().hash(_syncedPremadeGoalHabitConnectors),const DeepCollectionEquality().hash(_syncedProjects),const DeepCollectionEquality().hash(_syncedPremadeInfocards),const DeepCollectionEquality().hash(_syncedInfocards),const DeepCollectionEquality().hash(_syncedGuidedJournalQuestionSets),const DeepCollectionEquality().hash(_syncedPremadeGoalGuidedJournals),const DeepCollectionEquality().hash(_syncedChecklistItems),const DeepCollectionEquality().hash(_syncedUserAchievements),const DeepCollectionEquality().hash(_syncedPremadeMonsters),const DeepCollectionEquality().hash(_syncedPremadeDungeons),const DeepCollectionEquality().hash(_syncedPremadeDungeonEncounters),const DeepCollectionEquality().hash(_syncedPremadeDungeonMonsters),const DeepCollectionEquality().hash(_syncedItemInstances),const DeepCollectionEquality().hash(_syncedInventoryEntries),const DeepCollectionEquality().hash(_syncedEquippedItems),const DeepCollectionEquality().hash(_syncedDailyShopItems),const DeepCollectionEquality().hash(_syncedWishlistItems),const DeepCollectionEquality().hash(_syncedAdventureQuests),const DeepCollectionEquality().hash(_syncedAdventureQuestMonsters),const DeepCollectionEquality().hash(_syncedArenaFights),const DeepCollectionEquality().hash(_syncedDungeonFights),const DeepCollectionEquality().hash(_syncedPremadeDungeonRequiredHabits),serverResetAtUtc]);

@override
String toString() {
  return 'SyncResponseDto(syncedTasks: $syncedTasks, syncedTimePeriods: $syncedTimePeriods, syncedHabitUnits: $syncedHabitUnits, syncedPremadeHabits: $syncedPremadeHabits, syncedHabits: $syncedHabits, syncedHabitIntervals: $syncedHabitIntervals, syncedHabitCompletionLogs: $syncedHabitCompletionLogs, syncedHabitCompletionProjections: $syncedHabitCompletionProjections, syncedSoldiers: $syncedSoldiers, syncedJournalEntries: $syncedJournalEntries, syncedGoals: $syncedGoals, syncedUsers: $syncedUsers, syncPerformedAtUtc: $syncPerformedAtUtc, syncedGoalHabitConnectors: $syncedGoalHabitConnectors, syncedTaskGoalConnectors: $syncedTaskGoalConnectors, syncedPremadeGoals: $syncedPremadeGoals, syncedPremadeTasks: $syncedPremadeTasks, syncedPremadeGoalHabitConnectors: $syncedPremadeGoalHabitConnectors, syncedProjects: $syncedProjects, syncedPremadeInfocards: $syncedPremadeInfocards, syncedInfocards: $syncedInfocards, syncedGuidedJournalQuestionSets: $syncedGuidedJournalQuestionSets, syncedPremadeGoalGuidedJournals: $syncedPremadeGoalGuidedJournals, syncedChecklistItems: $syncedChecklistItems, syncedUserAchievements: $syncedUserAchievements, syncedPremadeMonsters: $syncedPremadeMonsters, syncedPremadeDungeons: $syncedPremadeDungeons, syncedPremadeDungeonEncounters: $syncedPremadeDungeonEncounters, syncedPremadeDungeonMonsters: $syncedPremadeDungeonMonsters, syncedItemInstances: $syncedItemInstances, syncedInventoryEntries: $syncedInventoryEntries, syncedEquippedItems: $syncedEquippedItems, syncedDailyShopItems: $syncedDailyShopItems, syncedWishlistItems: $syncedWishlistItems, syncedAdventureQuests: $syncedAdventureQuests, syncedAdventureQuestMonsters: $syncedAdventureQuestMonsters, syncedArenaFights: $syncedArenaFights, syncedDungeonFights: $syncedDungeonFights, syncedPremadeDungeonRequiredHabits: $syncedPremadeDungeonRequiredHabits, serverResetAtUtc: $serverResetAtUtc)';
}


}

/// @nodoc
abstract mixin class _$SyncResponseDtoCopyWith<$Res> implements $SyncResponseDtoCopyWith<$Res> {
  factory _$SyncResponseDtoCopyWith(_SyncResponseDto value, $Res Function(_SyncResponseDto) _then) = __$SyncResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<TaskDto> syncedTasks, List<TimePeriodDto> syncedTimePeriods, List<HabitUnitDto> syncedHabitUnits, List<PremadeHabitDto> syncedPremadeHabits, List<HabitDto> syncedHabits, List<HabitIntervalDto> syncedHabitIntervals, List<HabitCompletionLogDto> syncedHabitCompletionLogs, List<HabitCompletionProjectionDto> syncedHabitCompletionProjections, List<SoldierDto> syncedSoldiers, List<JournalEntryDto> syncedJournalEntries, List<GoalDto> syncedGoals, List<UserDto> syncedUsers, DateTime syncPerformedAtUtc, List<GoalHabitConnectorDto> syncedGoalHabitConnectors, List<TaskGoalConnectorDto> syncedTaskGoalConnectors, List<PremadeGoalDto> syncedPremadeGoals, List<PremadeTaskDto> syncedPremadeTasks, List<PremadeGoalHabitConnectorDto> syncedPremadeGoalHabitConnectors, List<ProjectDto> syncedProjects, List<PremadeInfocardDto> syncedPremadeInfocards, List<InfocardDto> syncedInfocards, List<GuidedJournalQuestionSetDto> syncedGuidedJournalQuestionSets, List<PremadeGoalGuidedJournalDto> syncedPremadeGoalGuidedJournals, List<ChecklistItemDto> syncedChecklistItems, List<UserAchievementDto> syncedUserAchievements, List<PremadeMonsterDto> syncedPremadeMonsters, List<PremadeDungeonDto> syncedPremadeDungeons, List<PremadeDungeonEncounterDto> syncedPremadeDungeonEncounters, List<PremadeDungeonMonsterDto> syncedPremadeDungeonMonsters, List<ItemInstanceDto> syncedItemInstances, List<InventoryEntryDto> syncedInventoryEntries, List<EquippedItemDto> syncedEquippedItems, List<DailyShopItemDto> syncedDailyShopItems, List<WishlistItemDto> syncedWishlistItems, List<AdventureQuestDto> syncedAdventureQuests, List<AdventureQuestMonsterDto> syncedAdventureQuestMonsters, List<ArenaFightDto> syncedArenaFights, List<DungeonFightDto> syncedDungeonFights, List<PremadeDungeonRequiredHabitDto> syncedPremadeDungeonRequiredHabits, DateTime? serverResetAtUtc
});




}
/// @nodoc
class __$SyncResponseDtoCopyWithImpl<$Res>
    implements _$SyncResponseDtoCopyWith<$Res> {
  __$SyncResponseDtoCopyWithImpl(this._self, this._then);

  final _SyncResponseDto _self;
  final $Res Function(_SyncResponseDto) _then;

/// Create a copy of SyncResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? syncedTasks = null,Object? syncedTimePeriods = null,Object? syncedHabitUnits = null,Object? syncedPremadeHabits = null,Object? syncedHabits = null,Object? syncedHabitIntervals = null,Object? syncedHabitCompletionLogs = null,Object? syncedHabitCompletionProjections = null,Object? syncedSoldiers = null,Object? syncedJournalEntries = null,Object? syncedGoals = null,Object? syncedUsers = null,Object? syncPerformedAtUtc = null,Object? syncedGoalHabitConnectors = null,Object? syncedTaskGoalConnectors = null,Object? syncedPremadeGoals = null,Object? syncedPremadeTasks = null,Object? syncedPremadeGoalHabitConnectors = null,Object? syncedProjects = null,Object? syncedPremadeInfocards = null,Object? syncedInfocards = null,Object? syncedGuidedJournalQuestionSets = null,Object? syncedPremadeGoalGuidedJournals = null,Object? syncedChecklistItems = null,Object? syncedUserAchievements = null,Object? syncedPremadeMonsters = null,Object? syncedPremadeDungeons = null,Object? syncedPremadeDungeonEncounters = null,Object? syncedPremadeDungeonMonsters = null,Object? syncedItemInstances = null,Object? syncedInventoryEntries = null,Object? syncedEquippedItems = null,Object? syncedDailyShopItems = null,Object? syncedWishlistItems = null,Object? syncedAdventureQuests = null,Object? syncedAdventureQuestMonsters = null,Object? syncedArenaFights = null,Object? syncedDungeonFights = null,Object? syncedPremadeDungeonRequiredHabits = null,Object? serverResetAtUtc = freezed,}) {
  return _then(_SyncResponseDto(
syncedTasks: null == syncedTasks ? _self._syncedTasks : syncedTasks // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,syncedTimePeriods: null == syncedTimePeriods ? _self._syncedTimePeriods : syncedTimePeriods // ignore: cast_nullable_to_non_nullable
as List<TimePeriodDto>,syncedHabitUnits: null == syncedHabitUnits ? _self._syncedHabitUnits : syncedHabitUnits // ignore: cast_nullable_to_non_nullable
as List<HabitUnitDto>,syncedPremadeHabits: null == syncedPremadeHabits ? _self._syncedPremadeHabits : syncedPremadeHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeHabitDto>,syncedHabits: null == syncedHabits ? _self._syncedHabits : syncedHabits // ignore: cast_nullable_to_non_nullable
as List<HabitDto>,syncedHabitIntervals: null == syncedHabitIntervals ? _self._syncedHabitIntervals : syncedHabitIntervals // ignore: cast_nullable_to_non_nullable
as List<HabitIntervalDto>,syncedHabitCompletionLogs: null == syncedHabitCompletionLogs ? _self._syncedHabitCompletionLogs : syncedHabitCompletionLogs // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionLogDto>,syncedHabitCompletionProjections: null == syncedHabitCompletionProjections ? _self._syncedHabitCompletionProjections : syncedHabitCompletionProjections // ignore: cast_nullable_to_non_nullable
as List<HabitCompletionProjectionDto>,syncedSoldiers: null == syncedSoldiers ? _self._syncedSoldiers : syncedSoldiers // ignore: cast_nullable_to_non_nullable
as List<SoldierDto>,syncedJournalEntries: null == syncedJournalEntries ? _self._syncedJournalEntries : syncedJournalEntries // ignore: cast_nullable_to_non_nullable
as List<JournalEntryDto>,syncedGoals: null == syncedGoals ? _self._syncedGoals : syncedGoals // ignore: cast_nullable_to_non_nullable
as List<GoalDto>,syncedUsers: null == syncedUsers ? _self._syncedUsers : syncedUsers // ignore: cast_nullable_to_non_nullable
as List<UserDto>,syncPerformedAtUtc: null == syncPerformedAtUtc ? _self.syncPerformedAtUtc : syncPerformedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime,syncedGoalHabitConnectors: null == syncedGoalHabitConnectors ? _self._syncedGoalHabitConnectors : syncedGoalHabitConnectors // ignore: cast_nullable_to_non_nullable
as List<GoalHabitConnectorDto>,syncedTaskGoalConnectors: null == syncedTaskGoalConnectors ? _self._syncedTaskGoalConnectors : syncedTaskGoalConnectors // ignore: cast_nullable_to_non_nullable
as List<TaskGoalConnectorDto>,syncedPremadeGoals: null == syncedPremadeGoals ? _self._syncedPremadeGoals : syncedPremadeGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoalDto>,syncedPremadeTasks: null == syncedPremadeTasks ? _self._syncedPremadeTasks : syncedPremadeTasks // ignore: cast_nullable_to_non_nullable
as List<PremadeTaskDto>,syncedPremadeGoalHabitConnectors: null == syncedPremadeGoalHabitConnectors ? _self._syncedPremadeGoalHabitConnectors : syncedPremadeGoalHabitConnectors // ignore: cast_nullable_to_non_nullable
as List<PremadeGoalHabitConnectorDto>,syncedProjects: null == syncedProjects ? _self._syncedProjects : syncedProjects // ignore: cast_nullable_to_non_nullable
as List<ProjectDto>,syncedPremadeInfocards: null == syncedPremadeInfocards ? _self._syncedPremadeInfocards : syncedPremadeInfocards // ignore: cast_nullable_to_non_nullable
as List<PremadeInfocardDto>,syncedInfocards: null == syncedInfocards ? _self._syncedInfocards : syncedInfocards // ignore: cast_nullable_to_non_nullable
as List<InfocardDto>,syncedGuidedJournalQuestionSets: null == syncedGuidedJournalQuestionSets ? _self._syncedGuidedJournalQuestionSets : syncedGuidedJournalQuestionSets // ignore: cast_nullable_to_non_nullable
as List<GuidedJournalQuestionSetDto>,syncedPremadeGoalGuidedJournals: null == syncedPremadeGoalGuidedJournals ? _self._syncedPremadeGoalGuidedJournals : syncedPremadeGoalGuidedJournals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoalGuidedJournalDto>,syncedChecklistItems: null == syncedChecklistItems ? _self._syncedChecklistItems : syncedChecklistItems // ignore: cast_nullable_to_non_nullable
as List<ChecklistItemDto>,syncedUserAchievements: null == syncedUserAchievements ? _self._syncedUserAchievements : syncedUserAchievements // ignore: cast_nullable_to_non_nullable
as List<UserAchievementDto>,syncedPremadeMonsters: null == syncedPremadeMonsters ? _self._syncedPremadeMonsters : syncedPremadeMonsters // ignore: cast_nullable_to_non_nullable
as List<PremadeMonsterDto>,syncedPremadeDungeons: null == syncedPremadeDungeons ? _self._syncedPremadeDungeons : syncedPremadeDungeons // ignore: cast_nullable_to_non_nullable
as List<PremadeDungeonDto>,syncedPremadeDungeonEncounters: null == syncedPremadeDungeonEncounters ? _self._syncedPremadeDungeonEncounters : syncedPremadeDungeonEncounters // ignore: cast_nullable_to_non_nullable
as List<PremadeDungeonEncounterDto>,syncedPremadeDungeonMonsters: null == syncedPremadeDungeonMonsters ? _self._syncedPremadeDungeonMonsters : syncedPremadeDungeonMonsters // ignore: cast_nullable_to_non_nullable
as List<PremadeDungeonMonsterDto>,syncedItemInstances: null == syncedItemInstances ? _self._syncedItemInstances : syncedItemInstances // ignore: cast_nullable_to_non_nullable
as List<ItemInstanceDto>,syncedInventoryEntries: null == syncedInventoryEntries ? _self._syncedInventoryEntries : syncedInventoryEntries // ignore: cast_nullable_to_non_nullable
as List<InventoryEntryDto>,syncedEquippedItems: null == syncedEquippedItems ? _self._syncedEquippedItems : syncedEquippedItems // ignore: cast_nullable_to_non_nullable
as List<EquippedItemDto>,syncedDailyShopItems: null == syncedDailyShopItems ? _self._syncedDailyShopItems : syncedDailyShopItems // ignore: cast_nullable_to_non_nullable
as List<DailyShopItemDto>,syncedWishlistItems: null == syncedWishlistItems ? _self._syncedWishlistItems : syncedWishlistItems // ignore: cast_nullable_to_non_nullable
as List<WishlistItemDto>,syncedAdventureQuests: null == syncedAdventureQuests ? _self._syncedAdventureQuests : syncedAdventureQuests // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestDto>,syncedAdventureQuestMonsters: null == syncedAdventureQuestMonsters ? _self._syncedAdventureQuestMonsters : syncedAdventureQuestMonsters // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestMonsterDto>,syncedArenaFights: null == syncedArenaFights ? _self._syncedArenaFights : syncedArenaFights // ignore: cast_nullable_to_non_nullable
as List<ArenaFightDto>,syncedDungeonFights: null == syncedDungeonFights ? _self._syncedDungeonFights : syncedDungeonFights // ignore: cast_nullable_to_non_nullable
as List<DungeonFightDto>,syncedPremadeDungeonRequiredHabits: null == syncedPremadeDungeonRequiredHabits ? _self._syncedPremadeDungeonRequiredHabits : syncedPremadeDungeonRequiredHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeDungeonRequiredHabitDto>,serverResetAtUtc: freezed == serverResetAtUtc ? _self.serverResetAtUtc : serverResetAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
