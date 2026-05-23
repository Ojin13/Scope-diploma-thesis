using MediatR;
using Scope.Application.DataContracts;

namespace Scope.Application.Handlers.SyncChanges;

public record SyncChangesCommand : IRequest<SyncChangesCommandResult>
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

    public required List<SoldierData> SoldiersForSync { get; init; }

    public required List<JournalEntryData> JournalEntriesForSync { get; init; }

    public required List<GoalData> GoalsForSync { get; init; }
    public required List<GoalHabitConnectorData> GoalHabitConnectorsForSync { get; init; }
    public required List<TaskGoalConnectorData> TaskGoalConnectorsForSync { get; init; }

    // Receive only, never sent from the client.
    public required List<PremadeGoalData> PremadeGoalsForSync { get; init; }
    public required List<PremadeTaskData> PremadeTasksForSync { get; init; }
    public required List<PremadeGoalHabitConnectorData> PremadeGoalHabitConnectorsForSync { get; init; }

    public required List<ProjectData> ProjectsForSync { get; init; }

    public required List<UserAchievementData> UserAchievementsForSync { get; init; }

    public required List<ChecklistItemData> ChecklistItemsForSync { get; init; }

    public required List<ItemInstanceData> ItemInstancesForSync { get; init; }
    public required List<InventoryEntryData> InventoryEntriesForSync { get; init; }
    public required List<EquippedItemData> EquippedItemsForSync { get; init; }
    public required List<DailyShopItemData> DailyShopItemsForSync { get; init; }
    public required List<WishlistItemData> WishlistItemsForSync { get; init; }

    public required List<AdventureQuestData> AdventureQuestsForSync { get; init; }
    public required List<AdventureQuestMonsterData> AdventureQuestMonstersForSync { get; init; }

    public required List<ArenaFightData> ArenaFightsForSync { get; init; }

    public List<InfocardData> InfocardsForSync { get; init; } = new();

    public List<DungeonFightData> DungeonFightsForSync { get; init; } = new();

    // Receive only, never sent from the client.
    public required List<PremadeMonsterData> PremadeMonstersForSync { get; init; }
    public required List<PremadeDungeonData> PremadeDungeonsForSync { get; init; }
    public required List<PremadeDungeonEncounterData> PremadeDungeonEncountersForSync { get; init; }
    public required List<PremadeDungeonMonsterData> PremadeDungeonMonstersForSync { get; init; }

    public required DateTime LastSyncTime { get; init; }

    // Per-device mirror of the server's last known User.ResetAt (UTC),
    // forwarded from SyncChangesRequestDto.ClientResetAtUtc.
    public DateTime? ClientResetAtUtc { get; init; }
}
