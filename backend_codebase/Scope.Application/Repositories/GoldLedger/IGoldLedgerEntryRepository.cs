using Scope.Domain.Entities;
using Scope.Domain.Entities.GoldLedger;

namespace Scope.Application.Repositories.GoldLedger;

public interface IGoldLedgerEntryRepository : IBaseRepository<GoldLedgerEntry>
{
    // Counts ledger entries for the user whose OccurredAt is at or after
    // since and whose Reason matches. Used by arena charge computation
    // to count same day purchases.
    Task<int> CountByReasonSinceAsync(
        string userId,
        RewardReason reason,
        DateTime since,
        CancellationToken cancellationToken = default
    );

    // Returns the subset of the given idempotency keys that already exist
    // for this user. Used by ProcessGrantRewardCommandHandler to skip
    // duplicate events in a batch.
    Task<HashSet<string>> FindExistingIdempotencyKeysAsync(
        string userId,
        IEnumerable<string> keys,
        CancellationToken cancellationToken = default
    );

    // Authoritative ledger sum for this user, excluding soft deleted rows.
    // Used by ProcessGrantRewardCommandHandler to self heal drift between
    // User.GoldAmount and the ledger on every grant batch.
    Task<int> SumForUserAsync(string userId, CancellationToken cancellationToken = default);
}
