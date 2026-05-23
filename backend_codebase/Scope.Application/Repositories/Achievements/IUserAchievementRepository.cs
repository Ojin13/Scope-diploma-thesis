using Scope.Domain.Entities.Achievements;

namespace Scope.Application.Repositories.Achievements;

public interface IUserAchievementRepository : IBaseRepository<UserAchievement>
{
    Task<List<UserAchievement>> FindUpdatedSinceAsync(string userId, DateTime since);

    // Count of distinct users who unlocked each achievement, non deleted only.
    Task<Dictionary<string, int>> GetUnlockCountsAsync();
}
