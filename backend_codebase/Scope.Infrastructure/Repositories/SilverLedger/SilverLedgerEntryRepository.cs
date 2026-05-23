using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.SilverLedger;
using Scope.Domain.Entities.SilverLedger;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.SilverLedger;

namespace Scope.Infrastructure.Repositories.SilverLedger;

public class SilverLedgerEntryRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<SilverLedgerEntry, SilverLedgerEntryEntity>(context, mapper),
        ISilverLedgerEntryRepository
{
    public async Task<HashSet<string>> FindExistingIdempotencyKeysAsync(
        string userId,
        IEnumerable<string> keys,
        CancellationToken cancellationToken = default
    )
    {
        var keyList = keys.Where(k => !string.IsNullOrEmpty(k)).ToList();
        if (keyList.Count == 0)
        {
            return new HashSet<string>();
        }

        var existing = await Context
            .Set<SilverLedgerEntryEntity>()
            .AsNoTracking()
            .Where(e =>
                e.UserId == userId && e.IdempotencyKey != null && keyList.Contains(e.IdempotencyKey)
            )
            .Select(e => e.IdempotencyKey!)
            .ToListAsync(cancellationToken);

        return existing.ToHashSet();
    }

    public async Task<int> SumForUserAsync(
        string userId,
        CancellationToken cancellationToken = default
    )
    {
        return await Context
                .Set<SilverLedgerEntryEntity>()
                .AsNoTracking()
                .Where(e => e.UserId == userId && !e.IsDeleted)
                .SumAsync(e => (int?)e.Amount, cancellationToken)
            ?? 0;
    }
}
