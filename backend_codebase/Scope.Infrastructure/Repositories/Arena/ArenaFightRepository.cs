using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Arena;
using Scope.Domain.Entities.Arena;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Arena;

namespace Scope.Infrastructure.Repositories.Arena;

public class ArenaFightRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<ArenaFight, ArenaFightEntity>(context, mapper),
        IArenaFightRepository
{
    public async Task<List<ArenaFight>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .ArenaFights.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<ArenaFight>(e)).ToList();
    }

    public async Task<int> CountCreatedSinceAsync(
        string userId,
        DateTime since,
        CancellationToken cancellationToken = default
    )
    {
        return await Context
            .ArenaFights.AsNoTracking()
            .CountAsync(e => e.UserId == userId && e.CreatedAt >= since, cancellationToken);
    }

    public async Task<List<string>> GetRecentOpponentIdsAsync(
        string userId,
        int count,
        CancellationToken cancellationToken = default
    )
    {
        if (count <= 0)
        {
            return [];
        }

        return await Context
            .ArenaFights.AsNoTracking()
            .Where(e => e.UserId == userId && !e.IsDeleted)
            .OrderByDescending(e => e.CreatedAt)
            .Take(count)
            .Select(e => e.OpponentId)
            .ToListAsync(cancellationToken);
    }

    public async Task<int> HardDeleteOlderThanAsync(string userId, DateTime cutoff)
    {
        return await Context
            .ArenaFights.Where(e => e.UserId == userId && e.CreatedAt < cutoff)
            .ExecuteDeleteAsync();
    }
}
