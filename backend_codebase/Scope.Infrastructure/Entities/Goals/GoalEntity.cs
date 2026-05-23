using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Entities.Monsters;
using Scope.Infrastructure.Entities.TimePeriods;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Goals;

public class GoalEntity : BaseEntity
{
    public required string UserId { get; set; }

    [MaxLength(2048)]
    public required string Name { get; set; }

    [MaxLength(4096)]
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

    [MaxLength(1024)]
    public string? ImagePath { get; set; }

    public bool IsContainer { get; set; }
    public bool IsRootParent { get; set; }

    [MaxLength(4096)]
    public string? Motivation { get; set; }

    [MaxLength(4096)]
    public string? DesiredOutcome { get; set; }

    // Root-only by convention. Sub-goal rows carry defaults (false/null) that
    // are ignored at runtime. See GoalRepository.getRootGoalId in the client.
    public bool WeeklyRetrospectionEnabled { get; set; }
    public bool MonthlyRetrospectionEnabled { get; set; }
    public int? ReflectionReminderMinuteOfDay { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual TimePeriodEntity? TimePeriod { get; set; }
    public virtual GoalEntity? ParentGoal { get; set; }
    public virtual PremadeDungeonEntity? PremadeDungeon { get; set; }
    public virtual PremadeGoalEntity? PremadeGoal { get; set; }
}
