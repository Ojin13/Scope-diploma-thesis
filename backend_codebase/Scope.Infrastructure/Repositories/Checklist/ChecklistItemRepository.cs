using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Checklist;
using Scope.Domain.Entities.Checklist;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Checklist;

namespace Scope.Infrastructure.Repositories.Checklist;

public class ChecklistItemRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<ChecklistItem, ChecklistItemEntity>(context, mapper),
        IChecklistItemRepository
{
    public async Task<List<ChecklistItem>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .ChecklistItems.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<ChecklistItem>(e)).ToList();
    }

    public async Task<int> CountDistinctCompletedTypesAsync(
        string userId,
        CancellationToken cancellationToken = default
    )
    {
        return await Context
            .ChecklistItems.AsNoTracking()
            .Where(e => e.UserId == userId && e.IsCompleted && !e.IsDeleted)
            .Select(e => e.ItemType)
            .Distinct()
            .CountAsync(cancellationToken);
    }
}
