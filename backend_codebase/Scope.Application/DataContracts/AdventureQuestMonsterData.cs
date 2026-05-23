using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record AdventureQuestMonsterData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string AdventureQuestId { get; init; }
    public required string PremadeMonsterId { get; init; }
    public string? UserId { get; init; }
    public required int Level { get; init; }
    public required int Position { get; init; }
    public double PowerScalar { get; init; } = 1.0;
    public bool IsBoss { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
