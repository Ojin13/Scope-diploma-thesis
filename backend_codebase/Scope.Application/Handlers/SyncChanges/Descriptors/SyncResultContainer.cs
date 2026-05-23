using Scope.Application.DataContracts;
using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.Handlers.SyncChanges.Descriptors;

// Collects each descriptor's output keyed by TData type so later steps
// can look up resolved rows without threading a pile of lists around.
// Get returns an empty list when the descriptor hasn't run, so callers
// don't need null checks.
public sealed class SyncResultContainer
{
    private readonly Dictionary<Type, object> _items = new();

    public void Set<TData>(List<TData> items)
        where TData : class, IBaseSyncData
    {
        _items[typeof(TData)] = items;
    }

    public List<TData> Get<TData>()
        where TData : class, IBaseSyncData
    {
        if (_items.TryGetValue(typeof(TData), out var items))
        {
            return (List<TData>)items;
        }
        return new List<TData>();
    }

    public SyncChangesSucceededResult ToSucceededResult(
        DateTime syncPerformedAt,
        DateTime? serverResetAt,
        List<UserData> syncedUsers
    ) =>
        new()
        {
            UpdatedTasks = Get<TaskData>(),
            UpdatedTimePeriods = Get<TimePeriodData>(),
            UpdatedHabitUnits = Get<HabitUnitData>(),
            UpdatedPremadeHabits = Get<PremadeHabitData>(),
            UpdatedHabits = Get<HabitData>(),
            UpdatedHabitIntervals = Get<HabitIntervalData>(),
            UpdatedHabitCompletionLogs = Get<HabitCompletionLogData>(),
            UpdatedHabitCompletionProjections = Get<HabitCompletionProjectionData>(),
            SyncedUsers = syncedUsers,
            UpdatedSoldiers = Get<SoldierData>(),
            UpdatedJournalEntries = Get<JournalEntryData>(),
            UpdatedGoals = Get<GoalData>(),
            UpdatedGoalHabitConnectors = Get<GoalHabitConnectorData>(),
            UpdatedTaskGoalConnectors = Get<TaskGoalConnectorData>(),
            UpdatedPremadeGoals = Get<PremadeGoalData>(),
            UpdatedPremadeTasks = Get<PremadeTaskData>(),
            UpdatedPremadeGoalHabitConnectors = Get<PremadeGoalHabitConnectorData>(),
            UpdatedProjects = Get<ProjectData>(),
            UpdatedUserAchievements = Get<UserAchievementData>(),
            UpdatedChecklistItems = Get<ChecklistItemData>(),
            UpdatedItemInstances = Get<ItemInstanceData>(),
            UpdatedInventoryEntries = Get<InventoryEntryData>(),
            UpdatedEquippedItems = Get<EquippedItemData>(),
            UpdatedDailyShopItems = Get<DailyShopItemData>(),
            UpdatedWishlistItems = Get<WishlistItemData>(),
            UpdatedAdventureQuests = Get<AdventureQuestData>(),
            UpdatedAdventureQuestMonsters = Get<AdventureQuestMonsterData>(),
            UpdatedArenaFights = Get<ArenaFightData>(),
            UpdatedPremadeMonsters = Get<PremadeMonsterData>(),
            UpdatedPremadeDungeons = Get<PremadeDungeonData>(),
            UpdatedPremadeDungeonEncounters = Get<PremadeDungeonEncounterData>(),
            UpdatedPremadeDungeonMonsters = Get<PremadeDungeonMonsterData>(),
            UpdatedInfocards = Get<InfocardData>(),
            UpdatedDungeonFights = Get<DungeonFightData>(),
            UpdatedPremadeInfocards = Get<PremadeInfocardData>(),
            UpdatedGuidedJournalQuestionSets = Get<GuidedJournalQuestionSetData>(),
            UpdatedPremadeGoalGuidedJournals = Get<PremadeGoalGuidedJournalData>(),
            UpdatedPremadeDungeonRequiredHabits = Get<PremadeDungeonRequiredHabitData>(),
            SyncPerformedAt = syncPerformedAt,
            ServerResetAt = serverResetAt,
        };
}
