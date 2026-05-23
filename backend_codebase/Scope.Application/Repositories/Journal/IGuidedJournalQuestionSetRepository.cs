using Scope.Domain.Entities.Journal;

namespace Scope.Application.Repositories.Journal;

public interface IGuidedJournalQuestionSetRepository : IBaseRepository<GuidedJournalQuestionSet>
{
    Task<List<GuidedJournalQuestionSet>> FindUpdatedSinceAsync(DateTime since);
}
