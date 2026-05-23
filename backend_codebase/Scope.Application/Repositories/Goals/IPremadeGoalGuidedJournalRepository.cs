using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface IPremadeGoalGuidedJournalRepository : IBaseRepository<PremadeGoalGuidedJournal>
{
    Task<List<PremadeGoalGuidedJournal>> FindUpdatedSinceAsync(DateTime since);
}
