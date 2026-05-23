using Scope.Infrastructure.Entities.Monsters;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Battle;

public class DungeonFightEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required string DungeonId { get; set; }
    public bool IsVictory { get; set; }
    public int NumberOfAttempts { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual PremadeDungeonEntity? Dungeon { get; set; }
}
