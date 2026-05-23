using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Entities.Goals;

public class PremadeGoalHabitConnectorEntity : BaseEntity
{
    public required string PremadeGoalId { get; set; }
    public required string PremadeHabitId { get; set; }

    // Navigation properties
    public virtual PremadeGoalEntity? PremadeGoal { get; set; }
    public virtual PremadeHabitEntity? PremadeHabit { get; set; }
}
