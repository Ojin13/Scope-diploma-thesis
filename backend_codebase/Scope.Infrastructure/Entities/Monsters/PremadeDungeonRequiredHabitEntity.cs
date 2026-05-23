using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Entities.Monsters;

public class PremadeDungeonRequiredHabitEntity : BaseEntity
{
    public required string PremadeDungeonId { get; set; }
    public required string PremadeHabitId { get; set; }

    // Navigation properties
    public virtual PremadeDungeonEntity? PremadeDungeon { get; set; }
    public virtual PremadeHabitEntity? PremadeHabit { get; set; }
}
