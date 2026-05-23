namespace Scope.Domain.Entities.Goals;

public class TaskGoalConnector : BaseModel
{
    public required string UserId { get; set; }
    public required string GoalId { get; set; }
    public required string TaskId { get; set; }
}
