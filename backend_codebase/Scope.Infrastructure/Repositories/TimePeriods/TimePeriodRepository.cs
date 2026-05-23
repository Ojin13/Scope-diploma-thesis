using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.TimePeriods;
using Scope.Domain.Entities.TimePeriods;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.TimePeriods;

namespace Scope.Infrastructure.Repositories.TimePeriods;

// Time periods are global, no owner.
public class TimePeriodRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<TimePeriod, TimePeriodEntity>(context, mapper),
        ITimePeriodRepository
{
    public async Task<List<TimePeriod>> FindByIdsAsync(List<string> ids)
    {
        if (!ids.Any())
            return new List<TimePeriod>();

        var entities = await Context
            .TimePeriods.AsNoTracking()
            .Where(t => ids.Contains(t.Id))
            .ToListAsync();
        return entities.Select(e => Mapper.Map<TimePeriod>(e)).ToList();
    }

    public async Task<List<TimePeriod>> FindByIdsUpdatedSinceAsync(List<string> ids, DateTime since)
    {
        if (!ids.Any())
            return new List<TimePeriod>();

        var entities = await Context
            .TimePeriods.AsNoTracking()
            .Where(t => ids.Contains(t.Id) && t.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<TimePeriod>(e)).ToList();
    }
}
