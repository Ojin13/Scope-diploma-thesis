using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Soldiers;
using Scope.Infrastructure.Entities.Habits;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Soldiers;

public class SoldierEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required string HabitId { get; set; }

    [MaxLength(2048)]
    public required string Name { get; set; }

    public required SoldierClassType SoldierClass { get; set; }

    public required int Armor { get; set; }
    public required int Strength { get; set; }
    public required int Intelligence { get; set; }
    public required int Speed { get; set; }
    public required int Luck { get; set; }
    public required int Vitality { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual HabitEntity? Habit { get; set; }
}
