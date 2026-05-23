using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Monsters;
using Scope.Domain.Entities.Monsters;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Repositories.Monsters;

public class PremadeDungeonMonsterRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeDungeonMonster, PremadeDungeonMonsterEntity>(context, mapper),
        IPremadeDungeonMonsterRepository
{
    public async Task<List<PremadeDungeonMonster>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeDungeonMonsters.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeDungeonMonster>(e)).ToList();
    }
}
