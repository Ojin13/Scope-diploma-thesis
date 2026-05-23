using System.ComponentModel.DataAnnotations;

namespace Scope.Infrastructure.Entities.Goals;

public class PremadeTaskEntity : BaseEntity
{
    [MaxLength(2048)]
    public required string Name { get; set; }

    [MaxLength(4096)]
    public required string Description { get; set; }

    public required string PremadeGoalId { get; set; }
    public string? ParentPremadeTaskId { get; set; }

    public int SortOrder { get; set; }

    // Navigation properties
    public virtual PremadeGoalEntity? PremadeGoal { get; set; }
    public virtual PremadeTaskEntity? ParentPremadeTask { get; set; }
}
