using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Soldiers;
using Scope.Domain.Entities.Soldiers;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Soldiers;

namespace Scope.Infrastructure.Repositories.Soldiers;

public class SoldierRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<Soldier, SoldierEntity>(context, mapper),
        ISoldierRepository
{
    public async Task<List<Soldier>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .Soldiers.AsNoTracking()
            .Where(s => s.UserId == userId && s.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<Soldier>(e)).ToList();
    }
}
