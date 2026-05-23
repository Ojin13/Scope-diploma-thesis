using Scope.Infrastructure.Entities.Habits;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Goals;

public class GoalHabitConnectorEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required string GoalId { get; set; }
    public required string HabitId { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual GoalEntity? Goal { get; set; }
    public virtual HabitEntity? Habit { get; set; }
}
