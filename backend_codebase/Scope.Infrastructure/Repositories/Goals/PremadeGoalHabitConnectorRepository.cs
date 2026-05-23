using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class PremadeGoalHabitConnectorRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeGoalHabitConnector, PremadeGoalHabitConnectorEntity>(context, mapper),
        IPremadeGoalHabitConnectorRepository
{
    public async Task<List<PremadeGoalHabitConnector>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeGoalHabitConnectors.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeGoalHabitConnector>(e)).ToList();
    }
}
