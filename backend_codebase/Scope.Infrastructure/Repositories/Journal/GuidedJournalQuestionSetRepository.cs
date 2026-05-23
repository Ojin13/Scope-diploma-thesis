using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Journal;
using Scope.Domain.Entities.Journal;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Journal;

namespace Scope.Infrastructure.Repositories.Journal;

public class GuidedJournalQuestionSetRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<GuidedJournalQuestionSet, GuidedJournalQuestionSetEntity>(context, mapper),
        IGuidedJournalQuestionSetRepository
{
    public async Task<List<GuidedJournalQuestionSet>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .GuidedJournalQuestionSets.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<GuidedJournalQuestionSet>(e)).ToList();
    }
}
