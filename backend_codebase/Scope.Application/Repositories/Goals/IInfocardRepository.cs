using Scope.Domain.Entities.Goals;

namespace Scope.Application.Repositories.Goals;

public interface IInfocardRepository : IBaseRepository<Infocard>
{
    Task<List<Infocard>> FindUpdatedSinceAsync(string userId, DateTime since);
}
