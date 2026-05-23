using Scope.Application.DataContracts;

namespace Scope.Api.DTO.Sync;

public record SyncChangesRequestDto
{
    public required List<TaskData> TasksForSync { get; init; }
    public required List<TimePeriodData> TimePeriodsForSync { get; init; }

    // PremadeHabits are receive-only on sync; authoring goes through the
    // publish/update/archive endpoints.
    public required List<HabitUnitData> HabitUnitsForSync { get; init; }
    public required List<HabitData> HabitsForSync { get; init; }
    public required List<HabitIntervalData> HabitIntervalsForSync { get; init; }
    public required List<HabitCompletionLogData> HabitCompletionLogsForSync { get; init; }
    public required List<HabitCompletionProjectionData> HabitCompletionProjectionsForSync { get; init; }

    // Soldier entities
    public required List<SoldierData> SoldiersForSync { get; init; }

    // Journal entities
    public required List<JournalEntryData> JournalEntriesForSync { get; init; }

    // Goal entities
    public required List<GoalData> GoalsForSync { get; init; }
    public List<GoalHabitConnectorData> GoalHabitConnectorsForSync { get; init; } = new();
    public List<TaskGoalConnectorData> TaskGoalConnectorsForSync { get; init; } = new();

    // Project entities
    public required List<ProjectData> ProjectsForSync { get; init; }

    // Achievement entities
    public List<UserAchievementData> UserAchievementsForSync { get; init; } = new();

    // Checklist entities
    public List<ChecklistItemData> ChecklistItemsForSync { get; init; } = new();

    // Inventory entities
    public List<ItemInstanceData> ItemInstancesForSync { get; init; } = new();
    public List<InventoryEntryData> InventoryEntriesForSync { get; init; } = new();
    public List<EquippedItemData> EquippedItemsForSync { get; init; } = new();
    public List<DailyShopItemData> DailyShopItemsForSync { get; init; } = new();
    public List<WishlistItemData> WishlistItemsForSync { get; init; } = new();

    // Adventure board entities
    public List<AdventureQuestData> AdventureQuestsForSync { get; init; } = new();
    public List<AdventureQuestMonsterData> AdventureQuestMonstersForSync { get; init; } = new();

    // Arena entities
    public List<ArenaFightData> ArenaFightsForSync { get; init; } = new();

    // Battle entities
    public List<DungeonFightData> DungeonFightsForSync { get; init; } = new();

    // Infocard entities
    public List<InfocardData> InfocardsForSync { get; init; } = new();

    public required DateTime LastSyncTime { get; init; }

    // Per-device mirror of the server's ResetAt, or null if the device has
    // never seen a reset. Reset barrier returns 409 when this is null or
    // behind the server value. Separate from LastSyncTime so the client can
    // resync from epoch without tripping the barrier.
    public DateTime? ClientResetAtUtc { get; init; }
}
