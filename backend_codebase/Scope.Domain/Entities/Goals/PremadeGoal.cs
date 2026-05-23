using Scope.Domain.Entities.TimePeriods;

namespace Scope.Domain.Entities.Goals;

public class PremadeGoal : BaseModel
{
    public required string Name { get; set; }
    public required string Description { get; set; }
    public required int Difficulty { get; set; }
    public required GoalCategoryType CategoryType { get; set; }

    public TimePeriodType TimePeriodType { get; set; } = TimePeriodType.Month;
    public bool AllowUnorderedCompletion { get; set; }
    public int NumberOfUsers { get; set; }
    public string? BannerFilename { get; set; }
    public string? ParentPremadeGoalId { get; set; }
    public int TimePeriodOffset { get; set; }
    public int SortOrder { get; set; }
    public string? PremadeDungeonId { get; set; }
    public string? ImagePath { get; set; }
    public bool IsContainer { get; set; }
}
