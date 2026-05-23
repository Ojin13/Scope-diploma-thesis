namespace Scope.Domain.Entities.Tasks;

public enum TaskPriorityType
{
    Low = 0,
    Normal = 1,
    High = 2,
    Critical = 3,
}

public class TaskModel : BaseModel
{
    public required string UserId { get; set; }
    public required string Name { get; set; }
    public required string Description { get; set; }
    public TaskPriorityType? Priority { get; set; }
    public int? Difficulty { get; set; }
    public required bool IsCompleted { get; set; }
    public required string TimePeriodId { get; set; }
    public string? ParentTaskId { get; set; }
    public string? ProjectId { get; set; }

    // Set when the task was cloned from a premade template. Nulled
    // automatically when that template gets deleted.
    public string? PremadeTaskId { get; set; }

    public int SortOrder { get; set; }
}
