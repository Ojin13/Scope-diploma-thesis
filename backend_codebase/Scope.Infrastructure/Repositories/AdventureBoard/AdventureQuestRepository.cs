using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.AdventureBoard;
using Scope.Domain.Entities.AdventureBoard;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.AdventureBoard;

namespace Scope.Infrastructure.Repositories.AdventureBoard;

public class AdventureQuestRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<AdventureQuest, AdventureQuestEntity>(context, mapper),
        IAdventureQuestRepository
{
    public async Task<List<AdventureQuest>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .AdventureQuests.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<AdventureQuest>(e)).ToList();
    }

    public async Task<int> HardDeleteOlderThanAsync(string userId, DateTime cutoff)
    {
        return await Context
            .AdventureQuests.Where(e => e.UserId == userId && e.CreatedAt < cutoff)
            .ExecuteDeleteAsync();
    }
}
