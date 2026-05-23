using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.DataContracts;

public record PremadeHabitData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required bool IsBadHabit { get; init; }
    public required UnitType AcceptedUnitType { get; init; }
    public required string UnitId { get; init; }
    public required string IntervalId { get; init; }
    public required HabitCategoryType CategoryType { get; init; }
    public required string IconCode { get; init; }
    public string? BannerImageLocalPath { get; init; }
    public string? CustomBannerImageFilename { get; init; }
    public required int NumberOfUsers { get; init; }
    public required bool IsArchived { get; init; }
    public required bool IsGoalExclusive { get; init; }
    public string? AuthorId { get; init; }
    public int? StatStrength { get; init; }
    public int? StatIntelligence { get; init; }
    public int? StatSocial { get; init; }
    public int? StatVitality { get; init; }
    public int? StatClarity { get; init; }
    public int? StatCharisma { get; init; }
    public int? StatWillpower { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
