using Scope.Domain.Entities.Habits;

namespace Scope.Application.Repositories.Habits;

public interface IHabitCompletionLogRepository : IBaseRepository<HabitCompletionLog>
{
    Task<List<HabitCompletionLog>> FindUpdatedSinceAsync(string userId, DateTime since);
}
