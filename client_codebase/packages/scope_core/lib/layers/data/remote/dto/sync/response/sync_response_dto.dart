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
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_guided_journal_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_habit_connector_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_infocard_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_task_dto.dart';
import 'package:scope_core/layers/data/remote/dto/goals/task_goal_connector_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_completion_log_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_completion_projection_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_interval_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_unit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/premade_habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/daily_shop_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/equipped_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/inventory_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/wishlist_item_dto.dart';
import 'package:scope_core/layers/data/remote/dto/items/item_instance_dto.dart';
import 'package:scope_core/layers/data/remote/dto/journal/guided_journal_question_set_dto.dart';
import 'package:scope_core/layers/data/remote/dto/journal/journal_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_encounter_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_monster_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_dungeon_required_habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/monsters/premade_monster_dto.dart';
import 'package:scope_core/layers/data/remote/dto/projects/project_dto.dart';
import 'package:scope_core/layers/data/remote/dto/soldiers/soldier_dto.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/layers/data/remote/dto/time_periods/time_period_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/user_dto.dart';

part 'sync_response_dto.freezed.dart';
part 'sync_response_dto.g.dart';

@freezed
abstract class SyncResponseDto with _$SyncResponseDto {
  const factory SyncResponseDto({
    required List<TaskDto> syncedTasks,
    required List<TimePeriodDto> syncedTimePeriods,
    required List<HabitUnitDto> syncedHabitUnits,
    required List<PremadeHabitDto> syncedPremadeHabits,
    required List<HabitDto> syncedHabits,
    required List<HabitIntervalDto> syncedHabitIntervals,
    required List<HabitCompletionLogDto> syncedHabitCompletionLogs,
    required List<HabitCompletionProjectionDto>
    syncedHabitCompletionProjections,
    required List<SoldierDto> syncedSoldiers,
    required List<JournalEntryDto> syncedJournalEntries,
    required List<GoalDto> syncedGoals,
    required List<UserDto> syncedUsers,
    required DateTime syncPerformedAtUtc,
    required List<GoalHabitConnectorDto> syncedGoalHabitConnectors,
    required List<TaskGoalConnectorDto> syncedTaskGoalConnectors,
    required List<PremadeGoalDto> syncedPremadeGoals,
    required List<PremadeTaskDto> syncedPremadeTasks,
    required List<PremadeGoalHabitConnectorDto>
    syncedPremadeGoalHabitConnectors,
    required List<ProjectDto> syncedProjects,
    @Default([]) List<PremadeInfocardDto> syncedPremadeInfocards,
    @Default([]) List<InfocardDto> syncedInfocards,
    @Default([])
    List<GuidedJournalQuestionSetDto> syncedGuidedJournalQuestionSets,
    @Default([])
    List<PremadeGoalGuidedJournalDto> syncedPremadeGoalGuidedJournals,
    @Default([]) List<ChecklistItemDto> syncedChecklistItems,
    @Default([]) List<UserAchievementDto> syncedUserAchievements,
    @Default([]) List<PremadeMonsterDto> syncedPremadeMonsters,
    @Default([]) List<PremadeDungeonDto> syncedPremadeDungeons,
    @Default([])
    List<PremadeDungeonEncounterDto> syncedPremadeDungeonEncounters,
    @Default([]) List<PremadeDungeonMonsterDto> syncedPremadeDungeonMonsters,
    @Default([]) List<ItemInstanceDto> syncedItemInstances,
    @Default([]) List<InventoryEntryDto> syncedInventoryEntries,
    @Default([]) List<EquippedItemDto> syncedEquippedItems,
    @Default([]) List<DailyShopItemDto> syncedDailyShopItems,
    @Default([]) List<WishlistItemDto> syncedWishlistItems,
    @Default([]) List<AdventureQuestDto> syncedAdventureQuests,
    @Default([]) List<AdventureQuestMonsterDto> syncedAdventureQuestMonsters,
    @Default([]) List<ArenaFightDto> syncedArenaFights,
    @Default([]) List<DungeonFightDto> syncedDungeonFights,
    @Default([])
    List<PremadeDungeonRequiredHabitDto> syncedPremadeDungeonRequiredHabits,
    // Server's ResetAt in UTC, null if never reset. Client mirrors this
    // into lastResetAtUtc after every successful sync so the next
    // clientResetAtUtc matches the server.
    DateTime? serverResetAtUtc,
  }) = _SyncResponseDto;

  factory SyncResponseDto.fromJson(Map<String, Object?> json) =>
      _$SyncResponseDtoFromJson(json);
}
