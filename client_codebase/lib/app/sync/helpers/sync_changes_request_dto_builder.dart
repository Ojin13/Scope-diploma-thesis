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
// Premade habits are receive-only on sync - no upload field needed.
import 'package:scope_core/layers/data/remote/dto/inventory/daily_shop_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/equipped_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/inventory_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/wishlist_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/items/item_instance_dto.dart';
import 'package:scope_core/layers/data/remote/dto/journal/journal_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/projects/project_dto.dart';
import 'package:scope_core/layers/data/remote/dto/soldiers/soldier_dto.dart';
import 'package:scope_core/layers/data/remote/dto/sync/request/sync_changes_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/layers/data/remote/dto/time_periods/time_period_dto.dart';

// Mutable builder for the immutable SyncChangesRequestDto. Each SyncAdapter
// populates its field, then the formatter calls build().
class SyncChangesRequestDtoBuilder {
  List<TaskDto> tasksForSync = const [];
  List<TimePeriodDto> timePeriodsForSync = const [];
  List<HabitUnitDto> habitUnitsForSync = const [];
  List<HabitDto> habitsForSync = const [];
  List<HabitIntervalDto> habitIntervalsForSync = const [];
  List<HabitCompletionLogDto> habitCompletionLogsForSync = const [];
  List<HabitCompletionProjectionDto> habitCompletionProjectionsForSync =
      const [];
  List<SoldierDto> soldiersForSync = const [];
  List<JournalEntryDto> journalEntriesForSync = const [];
  List<GoalDto> goalsForSync = const [];
  List<GoalHabitConnectorDto> goalHabitConnectorsForSync = const [];
  List<TaskGoalConnectorDto> taskGoalConnectorsForSync = const [];
  List<InfocardDto> infocardsForSync = const [];
  List<ProjectDto> projectsForSync = const [];
  List<ChecklistItemDto> checklistItemsForSync = const [];
  List<UserAchievementDto> userAchievementsForSync = const [];
  List<ItemInstanceDto> itemInstancesForSync = const [];
  List<InventoryEntryDto> inventoryEntriesForSync = const [];
  List<EquippedItemDto> equippedItemsForSync = const [];
  List<DailyShopItemDto> dailyShopItemsForSync = const [];
  List<WishlistItemDto> wishlistItemsForSync = const [];
  List<AdventureQuestDto> adventureQuestsForSync = const [];
  List<AdventureQuestMonsterDto> adventureQuestMonstersForSync = const [];
  List<ArenaFightDto> arenaFightsForSync = const [];
  List<DungeonFightDto> dungeonFightsForSync = const [];

  SyncChangesRequestDto build(
    DateTime lastSyncTime, {
    DateTime? clientResetAtUtc,
  }) {
    return SyncChangesRequestDto(
      tasksForSync: tasksForSync,
      timePeriodsForSync: timePeriodsForSync,
      habitUnitsForSync: habitUnitsForSync,
      habitsForSync: habitsForSync,
      habitIntervalsForSync: habitIntervalsForSync,
      habitCompletionLogsForSync: habitCompletionLogsForSync,
      habitCompletionProjectionsForSync: habitCompletionProjectionsForSync,
      soldiersForSync: soldiersForSync,
      journalEntriesForSync: journalEntriesForSync,
      goalsForSync: goalsForSync,
      goalHabitConnectorsForSync: goalHabitConnectorsForSync,
      taskGoalConnectorsForSync: taskGoalConnectorsForSync,
      infocardsForSync: infocardsForSync,
      projectsForSync: projectsForSync,
      checklistItemsForSync: checklistItemsForSync,
      userAchievementsForSync: userAchievementsForSync,
      itemInstancesForSync: itemInstancesForSync,
      inventoryEntriesForSync: inventoryEntriesForSync,
      equippedItemsForSync: equippedItemsForSync,
      dailyShopItemsForSync: dailyShopItemsForSync,
      wishlistItemsForSync: wishlistItemsForSync,
      adventureQuestsForSync: adventureQuestsForSync,
      adventureQuestMonstersForSync: adventureQuestMonstersForSync,
      arenaFightsForSync: arenaFightsForSync,
      dungeonFightsForSync: dungeonFightsForSync,
      // Sync envelope timestamps go to the backend as UTC - see skill
      // `datetime-sync` for the full rule.
      lastSyncTime: lastSyncTime.toUtc(),
      clientResetAtUtc: clientResetAtUtc?.toUtc(),
    );
  }
}
