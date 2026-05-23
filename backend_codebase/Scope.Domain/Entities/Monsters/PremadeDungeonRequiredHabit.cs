namespace Scope.Domain.Entities.Monsters;

public class PremadeDungeonRequiredHabit : BaseModel
{
    public required string PremadeDungeonId { get; set; }
    public required string PremadeHabitId { get; set; }
}
