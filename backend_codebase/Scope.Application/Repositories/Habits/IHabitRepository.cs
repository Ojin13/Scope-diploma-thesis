using Scope.Domain.Entities.Habits;

namespace Scope.Application.Repositories.Habits;

public interface IHabitRepository : IBaseRepository<Habit>
{
    Task<List<Habit>> FindUpdatedSinceAsync(string userId, DateTime since);
}
