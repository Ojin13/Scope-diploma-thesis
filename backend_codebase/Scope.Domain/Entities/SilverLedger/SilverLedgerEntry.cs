namespace Scope.Domain.Entities.SilverLedger;

// Append-only. User silver total is always the sum of all entries.
// IsDeleted and UpdatedAt from BaseModel are unused; OccurredAt is the
// real timestamp.
public class SilverLedgerEntry : BaseModel
{
    public required string UserId { get; set; }
    public required int Amount { get; set; }
    public required RewardReason Reason { get; set; }
    public required DateTime OccurredAt { get; set; }

    // Dedup key, unique per user. Stable content hash for one-time events
    // (wishlist purchase), event UUID for repeatable ones. Null only for
    // server-side entries like OverdrawReconciliation.
    public string? IdempotencyKey { get; set; }
}
