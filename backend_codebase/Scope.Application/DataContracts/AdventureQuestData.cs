using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.AdventureBoard;

namespace Scope.Application.DataContracts;

public record AdventureQuestData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required string TemplateId { get; init; }
    public required string JourneyImagePath { get; init; }
    public AdventureQuestTier Tier { get; init; }
    public int MaxSoldiers { get; init; } = 3;
    public bool HasSoldierPhase { get; init; }
    public required int TimerMinutes { get; init; }
    public DateTime? TimerEndTime { get; init; }
    public int? AvatarLevelAtActivation { get; init; }
    public int GoldReward { get; init; }
    public bool IsCompleted { get; init; }
    public bool IsVictory { get; init; }
    public bool IsDefeated { get; init; }
    public required DateTime RevealAt { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
