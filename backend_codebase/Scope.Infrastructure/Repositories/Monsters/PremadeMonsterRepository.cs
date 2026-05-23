using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Monsters;
using Scope.Domain.Entities.Monsters;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Repositories.Monsters;

public class PremadeMonsterRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeMonster, PremadeMonsterEntity>(context, mapper),
        IPremadeMonsterRepository
{
    public async Task<List<PremadeMonster>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeMonsters.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeMonster>(e)).ToList();
    }
}
