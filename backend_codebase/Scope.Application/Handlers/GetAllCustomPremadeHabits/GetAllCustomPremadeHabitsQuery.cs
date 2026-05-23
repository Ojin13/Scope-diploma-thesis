using MediatR;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.Handlers.GetAllCustomPremadeHabits;

public record GetAllCustomPremadeHabitsQuery : IRequest<GetAllCustomPremadeHabitsResult>;

public record GetAllCustomPremadeHabitsResult
{
    public required List<CustomPremadeHabitData> Habits { get; init; }
}

public record CustomPremadeHabitData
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
    public string? CustomBannerImageFilename { get; init; }
    public required int NumberOfUsers { get; init; }
    public required string AuthorId { get; init; }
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

    public required CustomPremadeHabitUnitData Unit { get; init; }
    public required CustomPremadeHabitIntervalData Interval { get; init; }
}

public record CustomPremadeHabitUnitData
{
    public required string Id { get; init; }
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

public record CustomPremadeHabitIntervalData
{
    public required string Id { get; init; }
    public string? HabitId { get; init; }
    public required GoalIntervalType GoalIntervalType { get; init; }
    public required ShowHabitIntervalType ShowHabitIntervalType { get; init; }
    public required string ShowHabitOnDays { get; init; }
    public required DateTime StartDate { get; init; }
    public DateTime? EndDate { get; init; }
    public required double CompletionGoal { get; init; }
    public required bool IsGlobal { get; init; }
    public required string HabitUnitId { get; init; }
    public required string GoalUnitId { get; init; }
    public required bool IsTemplate { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
