using Scope.Domain.Entities.Habits;

namespace Scope.Application.Repositories.Habits;

public interface IHabitIntervalRepository : IBaseRepository<HabitInterval>
{
    Task<List<HabitInterval>> FindUpdatedSinceAsync(string userId, DateTime since);
    Task<List<HabitInterval>> GetByIdsAsync(IEnumerable<string> ids);
}
