using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface IPremadeGoalHabitConnectorRepository : IBaseRepository<PremadeGoalHabitConnector>
{
    Task<List<PremadeGoalHabitConnector>> FindUpdatedSinceAsync(DateTime since);
}
