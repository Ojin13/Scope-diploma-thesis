using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record PremadeDungeonEncounterData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string PremadeDungeonId { get; init; }
    public required int SortOrder { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
