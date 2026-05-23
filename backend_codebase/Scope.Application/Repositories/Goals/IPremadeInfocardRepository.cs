using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface IPremadeInfocardRepository : IBaseRepository<PremadeInfocard>
{
    Task<List<PremadeInfocard>> FindUpdatedSinceAsync(DateTime since);
}
