using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Habits;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Repositories.Habits;

public class HabitUnitRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<HabitUnit, HabitUnitEntity>(context, mapper),
        IHabitUnitRepository
{
    public async Task<List<HabitUnit>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        // Exclude template units - they should only be fetched via Step 4 (GetByIdsAsync) when a premade habit is referenced
        // Template units have IsGlobal=false, UserId=null, and IsTemplate=true
        var entities = await Context
            .HabitUnits.AsNoTracking()
            .Where(u => (u.IsGlobal || u.UserId == userId) && !u.IsTemplate && u.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<HabitUnit>(e)).ToList();
    }

    public async Task<List<HabitUnit>> GetByIdsAsync(IEnumerable<string> ids)
    {
        var idList = ids.ToList();
        if (!idList.Any())
        {
            return new List<HabitUnit>();
        }

        var entities = await Context
            .HabitUnits.AsNoTracking()
            .Where(u => idList.Contains(u.Id))
            .ToListAsync();
        return entities.Select(e => Mapper.Map<HabitUnit>(e)).ToList();
    }
}
