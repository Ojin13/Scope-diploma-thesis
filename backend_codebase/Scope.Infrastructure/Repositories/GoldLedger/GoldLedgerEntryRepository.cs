using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.GoldLedger;
using Scope.Domain.Entities;
using Scope.Domain.Entities.GoldLedger;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.GoldLedger;

namespace Scope.Infrastructure.Repositories.GoldLedger;

public class GoldLedgerEntryRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<GoldLedgerEntry, GoldLedgerEntryEntity>(context, mapper),
        IGoldLedgerEntryRepository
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
            .Set<GoldLedgerEntryEntity>()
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
                .Set<GoldLedgerEntryEntity>()
                .AsNoTracking()
                .Where(e => e.UserId == userId && !e.IsDeleted)
                .SumAsync(e => (int?)e.Amount, cancellationToken)
            ?? 0;
    }

    public async Task<int> CountByReasonSinceAsync(
        string userId,
        RewardReason reason,
        DateTime since,
        CancellationToken cancellationToken = default
    )
    {
        return await Context
            .Set<GoldLedgerEntryEntity>()
            .AsNoTracking()
            .Where(e =>
                e.UserId == userId && !e.IsDeleted && e.Reason == reason && e.OccurredAt >= since
            )
            .CountAsync(cancellationToken);
    }
}
