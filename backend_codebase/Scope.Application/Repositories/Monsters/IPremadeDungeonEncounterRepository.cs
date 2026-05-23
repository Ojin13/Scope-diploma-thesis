using Scope.Domain.Entities.Monsters;

namespace Scope.Application.Repositories.Monsters;

public interface IPremadeDungeonEncounterRepository : IBaseRepository<PremadeDungeonEncounter>
{
    Task<List<PremadeDungeonEncounter>> FindUpdatedSinceAsync(DateTime since);
}
