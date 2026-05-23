using Scope.Application.DataContracts;

namespace Scope.Api.DTO.Sync;

public record SyncChangesResponseDto
{
    // Task and TimePeriod entities
    public required List<TaskData> SyncedTasks { get; init; }
    public required List<TimePeriodData> SyncedTimePeriods { get; init; }

    // Habit entities
    public required List<HabitUnitData> SyncedHabitUnits { get; init; }
    public required List<PremadeHabitData> SyncedPremadeHabits { get; init; }
    public required List<HabitData> SyncedHabits { get; init; }
    public required List<HabitIntervalData> SyncedHabitIntervals { get; init; }
    public required List<HabitCompletionLogData> SyncedHabitCompletionLogs { get; init; }
    public required List<HabitCompletionProjectionData> SyncedHabitCompletionProjections { get; init; }
    public required List<UserData> SyncedUsers { get; init; }

    // Soldier entities
    public required List<SoldierData> SyncedSoldiers { get; init; }

    // Journal entities
    public required List<JournalEntryData> SyncedJournalEntries { get; init; }

    // Goal entities
    public required List<GoalData> SyncedGoals { get; init; }
    public required List<GoalHabitConnectorData> SyncedGoalHabitConnectors { get; init; }
    public required List<TaskGoalConnectorData> SyncedTaskGoalConnectors { get; init; }

    // Premade goal entities (receive-only)
    public required List<PremadeGoalData> SyncedPremadeGoals { get; init; }
    public required List<PremadeTaskData> SyncedPremadeTasks { get; init; }
    public required List<PremadeGoalHabitConnectorData> SyncedPremadeGoalHabitConnectors { get; init; }

    // Project entities
    public required List<ProjectData> SyncedProjects { get; init; }

    // Achievement entities
    public List<UserAchievementData> SyncedUserAchievements { get; init; } = new();

    // Checklist entities
    public List<ChecklistItemData> SyncedChecklistItems { get; init; } = new();

    // Inventory entities
    public List<ItemInstanceData> SyncedItemInstances { get; init; } = new();
    public List<InventoryEntryData> SyncedInventoryEntries { get; init; } = new();
    public List<EquippedItemData> SyncedEquippedItems { get; init; } = new();
    public List<DailyShopItemData> SyncedDailyShopItems { get; init; } = new();
    public List<WishlistItemData> SyncedWishlistItems { get; init; } = new();

    // Adventure board entities
    public List<AdventureQuestData> SyncedAdventureQuests { get; init; } = new();

    // Arena entities
    public List<ArenaFightData> SyncedArenaFights { get; init; } = new();

    // Battle entities
    public List<DungeonFightData> SyncedDungeonFights { get; init; } = new();

    // Infocard entities
    public List<InfocardData> SyncedInfocards { get; init; } = new();

    // Premade infocard entities (receive-only)
    public List<PremadeInfocardData> SyncedPremadeInfocards { get; init; } = new();

    // Guided journal question sets (receive-only)
    public List<GuidedJournalQuestionSetData> SyncedGuidedJournalQuestionSets { get; init; } =
        new();

    // Premade goal guided journals (receive-only)
    public List<PremadeGoalGuidedJournalData> SyncedPremadeGoalGuidedJournals { get; init; } =
        new();

    // Premade monster entities (receive-only)
    public List<PremadeMonsterData> SyncedPremadeMonsters { get; init; } = new();
    public List<PremadeDungeonData> SyncedPremadeDungeons { get; init; } = new();
    public List<PremadeDungeonEncounterData> SyncedPremadeDungeonEncounters { get; init; } = new();
    public List<PremadeDungeonMonsterData> SyncedPremadeDungeonMonsters { get; init; } = new();
    public List<PremadeDungeonRequiredHabitData> SyncedPremadeDungeonRequiredHabits { get; init; } =
        new();

    // Adventure quest monsters (bidirectional)
    public List<AdventureQuestMonsterData> SyncedAdventureQuestMonsters { get; init; } = new();

    // Metadata
    public required DateTime SyncPerformedAtUtc { get; init; }

    // Timestamp of the most recent account reset, or null if never reset.
    public DateTime? ServerResetAtUtc { get; init; }
}
