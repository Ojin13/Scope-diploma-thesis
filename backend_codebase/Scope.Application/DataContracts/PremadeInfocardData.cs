using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record PremadeInfocardData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public required string Content { get; init; }
    public required string PremadeGoalId { get; init; }
    public string? ImagePath { get; init; }
    public int SortOrder { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
