using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface ITaskGoalConnectorRepository : IBaseRepository<TaskGoalConnector>
{
    Task<List<TaskGoalConnector>> FindUpdatedSinceAsync(string userId, DateTime since);
}
