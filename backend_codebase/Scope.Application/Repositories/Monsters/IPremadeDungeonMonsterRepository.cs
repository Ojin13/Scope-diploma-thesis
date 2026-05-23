using Scope.Domain.Entities.Monsters;

namespace Scope.Application.Repositories.Monsters;

public interface IPremadeDungeonMonsterRepository : IBaseRepository<PremadeDungeonMonster>
{
    Task<List<PremadeDungeonMonster>> FindUpdatedSinceAsync(DateTime since);
}
