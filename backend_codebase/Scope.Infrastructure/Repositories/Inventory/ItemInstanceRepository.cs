using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Inventory;
using Scope.Domain.Entities.Inventory;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Inventory;

namespace Scope.Infrastructure.Repositories.Inventory;

public class ItemInstanceRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<ItemInstance, ItemInstanceEntity>(context, mapper),
        IItemInstanceRepository
{
    public async Task<List<ItemInstance>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .ItemInstances.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<ItemInstance>(e)).ToList();
    }

    public async Task<List<ItemInstance>> GetByIdsAsync(List<string> ids)
    {
        var entities = await Context
            .ItemInstances.AsNoTracking()
            .Where(e => ids.Contains(e.Id))
            .ToListAsync();
        return entities.Select(e => Mapper.Map<ItemInstance>(e)).ToList();
    }
}
