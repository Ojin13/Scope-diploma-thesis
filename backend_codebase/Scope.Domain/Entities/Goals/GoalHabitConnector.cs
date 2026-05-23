namespace Scope.Domain.Entities.Goals;

public class GoalHabitConnector : BaseModel
{
    public required string UserId { get; set; }
    public required string GoalId { get; set; }
    public required string HabitId { get; set; }
}
