using Scope.Domain.Entities.AdventureBoard;

namespace Scope.Application.Repositories.AdventureBoard;

public interface IAdventureQuestRepository : IBaseRepository<AdventureQuest>
{
    Task<List<AdventureQuest>> FindUpdatedSinceAsync(string userId, DateTime since);

    // Hard deletes adventure quests older than the cutoff. Called during
    // sync to prevent unbounded accumulation of daily quests.
    Task<int> HardDeleteOlderThanAsync(string userId, DateTime cutoff);
}
