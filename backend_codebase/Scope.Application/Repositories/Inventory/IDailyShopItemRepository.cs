using Scope.Domain.Entities.Inventory;

namespace Scope.Application.Repositories.Inventory;

public interface IDailyShopItemRepository : IBaseRepository<DailyShopItem>
{
    Task<List<DailyShopItem>> FindUpdatedSinceAsync(string userId, DateTime since);

    // Hard deletes daily shop items older than the cutoff. Called during
    // sync to prevent unbounded accumulation.
    Task<int> HardDeleteOlderThanAsync(string userId, DateTime cutoff);
}
