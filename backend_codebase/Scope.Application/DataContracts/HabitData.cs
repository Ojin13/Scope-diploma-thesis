using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.DataContracts;

public record HabitData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required bool IsBadHabit { get; init; }
    public string? PremadeHabitId { get; init; }
    public required bool IsPublished { get; init; }
    public required string UnitId { get; init; }
    public required HabitCategoryType CategoryType { get; init; }
    public required string IconCode { get; init; }
    public required DateTime StartDate { get; init; }
    public DateTime? EndDate { get; init; }
    public int? StatStrength { get; init; }
    public int? StatIntelligence { get; init; }
    public int? StatSocial { get; init; }
    public int? StatVitality { get; init; }
    public int? StatClarity { get; init; }
    public int? StatCharisma { get; init; }
    public int? StatWillpower { get; init; }
    public int? ReminderMinuteOfDay { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
