namespace Scope.Domain.Entities.Habits;

public class HabitUnit : BaseModel
{
    public string? UserId { get; set; }
    public required string Name { get; set; }
    public required UnitType UnitType { get; set; }
    public required bool IsGlobal { get; set; }
    public required bool IsArchived { get; set; }
    public required bool IsTemplate { get; set; }
    public required bool IsClonedFromPremade { get; set; }
}
