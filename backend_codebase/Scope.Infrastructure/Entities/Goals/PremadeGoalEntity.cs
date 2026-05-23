using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Entities.Goals;

public class PremadeGoalEntity : BaseEntity
{
    [MaxLength(2048)]
    public required string Name { get; set; }

    [MaxLength(4096)]
    public required string Description { get; set; }

    public required int Difficulty { get; set; }
    public required GoalCategoryType CategoryType { get; set; }

    public TimePeriodType TimePeriodType { get; set; } = TimePeriodType.Month;

    public bool AllowUnorderedCompletion { get; set; }
    public int NumberOfUsers { get; set; }

    [MaxLength(512)]
    public string? BannerFilename { get; set; }

    public string? ParentPremadeGoalId { get; set; }
    public int TimePeriodOffset { get; set; }
    public int SortOrder { get; set; }
    public string? PremadeDungeonId { get; set; }

    [MaxLength(1024)]
    public string? ImagePath { get; set; }

    public bool IsContainer { get; set; }

    // Navigation properties
    public virtual PremadeGoalEntity? ParentPremadeGoal { get; set; }
    public virtual PremadeDungeonEntity? PremadeDungeon { get; set; }
}
