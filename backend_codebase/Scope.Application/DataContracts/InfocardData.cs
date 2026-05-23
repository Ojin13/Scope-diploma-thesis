using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record InfocardData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public required string Content { get; init; }
    public bool IsRead { get; init; }
    public required string TimePeriodId { get; init; }
    public required string GoalId { get; init; }
    public string? ImagePath { get; init; }
    public int SortOrder { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
