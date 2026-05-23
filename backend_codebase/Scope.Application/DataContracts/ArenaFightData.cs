using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record ArenaFightData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string OpponentId { get; init; }
    public required bool IsVictory { get; init; }
    public required int NumberOfTurns { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
