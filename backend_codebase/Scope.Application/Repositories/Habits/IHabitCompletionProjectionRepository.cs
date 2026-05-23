using Scope.Domain.Entities.Habits;

namespace Scope.Application.Repositories.Habits;

public interface IHabitCompletionProjectionRepository : IBaseRepository<HabitCompletionProjection>
{
    Task<List<HabitCompletionProjection>> FindUpdatedSinceAsync(DateTime since);
}
