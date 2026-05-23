using Scope.Domain.Entities.Inventory;

namespace Scope.Application.Repositories.Inventory;

public interface IWishlistItemRepository : IBaseRepository<WishlistItem>
{
    Task<List<WishlistItem>> FindUpdatedSinceAsync(string userId, DateTime since);

    // Clears the ImageFilename on every soft deleted wishlist item for
    // the user and returns the cleared filenames so the caller can purge
    // the matching GCS blobs. Wishlist deletion is non undoable so blobs
    // are safe to purge once the soft delete commits.
    Task<List<string>?> PurgeSoftDeletedImageFilenamesAsync(string userId);
}
