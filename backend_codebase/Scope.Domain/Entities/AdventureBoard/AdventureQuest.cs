namespace Scope.Domain.Entities.AdventureBoard;

public class AdventureQuest : BaseModel
{
    public required string UserId { get; set; }
    public required string Name { get; set; }
    public required string Description { get; set; }
    public required string TemplateId { get; set; }
    public required string JourneyImagePath { get; set; }
    public AdventureQuestTier Tier { get; set; }
    public int MaxSoldiers { get; set; } = 3;
    public bool HasSoldierPhase { get; set; }
    public required int TimerMinutes { get; set; }
    public DateTime? TimerEndTime { get; set; }
    public int? AvatarLevelAtActivation { get; set; }
    public int GoldReward { get; set; }
    public bool IsCompleted { get; set; }
    public bool IsVictory { get; set; }
    public bool IsDefeated { get; set; }
    public required DateTime RevealAt { get; set; }
}
