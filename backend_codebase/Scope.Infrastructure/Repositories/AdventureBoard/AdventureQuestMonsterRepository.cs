using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.AdventureBoard;
using Scope.Domain.Entities.Monsters;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.AdventureBoard;

namespace Scope.Infrastructure.Repositories.AdventureBoard;

public class AdventureQuestMonsterRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<AdventureQuestMonster, AdventureQuestMonsterEntity>(context, mapper),
        IAdventureQuestMonsterRepository
{
    public async Task<List<AdventureQuestMonster>> FindUpdatedSinceAsync(
        string userId,
        DateTime since
    )
    {
        var entities = await Context
            .AdventureQuestMonsters.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<AdventureQuestMonster>(e)).ToList();
    }

    public async Task<HashSet<string>> GetExistingIdsAsync(
        IEnumerable<string> ids,
        CancellationToken cancellationToken = default
    )
    {
        var idList = ids.ToList();
        if (idList.Count == 0)
        {
            return [];
        }

        var existingIds = await Context
            .AdventureQuestMonsters.AsNoTracking()
            .Where(e => idList.Contains(e.Id))
            .Select(e => e.Id)
            .ToListAsync(cancellationToken);
        return existingIds.ToHashSet();
    }
}
