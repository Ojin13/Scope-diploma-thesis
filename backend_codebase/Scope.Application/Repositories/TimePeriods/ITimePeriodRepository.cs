using Scope.Domain.Entities.TimePeriods;

namespace Scope.Application.Repositories.TimePeriods;

// Time periods are global, no owner.
public interface ITimePeriodRepository : IBaseRepository<TimePeriod>
{
    Task<List<TimePeriod>> FindByIdsAsync(List<string> ids);
    Task<List<TimePeriod>> FindByIdsUpdatedSinceAsync(List<string> ids, DateTime since);
}
