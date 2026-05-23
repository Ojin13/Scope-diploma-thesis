using MediatR;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.Handlers.PublishHabit;

public record PublishHabitCommand : IRequest<PublishHabitResult>
{
    public required string UserId { get; init; }
    public required string HabitName { get; init; }
    public required string Description { get; init; }
    public required bool IsBadHabit { get; init; }
    public required string IconCode { get; init; }
    public required HabitCategoryType CategoryType { get; init; }
    public required PublishHabitUnitData HabitUnit { get; init; }
    public required PublishHabitIntervalData HabitInterval { get; init; }
    public int? StatStrength { get; init; }
    public int? StatIntelligence { get; init; }
    public int? StatSocial { get; init; }
    public int? StatVitality { get; init; }
    public int? StatClarity { get; init; }
    public int? StatCharisma { get; init; }
    public int? StatWillpower { get; init; }
}

public record PublishHabitUnitData
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public required UnitType UnitType { get; init; }
    public required bool IsGlobal { get; init; }
}

public record PublishHabitIntervalData
{
    public required GoalIntervalType GoalIntervalType { get; init; }
    public required ShowHabitIntervalType ShowHabitIntervalType { get; init; }
    public required string ShowHabitOnDays { get; init; }
    public required double CompletionGoal { get; init; }
    public required string HabitUnitId { get; init; }
    public required string GoalUnitId { get; init; }
}

public record PublishHabitResult
{
    public required string PremadeHabitId { get; init; }
}
