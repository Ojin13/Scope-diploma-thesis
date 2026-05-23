using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class PremadeInfocardRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeInfocard, PremadeInfocardEntity>(context, mapper),
        IPremadeInfocardRepository
{
    public async Task<List<PremadeInfocard>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeInfocards.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeInfocard>(e)).ToList();
    }
}
