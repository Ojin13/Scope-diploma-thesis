using Scope.Domain.Entities.Tasks;

namespace Scope.Application.Tests.TestUtilities.TestDataBuilders;

public class TaskModelBuilder
{
    private static readonly DateTime DefaultTimestamp = DateTime.UtcNow;

    private string _id = Guid.NewGuid().ToString();
    private string _userId = "user-1";
    private string _name = "Test Task";
    private string _description = "Test Description";
    private TaskPriorityType _priority = TaskPriorityType.Normal;
    private int _difficulty = 3;
    private bool _isCompleted;
    private string _timePeriodId = Guid.NewGuid().ToString();
    private string? _parentTaskId;
    private string? _projectId;
    private int _sortOrder;
    private DateTime _createdAt = DefaultTimestamp;
    private DateTime _updatedAt = DefaultTimestamp;
    private bool _isDeleted;

    public TaskModelBuilder WithId(string id)
    {
        _id = id;
        return this;
    }

    public TaskModelBuilder WithUserId(string userId)
    {
        _userId = userId;
        return this;
    }

    public TaskModelBuilder WithName(string name)
    {
        _name = name;
        return this;
    }

    public TaskModelBuilder WithDescription(string description)
    {
        _description = description;
        return this;
    }

    public TaskModelBuilder WithPriority(TaskPriorityType priority)
    {
        _priority = priority;
        return this;
    }

    public TaskModelBuilder WithDifficulty(int difficulty)
    {
        _difficulty = difficulty;
        return this;
    }

    public TaskModelBuilder WithIsCompleted(bool isCompleted)
    {
        _isCompleted = isCompleted;
        return this;
    }

    public TaskModelBuilder WithTimePeriodId(string timePeriodId)
    {
        _timePeriodId = timePeriodId;
        return this;
    }

    public TaskModelBuilder WithProjectId(string? projectId)
    {
        _projectId = projectId;
        return this;
    }

    public TaskModelBuilder WithParentTaskId(string? parentTaskId)
    {
        _parentTaskId = parentTaskId;
        return this;
    }

    public TaskModelBuilder WithSortOrder(int sortOrder)
    {
        _sortOrder = sortOrder;
        return this;
    }

    public TaskModelBuilder WithCreatedAt(DateTime createdAt)
    {
        _createdAt = createdAt;
        return this;
    }

    public TaskModelBuilder WithUpdatedAt(DateTime updatedAt)
    {
        _updatedAt = updatedAt;
        return this;
    }

    public TaskModelBuilder WithIsDeleted(bool isDeleted)
    {
        _isDeleted = isDeleted;
        return this;
    }

    public TaskModel Build() =>
        new()
        {
            Id = _id,
            UserId = _userId,
            Name = _name,
            Description = _description,
            Priority = _priority,
            Difficulty = _difficulty,
            IsCompleted = _isCompleted,
            TimePeriodId = _timePeriodId,
            ParentTaskId = _parentTaskId,
            ProjectId = _projectId,
            SortOrder = _sortOrder,
            CreatedAt = _createdAt,
            UpdatedAt = _updatedAt,
            IsDeleted = _isDeleted,
        };
}
