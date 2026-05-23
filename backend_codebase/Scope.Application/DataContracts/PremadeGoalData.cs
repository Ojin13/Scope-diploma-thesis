using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Goals;
using Scope.Domain.Entities.TimePeriods;

namespace Scope.Application.DataContracts;

public record PremadeGoalData : IBaseSyncData
{
    public required string Id { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required int Difficulty { get; init; }
    public required GoalCategoryType CategoryType { get; init; }

    public TimePeriodType TimePeriodType { get; init; } = TimePeriodType.Month;
    public bool AllowUnorderedCompletion { get; init; }
    public int NumberOfUsers { get; init; }
    public string? BannerFilename { get; init; }
    public string? ParentPremadeGoalId { get; init; }
    public int TimePeriodOffset { get; init; }
    public int SortOrder { get; init; }
    public string? PremadeDungeonId { get; init; }
    public string? ImagePath { get; init; }
    public bool IsContainer { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
