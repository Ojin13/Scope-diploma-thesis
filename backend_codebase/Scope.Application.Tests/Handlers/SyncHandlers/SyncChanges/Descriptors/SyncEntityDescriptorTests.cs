using AutoMapper;
using Scope.Application.DataContracts;
using Scope.Application.Handlers.SyncChanges;
using Scope.Application.Handlers.SyncChanges.Descriptors;
using Scope.Application.Mappings;
using Scope.Domain.Entities.Tasks;

namespace Scope.Application.Tests.Handlers.SyncHandlers.SyncChanges.Descriptors;

// Covers what the descriptor adds on top of SyncConflictResolver (which
// SyncConflictResolverTests exhaustively covers): delegate wiring,
// container population, LastUpdatedFromServer exposure, and the
// receive-only short circuit.
public class SyncEntityDescriptorTests
{
    private readonly IMapper _mapper = new MapperConfiguration(cfg =>
        cfg.AddProfile<SyncMappingProfile>()
    ).CreateMapper();

    [Fact]
    public async Task BidirectionalDescriptor_StagesInsertsAndPopulatesContainer()
    {
        var addedEntities = new List<TaskModel>();
        var updatedEntities = new List<TaskModel>();
        var taskId = Guid.NewGuid().ToString();
        var existingIdsFromDb = new HashSet<string>();
        var serverUpdates = new List<TaskModel>();
        var descriptor = BuildTaskDescriptor(
            fetchExistingIds: _ => Task.FromResult(existingIdsFromDb),
            fetchUpdatedSince: (_, _, _) => Task.FromResult(serverUpdates),
            addRange: items =>
            {
                addedEntities.AddRange(items);
                return Task.CompletedTask;
            },
            updateRange: items =>
            {
                updatedEntities.AddRange(items);
                return Task.CompletedTask;
            }
        );

        var newTask = NewTaskData(taskId, isDeleted: false);
        var command = CommandWithTasks(newTask);
        var container = new SyncResultContainer();

        await descriptor.ExecuteAsync("u1", command, container, _mapper, CancellationToken.None);

        addedEntities.Should().ContainSingle(e => e.Id == taskId);
        updatedEntities.Should().BeEmpty();
        container.Get<TaskData>().Should().ContainSingle(t => t.Id == taskId);
        descriptor.LastUpdatedFromServer.Should().BeEmpty();
    }

    [Fact]
    public async Task LastUpdatedFromServer_ExposesRawFetchForCrossStepOrchestration()
    {
        // Critical: the handler still has pre-refactor cross-step code
        // (TimePeriod reference collection) that needs the raw server list,
        // not just the post-conflict TData. If this property ever stops
        // exposing the pre-resolution fetch, TimePeriod collection silently
        // drops rows updated only on the server side.
        var serverSideTask = new TaskModel
        {
            Id = "t1",
            UserId = "u1",
            Name = "server-side",
            Description = "",
            IsCompleted = false,
            TimePeriodId = "tp-1",
            CreatedAt = DateTime.UtcNow.AddHours(-1),
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };
        var descriptor = BuildTaskDescriptor(
            fetchExistingIds: _ => Task.FromResult(new HashSet<string> { "t1" }),
            fetchUpdatedSince: (_, _, _) => Task.FromResult(new List<TaskModel> { serverSideTask })
        );

        var container = new SyncResultContainer();
        await descriptor.ExecuteAsync(
            "u1",
            CommandWithTasks(),
            container,
            _mapper,
            CancellationToken.None
        );

        descriptor.LastUpdatedFromServer.Should().ContainSingle(t => t.Id == "t1");
    }

    [Fact]
    public async Task ReceiveOnlyDescriptor_SkipsExistingIdFetch_AndAddRange()
    {
        // Premade-style descriptors should map server updates directly into
        // the container without touching the write-side delegates. The write
        // delegates are intentionally not set - if the descriptor ever
        // tries to call them on a receive-only path, a NullReferenceException
        // surfaces the regression here.
        var fetchExistingIdsCalls = 0;
        var descriptor = new SyncEntityDescriptor<TaskModel, TaskData>
        {
            Name = "premade-task-like",
            FromRequest = _ => new List<TaskData>(),
            FetchUpdatedSince = (_, _, _) =>
                Task.FromResult(
                    new List<TaskModel>
                    {
                        new()
                        {
                            Id = "p1",
                            UserId = string.Empty,
                            Name = "premade",
                            Description = "",
                            IsCompleted = false,
                            TimePeriodId = "tp-1",
                            CreatedAt = DateTime.UtcNow,
                            UpdatedAt = DateTime.UtcNow,
                            IsDeleted = false,
                        },
                    }
                ),
            FetchExistingIds = _ =>
            {
                fetchExistingIdsCalls++;
                return Task.FromResult(new HashSet<string>());
            },
            ReceiveOnly = true,
            // AddRange/UpdateRange deliberately not set
        };

        var container = new SyncResultContainer();
        await descriptor.ExecuteAsync(
            "u1",
            CommandWithTasks(),
            container,
            _mapper,
            CancellationToken.None
        );

        fetchExistingIdsCalls.Should().Be(0);
        container.Get<TaskData>().Should().ContainSingle(t => t.Id == "p1");
    }

    [Fact]
    public async Task BidirectionalDescriptor_ThrowsWhenRepositoryDelegatesMissing()
    {
        var descriptor = new SyncEntityDescriptor<TaskModel, TaskData>
        {
            Name = "task-broken",
            FromRequest = r => r.TasksForSync,
            FetchUpdatedSince = (_, _, _) => Task.FromResult(new List<TaskModel>()),
            // FetchExistingIds / AddRange / UpdateRange intentionally missing
        };

        var act = async () =>
            await descriptor.ExecuteAsync(
                "u1",
                CommandWithTasks(NewTaskData("t1", isDeleted: false)),
                new SyncResultContainer(),
                _mapper,
                CancellationToken.None
            );

        await act.Should().ThrowAsync<InvalidOperationException>();
    }

    // Helpers.

    private static SyncEntityDescriptor<TaskModel, TaskData> BuildTaskDescriptor(
        Func<IEnumerable<string>, Task<HashSet<string>>>? fetchExistingIds = null,
        Func<string, DateTime, CancellationToken, Task<List<TaskModel>>>? fetchUpdatedSince = null,
        Func<List<TaskModel>, Task>? addRange = null,
        Func<List<TaskModel>, Task>? updateRange = null
    ) =>
        new()
        {
            Name = "task",
            FromRequest = r => r.TasksForSync,
            FetchUpdatedSince =
                fetchUpdatedSince ?? ((_, _, _) => Task.FromResult(new List<TaskModel>())),
            FetchExistingIds = fetchExistingIds ?? (_ => Task.FromResult(new HashSet<string>())),
            AddRange = addRange ?? (_ => Task.CompletedTask),
            UpdateRange = updateRange ?? (_ => Task.CompletedTask),
        };

    private static TaskData NewTaskData(string id, bool isDeleted) =>
        new()
        {
            Id = id,
            UserId = "u1",
            Name = "t",
            Description = "",
            IsCompleted = false,
            TimePeriodId = "tp-1",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = isDeleted,
        };

    private static SyncChangesCommand CommandWithTasks(params TaskData[] tasks) =>
        new()
        {
            LastSyncTime = DateTime.MinValue,
            TasksForSync = tasks.ToList(),
            TimePeriodsForSync = [],
            HabitUnitsForSync = [],
            HabitsForSync = [],
            HabitIntervalsForSync = [],
            HabitCompletionLogsForSync = [],
            HabitCompletionProjectionsForSync = [],
            SoldiersForSync = [],
            JournalEntriesForSync = [],
            GoalsForSync = [],
            GoalHabitConnectorsForSync = [],
            TaskGoalConnectorsForSync = [],
            PremadeGoalsForSync = [],
            PremadeTasksForSync = [],
            PremadeGoalHabitConnectorsForSync = [],
            ProjectsForSync = [],
            UserAchievementsForSync = [],
            ChecklistItemsForSync = [],
            ItemInstancesForSync = [],
            InventoryEntriesForSync = [],
            EquippedItemsForSync = [],
            DailyShopItemsForSync = [],
            WishlistItemsForSync = [],
            AdventureQuestsForSync = [],
            AdventureQuestMonstersForSync = [],
            ArenaFightsForSync = [],
            InfocardsForSync = [],
            DungeonFightsForSync = [],
            PremadeMonstersForSync = [],
            PremadeDungeonsForSync = [],
            PremadeDungeonEncountersForSync = [],
            PremadeDungeonMonstersForSync = [],
        };
}
