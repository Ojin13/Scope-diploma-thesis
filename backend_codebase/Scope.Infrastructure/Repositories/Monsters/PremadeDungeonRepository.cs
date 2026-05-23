using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Monsters;
using Scope.Domain.Entities.Monsters;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Repositories.Monsters;

public class PremadeDungeonRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeDungeon, PremadeDungeonEntity>(context, mapper),
        IPremadeDungeonRepository
{
    public async Task<List<PremadeDungeon>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeDungeons.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeDungeon>(e)).ToList();
    }
}
