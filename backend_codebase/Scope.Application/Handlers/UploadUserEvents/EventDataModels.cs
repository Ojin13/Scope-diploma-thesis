using Scope.Domain.Entities;

namespace Scope.Application.Handlers.UploadUserEvents;

internal class PremadeHabitChangeEventData
{
    public string HabitId { get; set; } = string.Empty;
    public bool IsAdded { get; set; }
}

internal class PremadeGoalChangeEventData
{
    public string GoalId { get; set; } = string.Empty;
    public bool IsAdded { get; set; }
}

internal class GrantRewardEventData
{
    public int GoldAmount { get; set; }
    public int ExpAmount { get; set; }
    public int SilverAmount { get; set; }
    public RewardReason Reason { get; set; }
    public DateTime OccurredAt { get; set; }

    // Client supplied dedup key. Optional for backward compatibility with
    // older clients, null means no dedup on that axis.
    public string? IdempotencyKey { get; set; }
}
