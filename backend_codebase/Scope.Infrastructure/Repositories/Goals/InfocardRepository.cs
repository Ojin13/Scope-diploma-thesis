using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Goals;
using Scope.Domain.Entities.Goals;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Repositories.Goals;

public class InfocardRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<Infocard, InfocardEntity>(context, mapper),
        IInfocardRepository
{
    public async Task<List<Infocard>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .Infocards.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<Infocard>(e)).ToList();
    }
}
