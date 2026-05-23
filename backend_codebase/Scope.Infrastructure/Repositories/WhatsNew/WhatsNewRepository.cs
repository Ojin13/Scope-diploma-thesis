using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.WhatsNew;
using Scope.Domain.Entities.WhatsNew;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.WhatsNew;

namespace Scope.Infrastructure.Repositories.WhatsNew;

public class WhatsNewRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<WhatsNewItem, WhatsNewItemEntity>(context, mapper),
        IWhatsNewRepository
{
    public async Task<IEnumerable<WhatsNewItem>> GetAllActiveOrderedByPublishedAtDescAsync()
    {
        var entities = await Context
            .Set<WhatsNewItemEntity>()
            .AsNoTracking()
            .Where(e => !e.IsDeleted)
            .OrderByDescending(e => e.PublishedAt)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<WhatsNewItem>(e));
    }
}
