using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Monsters;

namespace Scope.Application.DataContracts;

public record PremadeMonsterData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public MonsterClassType MonsterClass { get; init; }
    public required int ArmorWeight { get; init; }
    public required int StrengthWeight { get; init; }
    public required int IntelligenceWeight { get; init; }
    public required int SpeedWeight { get; init; }
    public required int LuckWeight { get; init; }
    public required int VitalityWeight { get; init; }
    public required string ImagePath { get; init; }
    public string? IconPath { get; init; }
    public string? Element { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
