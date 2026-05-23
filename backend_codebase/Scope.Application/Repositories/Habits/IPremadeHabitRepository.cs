using Scope.Domain.Entities.Habits;

namespace Scope.Application.Repositories.Habits;

public interface IPremadeHabitRepository : IBaseRepository<PremadeHabit>
{
    Task<List<PremadeHabit>> FindUpdatedSinceAsync(DateTime since);

    // All custom published premade habits, meaning rows with a non null AuthorId.
    Task<List<PremadeHabit>> GetAllCustomAsync();

    // Fetch premade habits by id. Used to pull in custom premade habits
    // referenced by synced entities.
    Task<List<PremadeHabit>> GetByIdsAsync(IEnumerable<string> ids);

    // Batch update NumberOfUsers for multiple premade habits. Values are
    // signed deltas.
    Task UpdateNumberOfUsersAsync(Dictionary<string, int> habitIdToChange);

    // Archives every published habit authored by the user. Called during
    // account deletion so the rows survive for other enrolled users
    // without looking like system defaults after the FK cascade nulls AuthorId.
    Task ArchiveByAuthorIdAsync(string authorId);
}
