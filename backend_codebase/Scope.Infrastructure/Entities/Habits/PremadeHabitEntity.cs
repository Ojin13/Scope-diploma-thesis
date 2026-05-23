using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Habits;

public class PremadeHabitEntity : BaseEntity
{
    [MaxLength(256)]
    public required string Name { get; set; }

    [MaxLength(4096)]
    public required string Description { get; set; }

    public required bool IsBadHabit { get; set; }
    public required UnitType AcceptedUnitType { get; set; }
    public required string UnitId { get; set; }
    public required string IntervalId { get; set; }
    public required HabitCategoryType CategoryType { get; set; }

    [MaxLength(128)]
    public required string IconCode { get; set; }

    [MaxLength(512)]
    public string? BannerImageLocalPath { get; set; }

    [MaxLength(256)]
    public string? CustomBannerImageFilename { get; set; }

    public required int NumberOfUsers { get; set; }
    public required bool IsArchived { get; set; }
    public required bool IsGoalExclusive { get; set; }
    public string? AuthorId { get; set; }
    public int? StatStrength { get; set; }
    public int? StatIntelligence { get; set; }
    public int? StatSocial { get; set; }
    public int? StatVitality { get; set; }
    public int? StatClarity { get; set; }
    public int? StatCharisma { get; set; }
    public int? StatWillpower { get; set; }

    // Navigation properties
    public virtual HabitUnitEntity? Unit { get; set; }
    public virtual HabitIntervalEntity? Interval { get; set; }
    public virtual UserEntity? Author { get; set; }
}
