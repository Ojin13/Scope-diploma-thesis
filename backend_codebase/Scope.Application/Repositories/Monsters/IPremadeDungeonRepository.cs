using Scope.Domain.Entities.Monsters;

namespace Scope.Application.Repositories.Monsters;

public interface IPremadeDungeonRepository : IBaseRepository<PremadeDungeon>
{
    Task<List<PremadeDungeon>> FindUpdatedSinceAsync(DateTime since);
}
