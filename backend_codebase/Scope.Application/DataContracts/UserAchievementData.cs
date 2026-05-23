using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record UserAchievementData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string AchievementDefinitionId { get; init; }
    public required DateTime AchievedAt { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
