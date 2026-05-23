using Scope.Domain.Entities.Monsters;

namespace Scope.Application.Repositories.Monsters;

public interface IPremadeMonsterRepository : IBaseRepository<PremadeMonster>
{
    Task<List<PremadeMonster>> FindUpdatedSinceAsync(DateTime since);
}
