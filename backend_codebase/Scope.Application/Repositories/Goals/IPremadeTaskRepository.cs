using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface IPremadeTaskRepository : IBaseRepository<PremadeTask>
{
    Task<List<PremadeTask>> FindUpdatedSinceAsync(DateTime since);
}
