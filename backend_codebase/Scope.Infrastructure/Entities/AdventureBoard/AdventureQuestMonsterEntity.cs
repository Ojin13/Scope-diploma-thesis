using Scope.Infrastructure.Entities.Monsters;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.AdventureBoard;

public class AdventureQuestMonsterEntity : BaseEntity
{
    public required string AdventureQuestId { get; set; }
    public required string PremadeMonsterId { get; set; }
    public required string UserId { get; set; }
    public required int Level { get; set; }
    public required int Position { get; set; }
    public double PowerScalar { get; set; } = 1.0;
    public bool IsBoss { get; set; }

    // Navigation properties
    public virtual AdventureQuestEntity? AdventureQuest { get; set; }
    public virtual PremadeMonsterEntity? PremadeMonster { get; set; }
    public virtual UserEntity? User { get; set; }
}
