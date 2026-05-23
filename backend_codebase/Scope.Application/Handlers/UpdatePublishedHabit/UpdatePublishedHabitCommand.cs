using MediatR;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.Handlers.UpdatePublishedHabit;

public record UpdatePublishedHabitCommand : IRequest<UpdatePublishedHabitResult>
{
    public required string UserId { get; init; }
    public required string PremadeHabitId { get; init; }
    public required string HabitName { get; init; }
    public required string Description { get; init; }
    public required bool IsBadHabit { get; init; }
    public required string IconCode { get; init; }
    public required HabitCategoryType CategoryType { get; init; }
    public required UpdatePublishedHabitIntervalData HabitInterval { get; init; }
    public int? StatStrength { get; init; }
    public int? StatIntelligence { get; init; }
    public int? StatSocial { get; init; }
    public int? StatVitality { get; init; }
    public int? StatClarity { get; init; }
    public int? StatCharisma { get; init; }
    public int? StatWillpower { get; init; }
}

// Unit is intentionally not here, it cannot be changed after publishing.
public record UpdatePublishedHabitIntervalData
{
    public required GoalIntervalType GoalIntervalType { get; init; }
    public required ShowHabitIntervalType ShowHabitIntervalType { get; init; }
    public required string ShowHabitOnDays { get; init; }
    public required double CompletionGoal { get; init; }
}

public record UpdatePublishedHabitResult;
