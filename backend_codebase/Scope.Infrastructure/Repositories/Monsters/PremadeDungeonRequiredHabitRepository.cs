using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Monsters;
using Scope.Domain.Entities.Monsters;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Repositories.Monsters;

public class PremadeDungeonRequiredHabitRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeDungeonRequiredHabit, PremadeDungeonRequiredHabitEntity>(
        context,
        mapper
    ),
        IPremadeDungeonRequiredHabitRepository
{
    public async Task<List<PremadeDungeonRequiredHabit>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeDungeonRequiredHabits.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeDungeonRequiredHabit>(e)).ToList();
    }
}
