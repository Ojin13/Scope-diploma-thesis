namespace Scope.Domain.Entities.Habits;

public class HabitCompletionProjection : BaseModel
{
    public required string PremadeHabitId { get; set; }
    public required int ProjectionValue { get; set; }
    public required string ProjectionDescription { get; set; }
    public required ProjectionTimePeriod TimePeriod { get; set; }
    public required ProjectionVariant Variant { get; set; }
    public required string UnitId { get; set; }
}
