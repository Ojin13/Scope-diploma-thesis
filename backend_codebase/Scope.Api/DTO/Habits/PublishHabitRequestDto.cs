using Scope.Domain.Entities.Habits;

namespace Scope.Api.DTO.Habits;

public record PublishHabitRequestDto
{
    public required string HabitName { get; init; }
    public required string Description { get; init; }
    public required bool IsBadHabit { get; init; }
    public required string IconCode { get; init; }
    public required HabitCategoryType CategoryType { get; init; }
    public required PublishHabitUnitDto HabitUnit { get; init; }
    public required PublishHabitIntervalDto HabitInterval { get; init; }
    public int? StatStrength { get; init; }
    public int? StatIntelligence { get; init; }
    public int? StatSocial { get; init; }
    public int? StatVitality { get; init; }
    public int? StatClarity { get; init; }
    public int? StatCharisma { get; init; }
    public int? StatWillpower { get; init; }
}

public record PublishHabitUnitDto
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public required UnitType UnitType { get; init; }
    public required bool IsGlobal { get; init; }
}

public record PublishHabitIntervalDto
{
    public required GoalIntervalType GoalIntervalType { get; init; }
    public required ShowHabitIntervalType ShowHabitIntervalType { get; init; }
    public required string ShowHabitOnDays { get; init; }
    public required double CompletionGoal { get; init; }
    public required string HabitUnitId { get; init; }
    public required string GoalUnitId { get; init; }
}
