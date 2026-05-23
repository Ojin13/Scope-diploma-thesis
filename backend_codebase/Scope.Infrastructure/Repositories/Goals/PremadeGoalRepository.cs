using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class PremadeGoalRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeGoal, PremadeGoalEntity>(context, mapper),
        IPremadeGoalRepository
{
    public async Task<List<PremadeGoal>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeGoals.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeGoal>(e)).ToList();
    }

    public async Task UpdateNumberOfUsersAsync(Dictionary<string, int> goalIdToChange)
    {
        if (!goalIdToChange.Any())
        {
            return;
        }

        var goalIds = goalIdToChange.Keys.ToList();

        var goalsToUpdate = await Context
            .PremadeGoals.Where(p => goalIds.Contains(p.Id))
            .ToListAsync();

        foreach (var goal in goalsToUpdate)
        {
            if (goalIdToChange.TryGetValue(goal.Id, out var change))
            {
                goal.NumberOfUsers = Math.Max(0, goal.NumberOfUsers + change);
                goal.UpdatedAt = DateTime.UtcNow;
            }
        }
    }
}
