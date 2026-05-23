using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Habits;

public class HabitEntity : BaseEntity
{
    public required string UserId { get; set; }

    [MaxLength(2048)]
    public required string Name { get; set; }

    [MaxLength(4096)]
    public required string Description { get; set; }

    public required bool IsBadHabit { get; set; }
    public string? PremadeHabitId { get; set; }
    public required bool IsPublished { get; set; }
    public required string UnitId { get; set; }
    public required HabitCategoryType CategoryType { get; set; }

    [MaxLength(128)]
    public required string IconCode { get; set; }

    public required DateTime StartDate { get; set; }
    public DateTime? EndDate { get; set; }
    public int? StatStrength { get; set; }
    public int? StatIntelligence { get; set; }
    public int? StatSocial { get; set; }
    public int? StatVitality { get; set; }
    public int? StatClarity { get; set; }
    public int? StatCharisma { get; set; }
    public int? StatWillpower { get; set; }
    public int? ReminderMinuteOfDay { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual PremadeHabitEntity? PremadeHabit { get; set; }
    public virtual HabitUnitEntity? Unit { get; set; }
    public virtual ICollection<HabitIntervalEntity>? Intervals { get; set; }
}
