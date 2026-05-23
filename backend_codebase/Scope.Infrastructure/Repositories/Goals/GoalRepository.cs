using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class GoalRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<Goal, GoalEntity>(context, mapper),
        IGoalRepository
{
    public async Task<List<Goal>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .Goals.AsNoTracking()
            .Where(g => g.UserId == userId && g.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<Goal>(e)).ToList();
    }
}
