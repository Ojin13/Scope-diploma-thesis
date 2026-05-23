using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Inventory;
using Scope.Domain.Entities.Inventory;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Inventory;

namespace Scope.Infrastructure.Repositories.Inventory;

public class InventoryEntryRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<InventoryEntry, InventoryEntryEntity>(context, mapper),
        IInventoryEntryRepository
{
    public async Task<List<InventoryEntry>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .InventoryEntries.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<InventoryEntry>(e)).ToList();
    }
}
