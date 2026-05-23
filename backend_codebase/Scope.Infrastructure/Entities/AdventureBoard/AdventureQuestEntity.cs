using System.ComponentModel.DataAnnotations;
using Scope.Domain.Entities.AdventureBoard;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.AdventureBoard;

public class AdventureQuestEntity : BaseEntity
{
    public required string UserId { get; set; }

    [MaxLength(512)]
    public required string Name { get; set; }

    [MaxLength(2048)]
    public required string Description { get; set; }

    [MaxLength(256)]
    public required string TemplateId { get; set; }

    [MaxLength(1024)]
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

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual ICollection<AdventureQuestMonsterEntity> QuestMonsters { get; set; } = [];
}
