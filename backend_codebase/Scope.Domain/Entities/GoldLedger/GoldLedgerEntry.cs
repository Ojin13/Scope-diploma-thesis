namespace Scope.Domain.Entities.GoldLedger;

// Append-only. User gold total is always the sum of all entries.
// IsDeleted and UpdatedAt from BaseModel are unused; OccurredAt is the
// real timestamp.
public class GoldLedgerEntry : BaseModel
{
    public required string UserId { get; set; }
    public required int Amount { get; set; }
    public required RewardReason Reason { get; set; }
    public required DateTime OccurredAt { get; set; }

    // Dedup key, unique per user. Stable content hash for one-time events
    // (shop purchase), event UUID for repeatable ones (habit completion).
    // Null only for server-side entries like OverdrawReconciliation.
    public string? IdempotencyKey { get; set; }
}
