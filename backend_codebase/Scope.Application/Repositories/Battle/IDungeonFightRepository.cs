using Scope.Domain.Entities.Battle;

namespace Scope.Application.Repositories.Battle;

public interface IDungeonFightRepository : IBaseRepository<DungeonFight>
{
    Task<List<DungeonFight>> FindUpdatedSinceAsync(string userId, DateTime since);
}
