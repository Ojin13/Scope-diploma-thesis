using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.ExpLedger;
using Scope.Domain.Entities.ExpLedger;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.ExpLedger;

namespace Scope.Infrastructure.Repositories.ExpLedger;

public class ExpLedgerEntryRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<ExpLedgerEntry, ExpLedgerEntryEntity>(context, mapper),
        IExpLedgerEntryRepository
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
            .Set<ExpLedgerEntryEntity>()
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
                .Set<ExpLedgerEntryEntity>()
                .AsNoTracking()
                .Where(e => e.UserId == userId && !e.IsDeleted)
                .SumAsync(e => (int?)e.Amount, cancellationToken)
            ?? 0;
    }
}
