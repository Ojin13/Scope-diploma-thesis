namespace Scope.Domain.Entities.Battle;

public class DungeonFight : BaseModel
{
    public required string UserId { get; set; }
    public required string DungeonId { get; set; }
    public bool IsVictory { get; set; }
    public int NumberOfAttempts { get; set; }
}
