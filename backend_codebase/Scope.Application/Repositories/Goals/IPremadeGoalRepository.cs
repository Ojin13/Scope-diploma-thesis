using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface IPremadeGoalRepository : IBaseRepository<PremadeGoal>
{
    Task<List<PremadeGoal>> FindUpdatedSinceAsync(DateTime since);

    // Batch updates NumberOfUsers for the given premade goal ids. Each
    // entry maps a goal id to a delta of +1 or -1.
    Task UpdateNumberOfUsersAsync(Dictionary<string, int> goalIdToChange);
}
