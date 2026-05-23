namespace Scope.Domain.Entities.Goals;

public class Goal : BaseModel
{
    public required string UserId { get; set; }
    public required string Name { get; set; }
    public required string Description { get; set; }
    public required string TimePeriodId { get; set; }
    public GoalCategoryType? CategoryType { get; set; }
    public required bool IsCompleted { get; set; }
    public required DateTime Started { get; set; }
    public string? ParentGoalId { get; set; }
    public DateTime? Deadline { get; set; }
    public string? PremadeGoalId { get; set; }
    public bool AllowUnorderedCompletion { get; set; }

    public int SortOrder { get; set; }
    public string? PremadeDungeonId { get; set; }
    public string? ImagePath { get; set; }
    public bool IsContainer { get; set; }
    public bool IsRootParent { get; set; }
    public string? Motivation { get; set; }
    public string? DesiredOutcome { get; set; }

    // Retrospection settings live on the root goal. They are carried on
    // every row to keep sync simple, sub goal values are ignored at runtime.
    public bool WeeklyRetrospectionEnabled { get; set; }
    public bool MonthlyRetrospectionEnabled { get; set; }
    public int? ReflectionReminderMinuteOfDay { get; set; }
}
