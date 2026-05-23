using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Goals;

namespace Scope.Application.DataContracts;

public record GoalData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required string TimePeriodId { get; init; }
    public GoalCategoryType? CategoryType { get; init; }
    public required bool IsCompleted { get; init; }
    public required DateTime Started { get; init; }
    public string? ParentGoalId { get; init; }
    public DateTime? Deadline { get; init; }
    public string? PremadeGoalId { get; init; }
    public bool AllowUnorderedCompletion { get; init; }

    public int SortOrder { get; init; }
    public string? PremadeDungeonId { get; init; }
    public string? ImagePath { get; init; }
    public bool IsContainer { get; init; }
    public bool IsRootParent { get; init; }
    public string? Motivation { get; init; }
    public string? DesiredOutcome { get; init; }
    public bool WeeklyRetrospectionEnabled { get; init; }
    public bool MonthlyRetrospectionEnabled { get; init; }
    public int? ReflectionReminderMinuteOfDay { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
