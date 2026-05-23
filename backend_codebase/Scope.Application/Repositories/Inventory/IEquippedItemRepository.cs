using Scope.Domain.Entities.Inventory;

namespace Scope.Application.Repositories.Inventory;

public interface IEquippedItemRepository : IBaseRepository<EquippedItem>
{
    Task<List<EquippedItem>> FindUpdatedSinceAsync(string userId, DateTime since);

    // All equipped items for a user, soft deleted included so the caller
    // can filter.
    Task<List<EquippedItem>> GetByUserIdAsync(string userId);
}
