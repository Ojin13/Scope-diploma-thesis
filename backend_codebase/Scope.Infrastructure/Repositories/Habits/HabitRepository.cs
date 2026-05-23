using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Habits;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Repositories.Habits;

public class HabitRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<Habit, HabitEntity>(context, mapper),
        IHabitRepository
{
    public async Task<List<Habit>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .Habits.AsNoTracking()
            .Where(h => h.UserId == userId && h.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<Habit>(e)).ToList();
    }

    public async Task<Habit?> GetPublishedHabitByPremadeHabitIdAsync(
        string premadeHabitId,
        string userId
    )
    {
        var entity = await Context
            .Habits.AsNoTracking()
            .FirstOrDefaultAsync(h =>
                h.PremadeHabitId == premadeHabitId && h.UserId == userId && h.IsPublished
            );
        return entity != null ? Mapper.Map<Habit>(entity) : null;
    }
}
