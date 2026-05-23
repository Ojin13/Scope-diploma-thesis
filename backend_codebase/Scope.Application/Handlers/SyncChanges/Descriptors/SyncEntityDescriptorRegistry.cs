using Scope.Application.DataContracts;
using Scope.Application.Repositories;
using Scope.Domain.Entities;
using Scope.Domain.Entities.AdventureBoard;
using Scope.Domain.Entities.Arena;
using Scope.Domain.Entities.Battle;
using Scope.Domain.Entities.Checklist;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.Habits;
using Scope.Domain.Entities.Inventory;
using Scope.Domain.Entities.Journal;
using Scope.Domain.Entities.Monsters;
using Scope.Domain.Entities.Projects;
using Scope.Domain.Entities.Soldiers;
using Scope.Domain.Entities.Tasks;

namespace Scope.Application.Handlers.SyncChanges.Descriptors;

// Ordered descriptors the sync handler walks on each request. Adding a
// new synced entity is one line here, the handler doesn't need to know
// about it. Descriptors stage only, commit happens once at the end, so
// registration order only matters when a later step reads another's
// LastUpdatedFromServer.
//
// TimePeriod and User aren't here: TimePeriod has its own step, and User
// is read-only with a self-heal branch inline in the handler.
public sealed class SyncEntityDescriptorRegistry(IUnitOfWork unitOfWork)
{
    private IReadOnlyList<ISyncEntityDescriptor>? _descriptors;

    public IReadOnlyList<ISyncEntityDescriptor> Descriptors => _descriptors ??= BuildAll();

    // Typed accessor so cross step code can read a descriptor's
    // LastUpdatedFromServer without dictionary juggling. Throws if the
    // descriptor is not registered, which catches mistyped generic args early.
    public SyncEntityDescriptor<TDomainModel, TData> Get<TDomainModel, TData>()
        where TDomainModel : BaseModel
        where TData : class, DataContracts.Interfaces.IBaseSyncData =>
        Descriptors.OfType<SyncEntityDescriptor<TDomainModel, TData>>().SingleOrDefault()
        ?? throw new InvalidOperationException(
            $"No descriptor registered for ({typeof(TDomainModel).Name}, {typeof(TData).Name})"
        );

    private IReadOnlyList<ISyncEntityDescriptor> BuildAll() =>
        [
            // User scoped, bidirectional.
            Bidirectional<TaskModel, TaskData>(
                "task",
                r => r.TasksForSync,
                (uid, since, _) => unitOfWork.Tasks.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.Tasks.GetExistingIdsAsync(ids),
                unitOfWork.Tasks.AddRangeAsync,
                unitOfWork.Tasks.UpdateRangeAsync
            ),
            Bidirectional<HabitUnit, HabitUnitData>(
                "habitUnit",
                r => r.HabitUnitsForSync,
                (uid, since, _) => unitOfWork.HabitUnits.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.HabitUnits.GetExistingIdsAsync(ids),
                unitOfWork.HabitUnits.AddRangeAsync,
                unitOfWork.HabitUnits.UpdateRangeAsync
            ),
            Bidirectional<Habit, HabitData>(
                "habit",
                r => r.HabitsForSync,
                (uid, since, _) => unitOfWork.Habits.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.Habits.GetExistingIdsAsync(ids),
                unitOfWork.Habits.AddRangeAsync,
                unitOfWork.Habits.UpdateRangeAsync
            ),
            Bidirectional<HabitInterval, HabitIntervalData>(
                "habitInterval",
                r => r.HabitIntervalsForSync,
                (uid, since, _) => unitOfWork.HabitIntervals.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.HabitIntervals.GetExistingIdsAsync(ids),
                unitOfWork.HabitIntervals.AddRangeAsync,
                unitOfWork.HabitIntervals.UpdateRangeAsync
            ),
            Bidirectional<HabitCompletionLog, HabitCompletionLogData>(
                "habitCompletionLog",
                r => r.HabitCompletionLogsForSync,
                (uid, since, _) => unitOfWork.HabitCompletionLogs.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.HabitCompletionLogs.GetExistingIdsAsync(ids),
                unitOfWork.HabitCompletionLogs.AddRangeAsync,
                unitOfWork.HabitCompletionLogs.UpdateRangeAsync
            ),
            Bidirectional<HabitCompletionProjection, HabitCompletionProjectionData>(
                "habitCompletionProjection",
                r => r.HabitCompletionProjectionsForSync,
                (_, since, _) => unitOfWork.HabitCompletionProjections.FindUpdatedSinceAsync(since),
                ids => unitOfWork.HabitCompletionProjections.GetExistingIdsAsync(ids),
                unitOfWork.HabitCompletionProjections.AddRangeAsync,
                unitOfWork.HabitCompletionProjections.UpdateRangeAsync
            ),
            Bidirectional<Soldier, SoldierData>(
                "soldier",
                r => r.SoldiersForSync,
                (uid, since, _) => unitOfWork.Soldiers.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.Soldiers.GetExistingIdsAsync(ids),
                unitOfWork.Soldiers.AddRangeAsync,
                unitOfWork.Soldiers.UpdateRangeAsync
            ),
            Bidirectional<JournalEntry, JournalEntryData>(
                "journalEntry",
                r => r.JournalEntriesForSync,
                (uid, since, _) => unitOfWork.JournalEntries.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.JournalEntries.GetExistingIdsAsync(ids),
                unitOfWork.JournalEntries.AddRangeAsync,
                unitOfWork.JournalEntries.UpdateRangeAsync
            ),
            Bidirectional<Goal, GoalData>(
                "goal",
                r => r.GoalsForSync,
                (uid, since, _) => unitOfWork.Goals.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.Goals.GetExistingIdsAsync(ids),
                unitOfWork.Goals.AddRangeAsync,
                unitOfWork.Goals.UpdateRangeAsync
            ),
            Bidirectional<GoalHabitConnector, GoalHabitConnectorData>(
                "goalHabitConnector",
                r => r.GoalHabitConnectorsForSync,
                (uid, since, _) => unitOfWork.GoalHabitConnectors.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.GoalHabitConnectors.GetExistingIdsAsync(ids),
                unitOfWork.GoalHabitConnectors.AddRangeAsync,
                unitOfWork.GoalHabitConnectors.UpdateRangeAsync
            ),
            Bidirectional<TaskGoalConnector, TaskGoalConnectorData>(
                "taskGoalConnector",
                r => r.TaskGoalConnectorsForSync,
                (uid, since, _) => unitOfWork.TaskGoalConnectors.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.TaskGoalConnectors.GetExistingIdsAsync(ids),
                unitOfWork.TaskGoalConnectors.AddRangeAsync,
                unitOfWork.TaskGoalConnectors.UpdateRangeAsync
            ),
            Bidirectional<Project, ProjectData>(
                "project",
                r => r.ProjectsForSync,
                (uid, since, _) => unitOfWork.Projects.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.Projects.GetExistingIdsAsync(ids),
                unitOfWork.Projects.AddRangeAsync,
                unitOfWork.Projects.UpdateRangeAsync
            ),
            Bidirectional<Domain.Entities.Achievements.UserAchievement, UserAchievementData>(
                "userAchievement",
                r => r.UserAchievementsForSync,
                (uid, since, _) => unitOfWork.UserAchievements.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.UserAchievements.GetExistingIdsAsync(ids),
                unitOfWork.UserAchievements.AddRangeAsync,
                unitOfWork.UserAchievements.UpdateRangeAsync
            ),
            Bidirectional<ChecklistItem, ChecklistItemData>(
                "checklistItem",
                r => r.ChecklistItemsForSync,
                (uid, since, _) => unitOfWork.ChecklistItems.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.ChecklistItems.GetExistingIdsAsync(ids),
                unitOfWork.ChecklistItems.AddRangeAsync,
                unitOfWork.ChecklistItems.UpdateRangeAsync
            ),
            Bidirectional<ItemInstance, ItemInstanceData>(
                "itemInstance",
                r => r.ItemInstancesForSync,
                (uid, since, _) => unitOfWork.ItemInstances.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.ItemInstances.GetExistingIdsAsync(ids),
                unitOfWork.ItemInstances.AddRangeAsync,
                unitOfWork.ItemInstances.UpdateRangeAsync
            ),
            Bidirectional<InventoryEntry, InventoryEntryData>(
                "inventoryEntry",
                r => r.InventoryEntriesForSync,
                (uid, since, _) => unitOfWork.InventoryEntries.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.InventoryEntries.GetExistingIdsAsync(ids),
                unitOfWork.InventoryEntries.AddRangeAsync,
                unitOfWork.InventoryEntries.UpdateRangeAsync
            ),
            Bidirectional<EquippedItem, EquippedItemData>(
                "equippedItem",
                r => r.EquippedItemsForSync,
                (uid, since, _) => unitOfWork.EquippedItems.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.EquippedItems.GetExistingIdsAsync(ids),
                unitOfWork.EquippedItems.AddRangeAsync,
                unitOfWork.EquippedItems.UpdateRangeAsync
            ),
            Bidirectional<DailyShopItem, DailyShopItemData>(
                "dailyShopItem",
                r => r.DailyShopItemsForSync,
                (uid, since, _) => unitOfWork.DailyShopItems.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.DailyShopItems.GetExistingIdsAsync(ids),
                unitOfWork.DailyShopItems.AddRangeAsync,
                unitOfWork.DailyShopItems.UpdateRangeAsync
            ),
            Bidirectional<WishlistItem, WishlistItemData>(
                "wishlistItem",
                r => r.WishlistItemsForSync,
                (uid, since, _) => unitOfWork.WishlistItems.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.WishlistItems.GetExistingIdsAsync(ids),
                unitOfWork.WishlistItems.AddRangeAsync,
                unitOfWork.WishlistItems.UpdateRangeAsync
            ),
            Bidirectional<AdventureQuest, AdventureQuestData>(
                "adventureQuest",
                r => r.AdventureQuestsForSync,
                (uid, since, _) => unitOfWork.AdventureQuests.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.AdventureQuests.GetExistingIdsAsync(ids),
                unitOfWork.AdventureQuests.AddRangeAsync,
                unitOfWork.AdventureQuests.UpdateRangeAsync
            ),
            Bidirectional<ArenaFight, ArenaFightData>(
                "arenaFight",
                r => r.ArenaFightsForSync,
                (uid, since, _) => unitOfWork.ArenaFights.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.ArenaFights.GetExistingIdsAsync(ids),
                unitOfWork.ArenaFights.AddRangeAsync,
                unitOfWork.ArenaFights.UpdateRangeAsync
            ),
            Bidirectional<Infocard, InfocardData>(
                "infocard",
                r => r.InfocardsForSync,
                (uid, since, _) => unitOfWork.Infocards.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.Infocards.GetExistingIdsAsync(ids),
                unitOfWork.Infocards.AddRangeAsync,
                unitOfWork.Infocards.UpdateRangeAsync
            ),
            Bidirectional<DungeonFight, DungeonFightData>(
                "dungeonFight",
                r => r.DungeonFightsForSync,
                (uid, since, _) => unitOfWork.DungeonFights.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.DungeonFights.GetExistingIdsAsync(ids),
                unitOfWork.DungeonFights.AddRangeAsync,
                unitOfWork.DungeonFights.UpdateRangeAsync
            ),
            Bidirectional<AdventureQuestMonster, AdventureQuestMonsterData>(
                "adventureQuestMonster",
                r => r.AdventureQuestMonstersForSync,
                (uid, since, _) =>
                    unitOfWork.AdventureQuestMonsters.FindUpdatedSinceAsync(uid, since),
                ids => unitOfWork.AdventureQuestMonsters.GetExistingIdsAsync(ids),
                unitOfWork.AdventureQuestMonsters.AddRangeAsync,
                unitOfWork.AdventureQuestMonsters.UpdateRangeAsync
            ),
            // Receive only (global or premade). Clients never upload these,
            // authoring flows through dedicated endpoints. Descriptors skip
            // the existing id fetch and the conflict resolver and map server
            // rows straight into the container.
            ReceiveOnly<PremadeHabit, PremadeHabitData>(
                "premadeHabit",
                (_, since, _) => unitOfWork.PremadeHabits.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeGoal, PremadeGoalData>(
                "premadeGoal",
                (_, since, _) => unitOfWork.PremadeGoals.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeTask, PremadeTaskData>(
                "premadeTask",
                (_, since, _) => unitOfWork.PremadeTasks.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeGoalHabitConnector, PremadeGoalHabitConnectorData>(
                "premadeGoalHabitConnector",
                (_, since, _) => unitOfWork.PremadeGoalHabitConnectors.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeMonster, PremadeMonsterData>(
                "premadeMonster",
                (_, since, _) => unitOfWork.PremadeMonsters.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeDungeon, PremadeDungeonData>(
                "premadeDungeon",
                (_, since, _) => unitOfWork.PremadeDungeons.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeDungeonEncounter, PremadeDungeonEncounterData>(
                "premadeDungeonEncounter",
                (_, since, _) => unitOfWork.PremadeDungeonEncounters.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeDungeonMonster, PremadeDungeonMonsterData>(
                "premadeDungeonMonster",
                (_, since, _) => unitOfWork.PremadeDungeonMonsters.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeInfocard, PremadeInfocardData>(
                "premadeInfocard",
                (_, since, _) => unitOfWork.PremadeInfocards.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<GuidedJournalQuestionSet, GuidedJournalQuestionSetData>(
                "guidedJournalQuestionSet",
                (_, since, _) => unitOfWork.GuidedJournalQuestionSets.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeGoalGuidedJournal, PremadeGoalGuidedJournalData>(
                "premadeGoalGuidedJournal",
                (_, since, _) => unitOfWork.PremadeGoalGuidedJournals.FindUpdatedSinceAsync(since)
            ),
            ReceiveOnly<PremadeDungeonRequiredHabit, PremadeDungeonRequiredHabitData>(
                "premadeDungeonRequiredHabit",
                (_, since, _) =>
                    unitOfWork.PremadeDungeonRequiredHabits.FindUpdatedSinceAsync(since)
            ),
        ];

    // Descriptor factories so the registration block stays dense.

    private static SyncEntityDescriptor<TDomainModel, TData> Bidirectional<TDomainModel, TData>(
        string name,
        Func<SyncChangesCommand, List<TData>> fromRequest,
        Func<string, DateTime, CancellationToken, Task<List<TDomainModel>>> fetchUpdatedSince,
        Func<IEnumerable<string>, Task<HashSet<string>>> fetchExistingIds,
        Func<IEnumerable<TDomainModel>, Task> addRange,
        Func<IEnumerable<TDomainModel>, Task> updateRange
    )
        where TDomainModel : BaseModel
        where TData : class, DataContracts.Interfaces.IBaseSyncData =>
        new()
        {
            Name = name,
            FromRequest = fromRequest,
            FetchUpdatedSince = fetchUpdatedSince,
            FetchExistingIds = fetchExistingIds,
            AddRange = items => addRange(items),
            UpdateRange = items => updateRange(items),
        };

    private static SyncEntityDescriptor<TDomainModel, TData> ReceiveOnly<TDomainModel, TData>(
        string name,
        Func<string, DateTime, CancellationToken, Task<List<TDomainModel>>> fetchUpdatedSince
    )
        where TDomainModel : BaseModel
        where TData : class, DataContracts.Interfaces.IBaseSyncData =>
        new()
        {
            Name = name,
            FromRequest = _ => new List<TData>(),
            FetchUpdatedSince = fetchUpdatedSince,
            ReceiveOnly = true,
        };
}
