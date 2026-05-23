namespace Scope.Domain.Entities.Habits;

public class HabitInterval : BaseModel
{
    public string? UserId { get; set; }
    public string? HabitId { get; set; }
    public required GoalIntervalType GoalIntervalType { get; set; }
    public required ShowHabitIntervalType ShowHabitIntervalType { get; set; }
    public required string ShowHabitOnDays { get; set; }
    public required DateTime StartDate { get; set; }
    public DateTime? EndDate { get; set; }
    public required double CompletionGoal { get; set; }
    public required bool IsGlobal { get; set; }
    public required string HabitUnitId { get; set; }
    public required string GoalUnitId { get; set; }
    public required bool IsTemplate { get; set; }
}
