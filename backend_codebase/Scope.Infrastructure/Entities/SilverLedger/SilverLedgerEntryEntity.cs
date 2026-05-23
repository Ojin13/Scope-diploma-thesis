using Scope.Domain.Entities;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.SilverLedger;

// Append only, rows never change after insert. IsDeleted and UpdatedAt
// from BaseEntity are not used, use OccurredAt for time queries.
public class SilverLedgerEntryEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required int Amount { get; set; }
    public required RewardReason Reason { get; set; }
    public required DateTime OccurredAt { get; set; }

    // Client supplied dedup key. Null for server side reconciliation rows.
    // A filtered unique index on UserId plus IdempotencyKey guards against
    // duplicates when the key is not null.
    public string? IdempotencyKey { get; set; }

    public virtual UserEntity? User { get; set; }
}
