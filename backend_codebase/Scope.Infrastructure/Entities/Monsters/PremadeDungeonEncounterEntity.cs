namespace Scope.Infrastructure.Entities.Monsters;

public class PremadeDungeonEncounterEntity : BaseEntity
{
    public required string PremadeDungeonId { get; set; }
    public required int SortOrder { get; set; }

    // Navigation properties
    public virtual PremadeDungeonEntity? PremadeDungeon { get; set; }
    public virtual ICollection<PremadeDungeonMonsterEntity> DungeonMonsters { get; set; } = [];
}
