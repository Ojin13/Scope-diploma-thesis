using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Habits;

public class HabitUnitEntity : BaseEntity
{
    public string? UserId { get; set; }
    public required bool IsClonedFromPremade { get; set; }

    [MaxLength(256)]
    public required string Name { get; set; }

    public required UnitType UnitType { get; set; }
    public required bool IsGlobal { get; set; }
    public required bool IsArchived { get; set; }
    public required bool IsTemplate { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
}
