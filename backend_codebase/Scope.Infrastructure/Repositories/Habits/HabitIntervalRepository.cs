using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Habits;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Repositories.Habits;

public class HabitIntervalRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<HabitInterval, HabitIntervalEntity>(context, mapper),
        IHabitIntervalRepository
{
    public async Task<List<HabitInterval>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        // Exclude template intervals - they should only be fetched via Step 4 (GetByIdsAsync) when a premade habit is referenced
        // Template intervals have IsGlobal=false, UserId=null, HabitId=null, and IsTemplate=true
        var entities = await Context
            .HabitIntervals.AsNoTracking()
            .Where(i => (i.IsGlobal || i.UserId == userId) && !i.IsTemplate && i.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<HabitInterval>(e)).ToList();
    }

    public async Task<List<HabitInterval>> GetByIdsAsync(IEnumerable<string> ids)
    {
        var idList = ids.ToList();
        if (!idList.Any())
        {
            return new List<HabitInterval>();
        }

        var entities = await Context
            .HabitIntervals.AsNoTracking()
            .Where(i => idList.Contains(i.Id))
            .ToListAsync();
        return entities.Select(e => Mapper.Map<HabitInterval>(e)).ToList();
    }
}
