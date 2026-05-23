using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class TaskGoalConnectorRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<TaskGoalConnector, TaskGoalConnectorEntity>(context, mapper),
        ITaskGoalConnectorRepository
{
    public async Task<List<TaskGoalConnector>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .TaskGoalConnectors.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<TaskGoalConnector>(e)).ToList();
    }
}
