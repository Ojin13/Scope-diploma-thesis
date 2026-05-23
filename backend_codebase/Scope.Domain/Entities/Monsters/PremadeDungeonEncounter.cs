namespace Scope.Domain.Entities.Monsters;

public class PremadeDungeonEncounter : BaseModel
{
    public required string PremadeDungeonId { get; set; }
    public required int SortOrder { get; set; }
}
