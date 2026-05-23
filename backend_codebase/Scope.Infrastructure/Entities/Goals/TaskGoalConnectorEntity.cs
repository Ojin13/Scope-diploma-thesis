using Scope.Infrastructure.Entities.Tasks;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Goals;

public class TaskGoalConnectorEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required string GoalId { get; set; }
    public required string TaskId { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual GoalEntity? Goal { get; set; }
    public virtual TaskEntity? Task { get; set; }
}
