using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Habits;

namespace Scope.Infrastructure.Entities.Habits;

public class HabitCompletionProjectionEntity : BaseEntity
{
    public required string PremadeHabitId { get; set; }
    public required int ProjectionValue { get; set; }

    [MaxLength(2048)]
    public required string ProjectionDescription { get; set; }

    public required ProjectionTimePeriod TimePeriod { get; set; }
    public required ProjectionVariant Variant { get; set; }
    public required string UnitId { get; set; }

    // Navigation properties
    public virtual PremadeHabitEntity? PremadeHabit { get; set; }
    public virtual HabitUnitEntity? Unit { get; set; }
}
