using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record PremadeDungeonRequiredHabitData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string PremadeDungeonId { get; init; }
    public required string PremadeHabitId { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
