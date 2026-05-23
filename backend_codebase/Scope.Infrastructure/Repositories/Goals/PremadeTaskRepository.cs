using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class PremadeTaskRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeTask, PremadeTaskEntity>(context, mapper),
        IPremadeTaskRepository
{
    public async Task<List<PremadeTask>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeTasks.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeTask>(e)).ToList();
    }
}
