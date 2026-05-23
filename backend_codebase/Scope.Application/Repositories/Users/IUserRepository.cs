using Scope.Domain.Entities.Users;

namespace Scope.Application.Repositories.Users;

public interface IUserRepository : IBaseRepository<User>
{
    Task<User?> GetByEmailAsync(string email);
    Task<bool> ExistsByEmailAsync(string email);
    Task<bool> DeleteAsync(string userId);

    // Hard-deletes all user-owned data and resets profile fields to defaults.
    // The user row stays (username, email, encryption key, HMAC key). Stamps
    // ResetAt = UtcNow and returns it so the client can mirror it locally
    // and pass the next sync barrier. Returns null if the user isn't found.
    Task<DateTime?> ResetAsync(string userId);

    // Batch fetch by id, used by leaderboard and arena lookups.
    Task<List<User>> GetByIdsAsync(List<string> userIds);

    // Paginated leaderboard of non-anonymous users, ranked by exp desc,
    // CreatedAt asc as the tiebreaker.
    Task<List<User>> GetLeaderboardPageAsync(int offset, int limit);

    Task<int> GetNonAnonymousUserCountAsync();

    // 1-based rank on the leaderboard. Same ordering as the page query.
    Task<int> GetUserRankAsync(string userId);

    // Random non-anonymous user with an avatar class whose exp is within a
    // level-tiered band of the given amount, falling back to any eligible
    // user if the band is empty. Excludes the caller and any opponent ids
    // passed in (avoids repeat matchups). Returns null if nothing matches.
    Task<User?> GetRandomMatchmakeOpponentAsync(
        string excludeUserId,
        int expAmount,
        IReadOnlyCollection<string>? excludeOpponentIds = null
    );

    // Returns the user only if UpdatedAt > since. Lets sync skip unchanged rows.
    Task<User?> FindUpdatedSinceAsync(string userId, DateTime since);
}
