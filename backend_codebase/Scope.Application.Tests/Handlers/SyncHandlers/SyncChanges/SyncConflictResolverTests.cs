using AutoMapper;
using Scope.Application.DataContracts;
using Scope.Application.Handlers.SyncChanges;
using Scope.Application.Mappings;
using Scope.Domain.Entities.Tasks;

namespace Scope.Application.Tests.Handlers.SyncHandlers.SyncChanges;

public class SyncConflictResolverTests
{
    private readonly IMapper _mapper;

    public SyncConflictResolverTests()
    {
        var config = new MapperConfiguration(cfg => cfg.AddProfile<SyncMappingProfile>());
        _mapper = config.CreateMapper();
    }

    [Fact]
    public async Task ShouldInsertNewEntities_WhenNotInExistingIdsAndNotDeleted()
    {
        // Arrange
        var newTaskData = CreateTaskData("task-1", isDeleted: false);
        var addedEntities = new List<TaskModel>();

        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [newTaskData],
            updatedEntitiesFromServer: [],
            existingIds: new HashSet<string>(),
            addRangeAsync: entities =>
            {
                addedEntities.AddRange(entities);
                return Task.CompletedTask;
            },
            updateRangeAsync: _ => Task.CompletedTask
        );

        // Assert
        result.Should().HaveCount(1);
        result[0].Id.Should().Be("task-1");
        addedEntities.Should().HaveCount(1);
        addedEntities[0].Id.Should().Be("task-1");
    }

    [Fact]
    public async Task ShouldEchoBornDeletedEntities_WithoutInserting()
    {
        // Arrange - client uploads an entity with IsDeleted=true that the
        // server has never seen (born-deleted: created + deleted locally
        // before the first sync, common with rapid re-equip/reroll flows).
        var deletedTaskData = CreateTaskData("task-1", isDeleted: true);
        var addedEntities = new List<TaskModel>();

        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [deletedTaskData],
            updatedEntitiesFromServer: [],
            existingIds: new HashSet<string>(),
            addRangeAsync: entities =>
            {
                addedEntities.AddRange(entities);
                return Task.CompletedTask;
            },
            updateRangeAsync: _ => Task.CompletedTask
        );

        // Assert - server must echo the entity back so the client clears
        // its needsSync flag (otherwise it re-uploads every cycle forever),
        // but must not insert a tombstone for a row that never existed.
        result.Should().HaveCount(1);
        result[0].Id.Should().Be("task-1");
        result[0].IsDeleted.Should().BeTrue();
        addedEntities.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldUpdateExistingEntity_WhenNoServerConflict()
    {
        // Arrange - entity exists in DB but has no server-side update
        var requestData = CreateTaskData("task-1", isDeleted: false, updatedAt: DateTime.UtcNow);
        var updatedEntities = new List<TaskModel>();

        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [requestData],
            updatedEntitiesFromServer: [],
            existingIds: new HashSet<string> { "task-1" },
            addRangeAsync: _ => Task.CompletedTask,
            updateRangeAsync: entities =>
            {
                updatedEntities.AddRange(entities);
                return Task.CompletedTask;
            }
        );

        // Assert - no server entity means updatedDbModel is null, so request wins
        result.Should().HaveCount(1);
        result[0].Id.Should().Be("task-1");
        updatedEntities.Should().HaveCount(1);
    }

    [Fact]
    public async Task ShouldUseRequestData_WhenRequestIsNewerAndServerNotDeleted()
    {
        // Arrange
        var serverTime = DateTime.UtcNow.AddHours(-1);
        var requestTime = DateTime.UtcNow;

        var requestData = CreateTaskData(
            "task-1",
            isDeleted: false,
            updatedAt: requestTime,
            name: "Updated Name"
        );
        var serverModel = CreateTaskModel(
            "task-1",
            isDeleted: false,
            updatedAt: serverTime,
            name: "Old Name"
        );
        var updatedEntities = new List<TaskModel>();

        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [requestData],
            updatedEntitiesFromServer: [serverModel],
            existingIds: new HashSet<string> { "task-1" },
            addRangeAsync: _ => Task.CompletedTask,
            updateRangeAsync: entities =>
            {
                updatedEntities.AddRange(entities);
                return Task.CompletedTask;
            }
        );

        // Assert - request is newer, server not deleted → request wins
        result.Should().HaveCount(1);
        result[0].Name.Should().Be("Updated Name");
        updatedEntities.Should().HaveCount(1);
    }

    [Fact]
    public async Task ShouldUseServerData_WhenServerIsNewerOrEqual()
    {
        // Arrange
        var serverTime = DateTime.UtcNow;
        var requestTime = DateTime.UtcNow.AddHours(-1);

        var requestData = CreateTaskData(
            "task-1",
            isDeleted: false,
            updatedAt: requestTime,
            name: "Old Client"
        );
        var serverModel = CreateTaskModel(
            "task-1",
            isDeleted: false,
            updatedAt: serverTime,
            name: "Server Name"
        );

        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [requestData],
            updatedEntitiesFromServer: [serverModel],
            existingIds: new HashSet<string> { "task-1" },
            addRangeAsync: _ => Task.CompletedTask,
            updateRangeAsync: _ => Task.CompletedTask
        );

        // Assert - server has newer timestamp → server wins
        result.Should().HaveCount(1);
        result[0].Name.Should().Be("Server Name");
    }

    [Fact]
    public async Task ShouldUseServerData_WhenServerIsDeletedEvenIfRequestIsNewer()
    {
        // Arrange - delete-always-wins
        var serverTime = DateTime.UtcNow.AddHours(-1);
        var requestTime = DateTime.UtcNow;

        var requestData = CreateTaskData("task-1", isDeleted: false, updatedAt: requestTime);
        var serverModel = CreateTaskModel("task-1", isDeleted: true, updatedAt: serverTime);
        var updatedEntities = new List<TaskModel>();

        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [requestData],
            updatedEntitiesFromServer: [serverModel],
            existingIds: new HashSet<string> { "task-1" },
            addRangeAsync: _ => Task.CompletedTask,
            updateRangeAsync: entities =>
            {
                updatedEntities.AddRange(entities);
                return Task.CompletedTask;
            }
        );

        // Assert - server is deleted → server wins (delete-always-wins)
        result.Should().HaveCount(1);
        result[0].IsDeleted.Should().BeTrue();
        updatedEntities.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldAppendUnhandledServerUpdates()
    {
        // Arrange - server has an update the client doesn't know about
        var serverModel = CreateTaskModel(
            "task-server-only",
            isDeleted: false,
            updatedAt: DateTime.UtcNow
        );

        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [],
            updatedEntitiesFromServer: [serverModel],
            existingIds: new HashSet<string>(),
            addRangeAsync: _ => Task.CompletedTask,
            updateRangeAsync: _ => Task.CompletedTask
        );

        // Assert - server-only updates appended
        result.Should().HaveCount(1);
        result[0].Id.Should().Be("task-server-only");
    }

    [Fact]
    public async Task ShouldCallAddRangeAsync_WithNewEntities()
    {
        // Arrange
        var newTasks = new List<TaskData>
        {
            CreateTaskData("new-1", isDeleted: false),
            CreateTaskData("new-2", isDeleted: false),
        };
        var addedEntities = new List<TaskModel>();

        // Act
        await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: newTasks,
            updatedEntitiesFromServer: [],
            existingIds: new HashSet<string>(),
            addRangeAsync: entities =>
            {
                addedEntities.AddRange(entities);
                return Task.CompletedTask;
            },
            updateRangeAsync: _ => Task.CompletedTask
        );

        // Assert
        addedEntities.Should().HaveCount(2);
        addedEntities.Select(e => e.Id).Should().Contain(["new-1", "new-2"]);
    }

    [Fact]
    public async Task ShouldCallUpdateRangeAsync_WithModifiedEntities()
    {
        // Arrange
        var serverTime = DateTime.UtcNow.AddHours(-1);
        var requestTime = DateTime.UtcNow;

        var requestData = CreateTaskData("task-1", isDeleted: false, updatedAt: requestTime);
        var serverModel = CreateTaskModel("task-1", isDeleted: false, updatedAt: serverTime);
        var updatedEntities = new List<TaskModel>();

        // Act
        await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [requestData],
            updatedEntitiesFromServer: [serverModel],
            existingIds: new HashSet<string> { "task-1" },
            addRangeAsync: _ => Task.CompletedTask,
            updateRangeAsync: entities =>
            {
                updatedEntities.AddRange(entities);
                return Task.CompletedTask;
            }
        );

        // Assert
        updatedEntities.Should().HaveCount(1);
        updatedEntities[0].Id.Should().Be("task-1");
    }

    [Fact]
    public async Task ShouldReturnEmptyResult_WhenNoData()
    {
        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [],
            updatedEntitiesFromServer: [],
            existingIds: new HashSet<string>(),
            addRangeAsync: _ => Task.CompletedTask,
            updateRangeAsync: _ => Task.CompletedTask
        );

        // Assert
        result.Should().BeEmpty();
    }

    [Fact]
    public async Task ShouldUseServerData_WhenTimestampsAreExactlyEqual()
    {
        // Arrange - equal timestamps should resolve to server wins
        var sameTime = DateTime.UtcNow;

        var requestData = CreateTaskData(
            "task-1",
            isDeleted: false,
            updatedAt: sameTime,
            name: "Client Name"
        );
        var serverModel = CreateTaskModel(
            "task-1",
            isDeleted: false,
            updatedAt: sameTime,
            name: "Server Name"
        );
        var updatedEntities = new List<TaskModel>();

        // Act
        var result = await SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
            _mapper,
            syncDataFromRequest: [requestData],
            updatedEntitiesFromServer: [serverModel],
            existingIds: new HashSet<string> { "task-1" },
            addRangeAsync: _ => Task.CompletedTask,
            updateRangeAsync: entities =>
            {
                updatedEntities.AddRange(entities);
                return Task.CompletedTask;
            }
        );

        // Assert - server wins when timestamps are equal (< comparison, not <=)
        result.Should().HaveCount(1);
        result[0].Name.Should().Be("Server Name");
        updatedEntities.Should().BeEmpty();
    }

    // Error handling.

    [Fact]
    public async Task ShouldNotCallUpdateRangeAsync_WhenAddRangeAsyncFails()
    {
        // Arrange - mix of new + existing entities; addRangeAsync fails early
        var newTask = CreateTaskData("task-new", isDeleted: false);
        var existingTask = CreateTaskData(
            "task-existing",
            isDeleted: false,
            updatedAt: DateTime.UtcNow
        );
        var updateCalled = false;

        // Act
        var act = () =>
            SyncConflictResolver.ResolveEntityUpdates<TaskModel, TaskData>(
                _mapper,
                syncDataFromRequest: [newTask, existingTask],
                updatedEntitiesFromServer: [],
                existingIds: new HashSet<string> { "task-existing" },
                addRangeAsync: _ => throw new Exception("Insert failed"),
                updateRangeAsync: _ =>
                {
                    updateCalled = true;
                    return Task.CompletedTask;
                }
            );

        // Assert - addRangeAsync runs first (line 48), so updateRangeAsync (line 103) never reached
        await act.Should().ThrowAsync<Exception>();
        updateCalled.Should().BeFalse();
    }

    #region Helpers

    private static TaskData CreateTaskData(
        string id,
        bool isDeleted,
        DateTime? updatedAt = null,
        string name = "Test Task"
    )
    {
        return new TaskData
        {
            Id = id,
            UserId = "user-1",
            Name = name,
            Description = "desc",
            Priority = TaskPriorityType.Normal,
            Difficulty = 3,
            IsCompleted = false,
            TimePeriodId = "tp-1",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = updatedAt ?? DateTime.UtcNow,
            IsDeleted = isDeleted,
        };
    }

    private static TaskModel CreateTaskModel(
        string id,
        bool isDeleted,
        DateTime? updatedAt = null,
        string name = "Test Task"
    )
    {
        return new TaskModel
        {
            Id = id,
            UserId = "user-1",
            Name = name,
            Description = "desc",
            Priority = TaskPriorityType.Normal,
            Difficulty = 3,
            IsCompleted = false,
            TimePeriodId = "tp-1",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = updatedAt ?? DateTime.UtcNow,
            IsDeleted = isDeleted,
        };
    }

    #endregion
}
