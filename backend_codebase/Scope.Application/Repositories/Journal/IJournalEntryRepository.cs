using Scope.Domain.Entities.Journal;

namespace Scope.Application.Repositories.Journal;

public interface IJournalEntryRepository : IBaseRepository<JournalEntry>
{
    Task<List<JournalEntry>> FindUpdatedSinceAsync(string userId, DateTime since);

    // True if the user has any non deleted journal entry whose CreatedAt
    // is at or after since. Used by arena charge computation to decide
    // if the user is eligible for today's free charges.
    Task<bool> HasEntryCreatedSinceAsync(
        string userId,
        DateTime since,
        CancellationToken cancellationToken = default
    );

    Task<int> CountAnalyzedUnguidedDailyEntriesForTimePeriodAsync(
        string userId,
        string timePeriodId,
        string excludedJournalEntryId
    );
}
