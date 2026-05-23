using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class PremadeGoalGuidedJournalRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeGoalGuidedJournal, PremadeGoalGuidedJournalEntity>(context, mapper),
        IPremadeGoalGuidedJournalRepository
{
    public async Task<List<PremadeGoalGuidedJournal>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeGoalGuidedJournals.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeGoalGuidedJournal>(e)).ToList();
    }
}
