using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface IGoalHabitConnectorRepository : IBaseRepository<GoalHabitConnector>
{
    Task<List<GoalHabitConnector>> FindUpdatedSinceAsync(string userId, DateTime since);
}
