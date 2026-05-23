using Scope.Domain.Entities.Inventory;

namespace Scope.Application.Repositories.Inventory;

public interface IInventoryEntryRepository : IBaseRepository<InventoryEntry>
{
    Task<List<InventoryEntry>> FindUpdatedSinceAsync(string userId, DateTime since);
}
