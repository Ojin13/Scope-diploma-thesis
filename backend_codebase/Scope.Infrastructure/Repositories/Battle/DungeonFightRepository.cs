using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Battle;
using Scope.Domain.Entities.Battle;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Battle;

namespace Scope.Infrastructure.Repositories.Battle;

public class DungeonFightRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<DungeonFight, DungeonFightEntity>(context, mapper),
        IDungeonFightRepository
{
    public async Task<List<DungeonFight>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .DungeonFights.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<DungeonFight>(e)).ToList();
    }
}
