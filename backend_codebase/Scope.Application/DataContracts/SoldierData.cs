using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Soldiers;

namespace Scope.Application.DataContracts;

public record SoldierData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string HabitId { get; init; }
    public required string Name { get; init; }
    public required SoldierClassType SoldierClass { get; init; }
    public required int Armor { get; init; }
    public required int Strength { get; init; }
    public required int Intelligence { get; init; }
    public required int Speed { get; init; }
    public required int Luck { get; init; }
    public required int Vitality { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
