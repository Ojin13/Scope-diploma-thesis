using Scope.Domain.Entities.SilverLedger;

namespace Scope.Application.Repositories.SilverLedger;

public interface ISilverLedgerEntryRepository : IBaseRepository<SilverLedgerEntry>
{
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
    // User.SilverAmount and the ledger on every grant batch.
    Task<int> SumForUserAsync(string userId, CancellationToken cancellationToken = default);
}
