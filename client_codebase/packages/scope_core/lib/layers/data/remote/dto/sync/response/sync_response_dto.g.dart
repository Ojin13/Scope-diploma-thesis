// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncResponseDto _$SyncResponseDtoFromJson(
  Map<String, dynamic> json,
) => _SyncResponseDto(
  syncedTasks: (json['syncedTasks'] as List<dynamic>)
      .map((e) => TaskDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedTimePeriods: (json['syncedTimePeriods'] as List<dynamic>)
      .map((e) => TimePeriodDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedHabitUnits: (json['syncedHabitUnits'] as List<dynamic>)
      .map((e) => HabitUnitDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedPremadeHabits: (json['syncedPremadeHabits'] as List<dynamic>)
      .map((e) => PremadeHabitDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedHabits: (json['syncedHabits'] as List<dynamic>)
      .map((e) => HabitDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedHabitIntervals: (json['syncedHabitIntervals'] as List<dynamic>)
      .map((e) => HabitIntervalDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedHabitCompletionLogs:
      (json['syncedHabitCompletionLogs'] as List<dynamic>)
          .map((e) => HabitCompletionLogDto.fromJson(e as Map<String, dynamic>))
          .toList(),
  syncedHabitCompletionProjections:
      (json['syncedHabitCompletionProjections'] as List<dynamic>)
          .map(
            (e) => HabitCompletionProjectionDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
  syncedSoldiers: (json['syncedSoldiers'] as List<dynamic>)
      .map((e) => SoldierDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedJournalEntries: (json['syncedJournalEntries'] as List<dynamic>)
      .map((e) => JournalEntryDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedGoals: (json['syncedGoals'] as List<dynamic>)
      .map((e) => GoalDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedUsers: (json['syncedUsers'] as List<dynamic>)
      .map((e) => UserDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncPerformedAtUtc: DateTime.parse(json['syncPerformedAtUtc'] as String),
  syncedGoalHabitConnectors:
      (json['syncedGoalHabitConnectors'] as List<dynamic>)
          .map((e) => GoalHabitConnectorDto.fromJson(e as Map<String, dynamic>))
          .toList(),
  syncedTaskGoalConnectors: (json['syncedTaskGoalConnectors'] as List<dynamic>)
      .map((e) => TaskGoalConnectorDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedPremadeGoals: (json['syncedPremadeGoals'] as List<dynamic>)
      .map((e) => PremadeGoalDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedPremadeTasks: (json['syncedPremadeTasks'] as List<dynamic>)
      .map((e) => PremadeTaskDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedPremadeGoalHabitConnectors:
      (json['syncedPremadeGoalHabitConnectors'] as List<dynamic>)
          .map(
            (e) => PremadeGoalHabitConnectorDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
  syncedProjects: (json['syncedProjects'] as List<dynamic>)
      .map((e) => ProjectDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  syncedPremadeInfocards:
      (json['syncedPremadeInfocards'] as List<dynamic>?)
          ?.map((e) => PremadeInfocardDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedInfocards:
      (json['syncedInfocards'] as List<dynamic>?)
          ?.map((e) => InfocardDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedGuidedJournalQuestionSets:
      (json['syncedGuidedJournalQuestionSets'] as List<dynamic>?)
          ?.map(
            (e) =>
                GuidedJournalQuestionSetDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  syncedPremadeGoalGuidedJournals:
      (json['syncedPremadeGoalGuidedJournals'] as List<dynamic>?)
          ?.map(
            (e) =>
                PremadeGoalGuidedJournalDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  syncedChecklistItems:
      (json['syncedChecklistItems'] as List<dynamic>?)
          ?.map((e) => ChecklistItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedUserAchievements:
      (json['syncedUserAchievements'] as List<dynamic>?)
          ?.map((e) => UserAchievementDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedPremadeMonsters:
      (json['syncedPremadeMonsters'] as List<dynamic>?)
          ?.map((e) => PremadeMonsterDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedPremadeDungeons:
      (json['syncedPremadeDungeons'] as List<dynamic>?)
          ?.map((e) => PremadeDungeonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedPremadeDungeonEncounters:
      (json['syncedPremadeDungeonEncounters'] as List<dynamic>?)
          ?.map(
            (e) =>
                PremadeDungeonEncounterDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  syncedPremadeDungeonMonsters:
      (json['syncedPremadeDungeonMonsters'] as List<dynamic>?)
          ?.map(
            (e) => PremadeDungeonMonsterDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  syncedItemInstances:
      (json['syncedItemInstances'] as List<dynamic>?)
          ?.map((e) => ItemInstanceDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedInventoryEntries:
      (json['syncedInventoryEntries'] as List<dynamic>?)
          ?.map((e) => InventoryEntryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedEquippedItems:
      (json['syncedEquippedItems'] as List<dynamic>?)
          ?.map((e) => EquippedItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedDailyShopItems:
      (json['syncedDailyShopItems'] as List<dynamic>?)
          ?.map((e) => DailyShopItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedWishlistItems:
      (json['syncedWishlistItems'] as List<dynamic>?)
          ?.map((e) => WishlistItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedAdventureQuests:
      (json['syncedAdventureQuests'] as List<dynamic>?)
          ?.map((e) => AdventureQuestDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedAdventureQuestMonsters:
      (json['syncedAdventureQuestMonsters'] as List<dynamic>?)
          ?.map(
            (e) => AdventureQuestMonsterDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  syncedArenaFights:
      (json['syncedArenaFights'] as List<dynamic>?)
          ?.map((e) => ArenaFightDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedDungeonFights:
      (json['syncedDungeonFights'] as List<dynamic>?)
          ?.map((e) => DungeonFightDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncedPremadeDungeonRequiredHabits:
      (json['syncedPremadeDungeonRequiredHabits'] as List<dynamic>?)
          ?.map(
            (e) => PremadeDungeonRequiredHabitDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const [],
  serverResetAtUtc: json['serverResetAtUtc'] == null
      ? null
      : DateTime.parse(json['serverResetAtUtc'] as String),
);

Map<String, dynamic> _$SyncResponseDtoToJson(
  _SyncResponseDto instance,
) => <String, dynamic>{
  'syncedTasks': instance.syncedTasks,
  'syncedTimePeriods': instance.syncedTimePeriods,
  'syncedHabitUnits': instance.syncedHabitUnits,
  'syncedPremadeHabits': instance.syncedPremadeHabits,
  'syncedHabits': instance.syncedHabits,
  'syncedHabitIntervals': instance.syncedHabitIntervals,
  'syncedHabitCompletionLogs': instance.syncedHabitCompletionLogs,
  'syncedHabitCompletionProjections': instance.syncedHabitCompletionProjections,
  'syncedSoldiers': instance.syncedSoldiers,
  'syncedJournalEntries': instance.syncedJournalEntries,
  'syncedGoals': instance.syncedGoals,
  'syncedUsers': instance.syncedUsers,
  'syncPerformedAtUtc': instance.syncPerformedAtUtc.toIso8601String(),
  'syncedGoalHabitConnectors': instance.syncedGoalHabitConnectors,
  'syncedTaskGoalConnectors': instance.syncedTaskGoalConnectors,
  'syncedPremadeGoals': instance.syncedPremadeGoals,
  'syncedPremadeTasks': instance.syncedPremadeTasks,
  'syncedPremadeGoalHabitConnectors': instance.syncedPremadeGoalHabitConnectors,
  'syncedProjects': instance.syncedProjects,
  'syncedPremadeInfocards': instance.syncedPremadeInfocards,
  'syncedInfocards': instance.syncedInfocards,
  'syncedGuidedJournalQuestionSets': instance.syncedGuidedJournalQuestionSets,
  'syncedPremadeGoalGuidedJournals': instance.syncedPremadeGoalGuidedJournals,
  'syncedChecklistItems': instance.syncedChecklistItems,
  'syncedUserAchievements': instance.syncedUserAchievements,
  'syncedPremadeMonsters': instance.syncedPremadeMonsters,
  'syncedPremadeDungeons': instance.syncedPremadeDungeons,
  'syncedPremadeDungeonEncounters': instance.syncedPremadeDungeonEncounters,
  'syncedPremadeDungeonMonsters': instance.syncedPremadeDungeonMonsters,
  'syncedItemInstances': instance.syncedItemInstances,
  'syncedInventoryEntries': instance.syncedInventoryEntries,
  'syncedEquippedItems': instance.syncedEquippedItems,
  'syncedDailyShopItems': instance.syncedDailyShopItems,
  'syncedWishlistItems': instance.syncedWishlistItems,
  'syncedAdventureQuests': instance.syncedAdventureQuests,
  'syncedAdventureQuestMonsters': instance.syncedAdventureQuestMonsters,
  'syncedArenaFights': instance.syncedArenaFights,
  'syncedDungeonFights': instance.syncedDungeonFights,
  'syncedPremadeDungeonRequiredHabits':
      instance.syncedPremadeDungeonRequiredHabits,
  'serverResetAtUtc': instance.serverResetAtUtc?.toIso8601String(),
};
