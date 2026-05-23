// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_changes_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncChangesRequestDto _$SyncChangesRequestDtoFromJson(
  Map<String, dynamic> json,
) => _SyncChangesRequestDto(
  lastSyncTime: DateTime.parse(json['lastSyncTime'] as String),
  clientResetAtUtc: json['clientResetAtUtc'] == null
      ? null
      : DateTime.parse(json['clientResetAtUtc'] as String),
  tasksForSync:
      (json['tasksForSync'] as List<dynamic>?)
          ?.map((e) => TaskDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  timePeriodsForSync:
      (json['timePeriodsForSync'] as List<dynamic>?)
          ?.map((e) => TimePeriodDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  habitUnitsForSync:
      (json['habitUnitsForSync'] as List<dynamic>?)
          ?.map((e) => HabitUnitDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  habitsForSync:
      (json['habitsForSync'] as List<dynamic>?)
          ?.map((e) => HabitDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  habitIntervalsForSync:
      (json['habitIntervalsForSync'] as List<dynamic>?)
          ?.map((e) => HabitIntervalDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  habitCompletionLogsForSync:
      (json['habitCompletionLogsForSync'] as List<dynamic>?)
          ?.map(
            (e) => HabitCompletionLogDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  habitCompletionProjectionsForSync:
      (json['habitCompletionProjectionsForSync'] as List<dynamic>?)
          ?.map(
            (e) => HabitCompletionProjectionDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const [],
  soldiersForSync:
      (json['soldiersForSync'] as List<dynamic>?)
          ?.map((e) => SoldierDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  journalEntriesForSync:
      (json['journalEntriesForSync'] as List<dynamic>?)
          ?.map((e) => JournalEntryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  goalsForSync:
      (json['goalsForSync'] as List<dynamic>?)
          ?.map((e) => GoalDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  projectsForSync:
      (json['projectsForSync'] as List<dynamic>?)
          ?.map((e) => ProjectDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  checklistItemsForSync:
      (json['checklistItemsForSync'] as List<dynamic>?)
          ?.map((e) => ChecklistItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  goalHabitConnectorsForSync:
      (json['goalHabitConnectorsForSync'] as List<dynamic>?)
          ?.map(
            (e) => GoalHabitConnectorDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  taskGoalConnectorsForSync:
      (json['taskGoalConnectorsForSync'] as List<dynamic>?)
          ?.map((e) => TaskGoalConnectorDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  infocardsForSync:
      (json['infocardsForSync'] as List<dynamic>?)
          ?.map((e) => InfocardDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  userAchievementsForSync:
      (json['userAchievementsForSync'] as List<dynamic>?)
          ?.map((e) => UserAchievementDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  itemInstancesForSync:
      (json['itemInstancesForSync'] as List<dynamic>?)
          ?.map((e) => ItemInstanceDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  inventoryEntriesForSync:
      (json['inventoryEntriesForSync'] as List<dynamic>?)
          ?.map((e) => InventoryEntryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  equippedItemsForSync:
      (json['equippedItemsForSync'] as List<dynamic>?)
          ?.map((e) => EquippedItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  dailyShopItemsForSync:
      (json['dailyShopItemsForSync'] as List<dynamic>?)
          ?.map((e) => DailyShopItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  wishlistItemsForSync:
      (json['wishlistItemsForSync'] as List<dynamic>?)
          ?.map((e) => WishlistItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  adventureQuestsForSync:
      (json['adventureQuestsForSync'] as List<dynamic>?)
          ?.map((e) => AdventureQuestDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  adventureQuestMonstersForSync:
      (json['adventureQuestMonstersForSync'] as List<dynamic>?)
          ?.map(
            (e) => AdventureQuestMonsterDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  arenaFightsForSync:
      (json['arenaFightsForSync'] as List<dynamic>?)
          ?.map((e) => ArenaFightDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  dungeonFightsForSync:
      (json['dungeonFightsForSync'] as List<dynamic>?)
          ?.map((e) => DungeonFightDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$SyncChangesRequestDtoToJson(
  _SyncChangesRequestDto instance,
) => <String, dynamic>{
  'lastSyncTime': instance.lastSyncTime.toIso8601String(),
  'clientResetAtUtc': instance.clientResetAtUtc?.toIso8601String(),
  'tasksForSync': instance.tasksForSync,
  'timePeriodsForSync': instance.timePeriodsForSync,
  'habitUnitsForSync': instance.habitUnitsForSync,
  'habitsForSync': instance.habitsForSync,
  'habitIntervalsForSync': instance.habitIntervalsForSync,
  'habitCompletionLogsForSync': instance.habitCompletionLogsForSync,
  'habitCompletionProjectionsForSync':
      instance.habitCompletionProjectionsForSync,
  'soldiersForSync': instance.soldiersForSync,
  'journalEntriesForSync': instance.journalEntriesForSync,
  'goalsForSync': instance.goalsForSync,
  'projectsForSync': instance.projectsForSync,
  'checklistItemsForSync': instance.checklistItemsForSync,
  'goalHabitConnectorsForSync': instance.goalHabitConnectorsForSync,
  'taskGoalConnectorsForSync': instance.taskGoalConnectorsForSync,
  'infocardsForSync': instance.infocardsForSync,
  'userAchievementsForSync': instance.userAchievementsForSync,
  'itemInstancesForSync': instance.itemInstancesForSync,
  'inventoryEntriesForSync': instance.inventoryEntriesForSync,
  'equippedItemsForSync': instance.equippedItemsForSync,
  'dailyShopItemsForSync': instance.dailyShopItemsForSync,
  'wishlistItemsForSync': instance.wishlistItemsForSync,
  'adventureQuestsForSync': instance.adventureQuestsForSync,
  'adventureQuestMonstersForSync': instance.adventureQuestMonstersForSync,
  'arenaFightsForSync': instance.arenaFightsForSync,
  'dungeonFightsForSync': instance.dungeonFightsForSync,
};
