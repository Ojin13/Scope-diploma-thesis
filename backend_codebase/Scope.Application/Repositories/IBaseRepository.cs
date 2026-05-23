using Scope.Domain.Entities;

namespace Scope.Application.Repositories;

public interface IBaseRepository<T>
    where T : BaseModel
{
    Task<T?> GetByIdAsync(String id);
    Task<IEnumerable<T>> GetAllAsync();
    Task<HashSet<string>> GetExistingIdsAsync(IEnumerable<string> ids);
    Task AddAsync(T entity);
    Task AddRangeAsync(IEnumerable<T> entities);
    Task UpdateAsync(T entity);
    Task UpdateRangeAsync(IEnumerable<T> entities);
    Task SoftDeleteRangeAsync(IEnumerable<T> entities);
}
