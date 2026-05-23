using Scope.Domain.Entities.Inventory;

namespace Scope.Application.Repositories.Inventory;

public interface IItemInstanceRepository : IBaseRepository<ItemInstance>
{
    Task<List<ItemInstance>> FindUpdatedSinceAsync(string userId, DateTime since);

    Task<List<ItemInstance>> GetByIdsAsync(List<string> ids);
}
