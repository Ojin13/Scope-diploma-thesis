using AutoMapper;
using Microsoft.EntityFrameworkCore;
using Scope.Application.Repositories.Inventory;
using Scope.Domain.Entities.Inventory;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Entities.Inventory;

namespace Scope.Infrastructure.Repositories.Inventory;

public class WishlistItemRepository(DatabaseContext context, IMapper mapper)
    : BaseRepository<WishlistItem, WishlistItemEntity>(context, mapper),
        IWishlistItemRepository
{
    public async Task<List<WishlistItem>> FindUpdatedSinceAsync(string userId, DateTime since)
    {
        var entities = await Context
            .WishlistItems.AsNoTracking()
            .Where(e => e.UserId == userId && e.UpdatedAt > since)
            .ToListAsync();
        return entities.Select(e => Mapper.Map<WishlistItem>(e)).ToList();
    }

    public async Task<List<string>?> PurgeSoftDeletedImageFilenamesAsync(string userId)
    {
        // Wrap the fetch + clear in a single transaction so a concurrent writer cannot
        // insert a new filename between our SELECT and UPDATE.
        await using var transaction = await Context.Database.BeginTransactionAsync();

        try
        {
            var filenames = await Context
                .WishlistItems.Where(w =>
                    w.UserId == userId && w.IsDeleted && w.ImageFilename != null
                )
                .Select(w => w.ImageFilename!)
                .ToListAsync();

            if (filenames.Count > 0)
            {
                await Context
                    .WishlistItems.Where(w =>
                        w.UserId == userId && w.IsDeleted && w.ImageFilename != null
                    )
                    .ExecuteUpdateAsync(s => s.SetProperty(w => w.ImageFilename, (string?)null));
            }

            await transaction.CommitAsync();
            return filenames;
        }
        catch
        {
            await transaction.RollbackAsync();
            throw;
        }
    }
}
