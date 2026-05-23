using Scope.Domain.Entities.Habits;

namespace Scope.Api.DTO.Habits;

public record UpdatePublishedHabitRequestDto
{
    public required string PremadeHabitId { get; init; }
    public required string HabitName { get; init; }
    public required string Description { get; init; }
    public required bool IsBadHabit { get; init; }
    public required string IconCode { get; init; }
    public required HabitCategoryType CategoryType { get; init; }
    public required UpdatePublishedHabitIntervalDto HabitInterval { get; init; }
    public int? StatStrength { get; init; }
    public int? StatIntelligence { get; init; }
    public int? StatSocial { get; init; }
    public int? StatVitality { get; init; }
    public int? StatClarity { get; init; }
    public int? StatCharisma { get; init; }
    public int? StatWillpower { get; init; }
}

public record UpdatePublishedHabitIntervalDto
{
    public required GoalIntervalType GoalIntervalType { get; init; }
    public required ShowHabitIntervalType ShowHabitIntervalType { get; init; }
    public required string ShowHabitOnDays { get; init; }
    public required double CompletionGoal { get; init; }
}

public record UpdatePublishedHabitResponseDto;
