using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Habits;
using Scope.Domain.Entities.Habits;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Habits;

namespace Scope.Infrastructure.Repositories.Habits;

public class HabitCompletionLogRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<HabitCompletionLog, HabitCompletionLogEntity>(context, mapper),
        IHabitCompletionLogRepository
{
    public async Task<List<HabitCompletionLog>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .HabitCompletionLogs.AsNoTracking()
            .Where(l => l.UserId == userId && l.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<HabitCompletionLog>(e)).ToList();
    }
}
