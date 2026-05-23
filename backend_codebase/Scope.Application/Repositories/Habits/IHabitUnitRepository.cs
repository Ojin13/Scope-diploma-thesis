using Scope.Domain.Entities.Habits;

namespace Scope.Application.Repositories.Habits;

public interface IHabitUnitRepository : IBaseRepository<HabitUnit>
{
    Task<List<HabitUnit>> FindUpdatedSinceAsync(string userId, DateTime since);
    Task<List<HabitUnit>> GetByIdsAsync(IEnumerable<string> ids);
}
