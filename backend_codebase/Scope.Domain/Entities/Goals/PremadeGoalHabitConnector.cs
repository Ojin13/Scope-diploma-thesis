namespace Scope.Domain.Entities.Goals;

public class PremadeGoalHabitConnector : BaseModel
{
    public required string PremadeGoalId { get; set; }
    public required string PremadeHabitId { get; set; }
}
