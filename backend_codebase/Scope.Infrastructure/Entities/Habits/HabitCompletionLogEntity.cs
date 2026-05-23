using System.ComponentModel.DataAnnotations;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Habits;

public class HabitCompletionLogEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required string HabitId { get; set; }
    public required string UnitId { get; set; }
    public required string IntervalId { get; set; }
    public required DateTime LogTime { get; set; }
    public required double LogValue { get; set; }

    [MaxLength(2048)]
    public string? LogNote { get; set; }

    public required int GainedExperience { get; set; }

    public int? GainedStrength { get; set; }

    public int? GainedIntelligence { get; set; }

    public int? GainedSocial { get; set; }

    public int? GainedVitality { get; set; }

    public int? GainedClarity { get; set; }

    public int? GainedCharisma { get; set; }

    public int? GainedWillpower { get; set; }

    public required int LogPrice { get; set; }

    public bool WonTimerBattle { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual HabitEntity? Habit { get; set; }
    public virtual HabitUnitEntity? Unit { get; set; }
    public virtual HabitIntervalEntity? Interval { get; set; }
}
