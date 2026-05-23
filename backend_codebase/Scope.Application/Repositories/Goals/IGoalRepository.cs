using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface IGoalRepository : IBaseRepository<Goal>
{
    Task<List<Goal>> FindUpdatedSinceAsync(string userId, DateTime since);
}
