using Scope.Domain.Entities.Soldiers;

namespace Scope.Application.Repositories.Soldiers;

public interface ISoldierRepository : IBaseRepository<Soldier>
{
    Task<List<Soldier>> FindUpdatedSinceAsync(string userId, DateTime since);
}
