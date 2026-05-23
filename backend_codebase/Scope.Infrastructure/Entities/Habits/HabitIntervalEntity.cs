using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Habits;

public class HabitIntervalEntity : BaseEntity
{
    public string? UserId { get; set; }
    public string? HabitId { get; set; }
    public required bool IsTemplate { get; set; }
    public required GoalIntervalType GoalIntervalType { get; set; }
    public required ShowHabitIntervalType ShowHabitIntervalType { get; set; }

    [MaxLength(256)]
    public required string ShowHabitOnDays { get; set; }

    public required DateTime StartDate { get; set; }
    public DateTime? EndDate { get; set; }
    public required double CompletionGoal { get; set; }
    public required bool IsGlobal { get; set; }
    public required string HabitUnitId { get; set; }
    public required string GoalUnitId { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual HabitEntity? Habit { get; set; }
    public virtual HabitUnitEntity? HabitUnit { get; set; }
    public virtual HabitUnitEntity? GoalUnit { get; set; }
}
