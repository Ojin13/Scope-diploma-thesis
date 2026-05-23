using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Tasks;

namespace Scope.Application.DataContracts;

public record TaskData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public TaskPriorityType? Priority { get; init; }
    public int? Difficulty { get; init; }
    public required bool IsCompleted { get; init; }
    public required string TimePeriodId { get; init; }
    public string? ParentTaskId { get; init; }
    public string? ProjectId { get; init; }

    // Set when the task was cloned from a premade template.
    // Nulled automatically when the template is deleted.
    public string? PremadeTaskId { get; init; }

    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }

    public int SortOrder { get; init; }
}
