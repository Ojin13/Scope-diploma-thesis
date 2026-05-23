using Scope.Domain.Entities.Arena;

namespace Scope.Application.Repositories.Arena;

public interface IArenaFightRepository : IBaseRepository<ArenaFight>
{
    Task<List<ArenaFight>> FindUpdatedSinceAsync(string userId, DateTime since);

    // Counts arena fights whose CreatedAt is at or after since. Used by
    // arena charge computation to subtract consumed entries from the daily
    // allotment.
    Task<int> CountCreatedSinceAsync(
        string userId,
        DateTime since,
        CancellationToken cancellationToken = default
    );

    Task<int> HardDeleteOlderThanAsync(string userId, DateTime cutoff);

    // OpponentIds of the user's most recent fights, newest first, up to
    // count. Used by matchmaking to avoid pairing the user with the same
    // opponent multiple times in a row.
    Task<List<string>> GetRecentOpponentIdsAsync(
        string userId,
        int count,
        CancellationToken cancellationToken = default
    );
}
