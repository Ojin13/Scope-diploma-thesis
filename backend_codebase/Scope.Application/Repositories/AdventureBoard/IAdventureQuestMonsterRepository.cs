using Scope.Domain.Entities.Monsters;

namespace Scope.Application.Repositories.AdventureBoard;

public interface IAdventureQuestMonsterRepository : IBaseRepository<AdventureQuestMonster>
{
    Task<List<AdventureQuestMonster>> FindUpdatedSinceAsync(string userId, DateTime since);
    Task<HashSet<string>> GetExistingIdsAsync(
        IEnumerable<string> ids,
        CancellationToken cancellationToken = default
    );
}
