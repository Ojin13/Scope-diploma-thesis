namespace Scope.Domain.Entities.ExpLedger;

// Append only. The user XP total is always the sum of all entries.
// IsDeleted and UpdatedAt from BaseModel are not used here, OccurredAt
// is the real timestamp.
public class ExpLedgerEntry : BaseModel
{
    public required string UserId { get; set; }
    public required int Amount { get; set; }
    public required RewardReason Reason { get; set; }
    public required DateTime OccurredAt { get; set; }

    // Dedup key, unique per user. For one time events the client sends a
    // stable content hash, for repeatable ones it falls back to the event
    // UUID. Null only for server side entries like OverdrawReconciliation.
    public string? IdempotencyKey { get; set; }
}
