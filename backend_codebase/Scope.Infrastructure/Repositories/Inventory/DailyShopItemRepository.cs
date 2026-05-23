using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Inventory;
using Scope.Domain.Entities.Inventory;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Inventory;

namespace Scope.Infrastructure.Repositories.Inventory;

public class DailyShopItemRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<DailyShopItem, DailyShopItemEntity>(context, mapper),
        IDailyShopItemRepository
{
    public async Task<List<DailyShopItem>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .DailyShopItems.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<DailyShopItem>(e)).ToList();
    }

    public async Task<int> HardDeleteOlderThanAsync(string userId, DateTime cutoff)
    {
        return await Context
            .DailyShopItems.Where(e => e.UserId == userId && e.CreatedAt < cutoff)
            .ExecuteDeleteAsync();
    }
}
