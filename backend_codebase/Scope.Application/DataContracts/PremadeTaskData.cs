using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record PremadeTaskData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required string PremadeGoalId { get; init; }
    public string? ParentPremadeTaskId { get; init; }
    public int SortOrder { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
