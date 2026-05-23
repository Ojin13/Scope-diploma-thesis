using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class GoalHabitConnectorRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<GoalHabitConnector, GoalHabitConnectorEntity>(context, mapper),
        IGoalHabitConnectorRepository
{
    public async Task<List<GoalHabitConnector>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .GoalHabitConnectors.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<GoalHabitConnector>(e)).ToList();
    }
}
