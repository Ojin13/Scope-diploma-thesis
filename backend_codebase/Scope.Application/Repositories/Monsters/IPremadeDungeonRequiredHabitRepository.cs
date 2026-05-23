using Scope.Domain.Entities.Monsters;

namespace Scope.Application.Repositories.Monsters;

public interface IPremadeDungeonRequiredHabitRepository
    : IBaseRepository<PremadeDungeonRequiredHabit>
{
    Task<List<PremadeDungeonRequiredHabit>> FindUpdatedSinceAsync(DateTime since);
}
