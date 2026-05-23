using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.DataContracts;

public record HabitUnitData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public required UnitType UnitType { get; init; }
    public required bool IsGlobal { get; init; }
    public required bool IsArchived { get; init; }
    public required bool IsTemplate { get; init; }
    public required bool IsClonedFromPremade { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
