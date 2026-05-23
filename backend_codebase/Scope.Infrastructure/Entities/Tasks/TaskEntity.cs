using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Tasks;
using Scope.Infrastructure.Entities.Goals;
using Scope.Infrastructure.Entities.Projects;
using Scope.Infrastructure.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Tasks;

public class TaskEntity : BaseEntity
{
    [MaxLength(2048)]
    public required string Name { get; set; }

    [MaxLength(4096)]
    public required string Description { get; set; }
    public required string UserId { get; set; }

    public TaskPriorityType? Priority { get; set; }

    public int? Difficulty { get; set; }

    public required bool IsCompleted { get; set; }
    public required string TimePeriodId { get; set; }
    public string? ParentTaskId { get; set; }

    [MaxLength(36)]
    public string? ProjectId { get; set; }

    // Set when the task was cloned from a premade template. Mirrors the
    // client tasks.premade_task_id column. Nulled when the template is
    // deleted.
    public string? PremadeTaskId { get; set; }

    public int SortOrder { get; set; }

    public virtual TaskEntity? ParentTask { get; set; }
    public virtual TimePeriodEntity? TimePeriod { get; set; }
    public virtual UserEntity? User { get; set; }
    public virtual ProjectEntity? Project { get; set; }
    public virtual PremadeTaskEntity? PremadeTask { get; set; }
}
