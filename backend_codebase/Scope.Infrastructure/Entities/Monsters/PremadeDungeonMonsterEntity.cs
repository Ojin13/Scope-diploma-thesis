namespace Scope.Infrastructure.Entities.Monsters;

public class PremadeDungeonMonsterEntity : BaseEntity
{
    public required string PremadeDungeonEncounterId { get; set; }
    public required string PremadeMonsterId { get; set; }
    public required int Level { get; set; }
    public required int Position { get; set; }
    public double PowerScalar { get; set; } = 1.0;
    public bool IsBoss { get; set; }

    // Navigation properties
    public virtual PremadeDungeonEncounterEntity? PremadeDungeonEncounter { get; set; }
    public virtual PremadeMonsterEntity? PremadeMonster { get; set; }
}
