using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record GoalHabitConnectorData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string GoalId { get; init; }
    public required string HabitId { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
