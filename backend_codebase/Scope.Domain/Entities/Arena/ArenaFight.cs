namespace Scope.Domain.Entities.Arena;

public class ArenaFight : BaseModel
{
    public required string UserId { get; set; }
    public required string OpponentId { get; set; }
    public bool IsVictory { get; set; }
    public int NumberOfTurns { get; set; }
}
