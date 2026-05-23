import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/remote/dto/achievements/user_achievement_dto.dart';
import 'package:scope_core/layers/data/remote/dto/adventure_board/adventure_quest_dto.dart';
import 'package:scope_core/layers/data/remote/dto/adventure_board/adventure_quest_monster_dto.dart';
import 'package:scope_core/layers/data/remote/dto/arena/arena_fight_dto.dart';
import 'package:scope_core/layers/data/remote/dto/battle/dungeon_fight_dto.dart';
import 'package:scope_core/layers/data/remote/dto/checklist/checklist_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/goal_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/goal_habit_connector_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/infocard_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/task_goal_connector_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_completion_log_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_completion_projection_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_interval_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_unit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/daily_shop_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/equipped_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/inventory_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/wishlist_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/items/item_instance_dto.dart';
import 'package:scope_core/layers/data/remote/dto/journal/journal_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/projects/project_dto.dart';
import 'package:scope_core/layers/data/remote/dto/soldiers/soldier_dto.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/layers/data/remote/dto/time_periods/time_period_dto.dart';

part 'sync_changes_request_dto.freezed.dart';
part 'sync_changes_request_dto.g.dart';

@freezed
abstract class SyncChangesRequestDto with _$SyncChangesRequestDto {
  const factory SyncChangesRequestDto({
    required DateTime lastSyncTime,
    // Device's copy of the server's last-known ResetAt in UTC. Null
    // means "never reset, as far as this device knows." Backend 409s
    // RESET_REQUIRED if its ResetAt is ahead of this (or null here but
    // set server-side). Kept separate from lastSyncTime so the cursor
    // can be reset to epoch for a full resync without tripping reset.
    DateTime? clientResetAtUtc,
    @Default([]) List<TaskDto> tasksForSync,
    @Default([]) List<TimePeriodDto> timePeriodsForSync,
    // Premade habits are intentionally not uploaded here - they're
    // receive-only and authored via the publish/update/archive endpoints.
    @Default([]) List<HabitUnitDto> habitUnitsForSync,
    @Default([]) List<HabitDto> habitsForSync,
    @Default([]) List<HabitIntervalDto> habitIntervalsForSync,
    @Default([]) List<HabitCompletionLogDto> habitCompletionLogsForSync,
    @Default([])
    List<HabitCompletionProjectionDto> habitCompletionProjectionsForSync,
    @Default([]) List<SoldierDto> soldiersForSync,
    @Default([]) List<JournalEntryDto> journalEntriesForSync,
    @Default([]) List<GoalDto> goalsForSync,
    @Default([]) List<ProjectDto> projectsForSync,
    @Default([]) List<ChecklistItemDto> checklistItemsForSync,
    @Default([]) List<GoalHabitConnectorDto> goalHabitConnectorsForSync,
    @Default([]) List<TaskGoalConnectorDto> taskGoalConnectorsForSync,
    @Default([]) List<InfocardDto> infocardsForSync,
    @Default([]) List<UserAchievementDto> userAchievementsForSync,
    @Default([]) List<ItemInstanceDto> itemInstancesForSync,
    @Default([]) List<InventoryEntryDto> inventoryEntriesForSync,
    @Default([]) List<EquippedItemDto> equippedItemsForSync,
    @Default([]) List<DailyShopItemDto> dailyShopItemsForSync,
    @Default([]) List<WishlistItemDto> wishlistItemsForSync,
    @Default([]) List<AdventureQuestDto> adventureQuestsForSync,
    @Default([]) List<AdventureQuestMonsterDto> adventureQuestMonstersForSync,
    @Default([]) List<ArenaFightDto> arenaFightsForSync,
    @Default([]) List<DungeonFightDto> dungeonFightsForSync,
  }) = _SyncChangesRequestDto;

  factory SyncChangesRequestDto.fromJson(Map<String, Object?> json) =>
      _$SyncChangesRequestDtoFromJson(json);
}
