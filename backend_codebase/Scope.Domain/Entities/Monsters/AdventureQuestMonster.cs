namespace Scope.Domain.Entities.Monsters;

public class AdventureQuestMonster : BaseModel
{
    public required string AdventureQuestId { get; set; }
    public required string PremadeMonsterId { get; set; }
    public required string UserId { get; set; }
    public required int Level { get; set; }
    public required int Position { get; set; }
    public double PowerScalar { get; set; } = 1.0;
    public bool IsBoss { get; set; }
}
