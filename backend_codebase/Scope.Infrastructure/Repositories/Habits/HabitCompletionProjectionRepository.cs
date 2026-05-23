using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Habits;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Repositories.Habits;

public class HabitCompletionProjectionRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<HabitCompletionProjection, HabitCompletionProjectionEntity>(context, mapper),
        IHabitCompletionProjectionRepository
{
    public async Task<List<HabitCompletionProjection>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .HabitCompletionProjections.AsNoTracking()
            .Where(p => p.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<HabitCompletionProjection>(e)).ToList();
    }
}
