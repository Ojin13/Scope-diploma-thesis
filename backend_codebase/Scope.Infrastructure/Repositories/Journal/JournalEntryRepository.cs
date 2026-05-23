using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Journal;
using Scope.Domain.Entities.Journal;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Repositories.Journal;

public class JournalEntryRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<JournalEntry, JournalEntryEntity>(context, mapper),
        IJournalEntryRepository
{
    public async Task<List<JournalEntry>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .JournalEntries.AsNoTracking()
            .Where(j => j.UserId == userId && j.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<JournalEntry>(e)).ToList();
    }

    public async Task<bool> HasEntryCreatedSinceAsync(
        string userId,
        DateTime since,
        CancellationToken cancellationToken = default
    )
    {
        return await Context
            .JournalEntries.AsNoTracking()
            .AnyAsync(
                j => j.UserId == userId && !j.IsDeleted && j.CreatedAt >= since,
                cancellationToken
            );
    }

    public async Task<int> CountAnalyzedUnguidedDailyEntriesForTimePeriodAsync(
        string userId,
        string timePeriodId,
        string excludedJournalEntryId
    )
    {
        return await Context
            .JournalEntries.AsNoTracking()
            .CountAsync(j =>
                j.UserId == userId
                && j.TimePeriodId == timePeriodId
                && j.Id != excludedJournalEntryId
                && !j.IsDeleted
                && j.GuidedJournalQuestionSetId == null
                && j.AiAnalyzedAtUtc != null
            );
    }
}
