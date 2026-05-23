using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Monsters;
using Scope.Domain.Entities.Monsters;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Monsters;

namespace Scope.Infrastructure.Repositories.Monsters;

public class PremadeDungeonEncounterRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<PremadeDungeonEncounter, PremadeDungeonEncounterEntity>(context, mapper),
        IPremadeDungeonEncounterRepository
{
    public async Task<List<PremadeDungeonEncounter>> FindUpdatedSinceAsync(DateTime since)
    {
        var entities = await Context
            .PremadeDungeonEncounters.AsNoTracking()
            .Where(e => e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<PremadeDungeonEncounter>(e)).ToList();
    }
}
