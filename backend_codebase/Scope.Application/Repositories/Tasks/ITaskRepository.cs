using Scope.Domain.Entities.Tasks;

namespace Scope.Application.Repositories.Tasks;

public interface ITaskRepository : IBaseRepository<TaskModel>
{
    Task<List<TaskModel>> FindUpdatedSinceAsync(string userId, DateTime since);
}
