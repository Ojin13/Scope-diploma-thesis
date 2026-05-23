using System.ComponentModel.DataAnnotations;

namespace Scope.Infrastructure.Entities.Goals;

public class PremadeInfocardEntity : BaseEntity
{
    [MaxLength(2048)]
    public required string Name { get; set; }

    [MaxLength(65536)]
    public required string Content { get; set; }

    public required string PremadeGoalId { get; set; }

    [MaxLength(1024)]
    public string? ImagePath { get; set; }

    public int SortOrder { get; set; }

    // Navigation properties
    public virtual PremadeGoalEntity? PremadeGoal { get; set; }
}
