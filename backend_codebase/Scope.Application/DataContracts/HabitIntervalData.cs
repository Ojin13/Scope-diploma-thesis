using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Habits;

namespace Scope.Application.DataContracts;

public record HabitIntervalData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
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
