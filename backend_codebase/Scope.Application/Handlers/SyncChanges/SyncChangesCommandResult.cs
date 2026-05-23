using Scope.Application.DataContracts;

namespace Scope.Application.Handlers.SyncChanges;

// Outcome of a SyncChangesCommand: either accepted, or the reset barrier
// tripped. Sealed so the controller can pattern-match 200 vs 409.
public abstract record SyncChangesCommandResult;

// Sync accepted. SyncPerformedAt is a watermark slightly in the past; the
// client stores it as its next cursor, and the margin keeps rows whose
// transactions commit after our read from being missed on the next pull.
// ServerResetAt mirrors User.ResetAt so the client's lastResetAtUtc stays
// aligned on normal syncs too.
public sealed record SyncChangesSucceededResult : SyncChangesCommandResult
{
    public required List<TaskData> UpdatedTasks { get; init; }
    public required List<TimePeriodData> UpdatedTimePeriods { get; init; }

    public required List<HabitUnitData> UpdatedHabitUnits { get; init; }
    public required List<PremadeHabitData> UpdatedPremadeHabits { get; init; }
    public required List<HabitData> UpdatedHabits { get; init; }
    public required List<HabitIntervalData> UpdatedHabitIntervals { get; init; }
    public required List<HabitCompletionLogData> UpdatedHabitCompletionLogs { get; init; }
    public required List<HabitCompletionProjectionData> UpdatedHabitCompletionProjections { get; init; }
    public required List<UserData> SyncedUsers { get; init; }

    public required List<SoldierData> UpdatedSoldiers { get; init; }

    public required List<JournalEntryData> UpdatedJournalEntries { get; init; }

    public required List<GoalData> UpdatedGoals { get; init; }
    public required List<GoalHabitConnectorData> UpdatedGoalHabitConnectors { get; init; }
    public required List<TaskGoalConnectorData> UpdatedTaskGoalConnectors { get; init; }

    // Receive only.
    public required List<PremadeGoalData> UpdatedPremadeGoals { get; init; }
    public required List<PremadeTaskData> UpdatedPremadeTasks { get; init; }
    public required List<PremadeGoalHabitConnectorData> UpdatedPremadeGoalHabitConnectors { get; init; }

    public required List<ProjectData> UpdatedProjects { get; init; }

    public required List<UserAchievementData> UpdatedUserAchievements { get; init; }

    public required List<ChecklistItemData> UpdatedChecklistItems { get; init; }

    public required List<ItemInstanceData> UpdatedItemInstances { get; init; }
    public required List<InventoryEntryData> UpdatedInventoryEntries { get; init; }
    public required List<EquippedItemData> UpdatedEquippedItems { get; init; }
    public required List<DailyShopItemData> UpdatedDailyShopItems { get; init; }
    public required List<WishlistItemData> UpdatedWishlistItems { get; init; }

    public required List<AdventureQuestData> UpdatedAdventureQuests { get; init; }
    public required List<AdventureQuestMonsterData> UpdatedAdventureQuestMonsters { get; init; }

    public required List<ArenaFightData> UpdatedArenaFights { get; init; }

    public List<InfocardData> UpdatedInfocards { get; init; } = new();

    public List<DungeonFightData> UpdatedDungeonFights { get; init; } = new();

    // Receive only.
    public required List<PremadeMonsterData> UpdatedPremadeMonsters { get; init; }
    public required List<PremadeDungeonData> UpdatedPremadeDungeons { get; init; }
    public required List<PremadeDungeonEncounterData> UpdatedPremadeDungeonEncounters { get; init; }
    public required List<PremadeDungeonMonsterData> UpdatedPremadeDungeonMonsters { get; init; }

    // Receive only.
    public List<PremadeInfocardData> UpdatedPremadeInfocards { get; init; } = new();

    // Receive only.
    public List<GuidedJournalQuestionSetData> UpdatedGuidedJournalQuestionSets { get; init; } =
        new();

    // Receive only.
    public List<PremadeGoalGuidedJournalData> UpdatedPremadeGoalGuidedJournals { get; init; } =
        new();

    // Receive only.
    public List<PremadeDungeonRequiredHabitData> UpdatedPremadeDungeonRequiredHabits { get; init; } =
        new();

    public required DateTime SyncPerformedAt { get; init; }

    // Most recent account reset, null if never reset. Clients mirror it
    // into lastResetAtUtc after every successful sync.
    public DateTime? ServerResetAt { get; init; }
}

// Reset barrier tripped: client's ClientResetAtUtc is behind (or null while
// the server has one). Controller returns 409 RESET_REQUIRED with
// ServerResetAtUtc so the client can adopt it before retrying.
public sealed record SyncChangesResetRequiredResult(DateTime ServerResetAtUtc)
    : SyncChangesCommandResult;
