using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Inventory;
using Scope.Domain.Entities.Inventory;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Inventory;

namespace Scope.Infrastructure.Repositories.Inventory;

public class EquippedItemRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<EquippedItem, EquippedItemEntity>(context, mapper),
        IEquippedItemRepository
{
    public async Task<List<EquippedItem>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .EquippedItems.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<EquippedItem>(e)).ToList();
    }

    public async Task<List<EquippedItem>> GetByUserIdAsync(string userId)
    {
        var entities = await Context
            .EquippedItems.AsNoTracking()
            .Where(e => e.UserId == userId)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<EquippedItem>(e)).ToList();
    }
}
