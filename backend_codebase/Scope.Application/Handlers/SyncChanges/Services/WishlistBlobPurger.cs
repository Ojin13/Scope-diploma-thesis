using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;

namespace Scope.Application.Handlers.SyncChanges.Services;

public sealed class WishlistBlobPurger(
    IUnitOfWork unitOfWork,
    IGcsStorageService gcsService,
    ILogger<WishlistBlobPurger> logger
)
{
    public async Task PurgeAsync(string userId, CancellationToken cancellationToken)
    {
        var purgedFilenames =
            await unitOfWork.WishlistItems.PurgeSoftDeletedImageFilenamesAsync(userId) ?? [];

        foreach (var filename in purgedFilenames)
        {
            try
            {
                await gcsService.DeleteObjectAsync($"users/{userId}/wishlistItems/{filename}");
            }
            catch (Exception ex)
            {
                logger.LogWarning(
                    ex,
                    "Failed to delete orphaned wishlist image {Filename} for user {UserId}",
                    filename,
                    userId
                );
            }
        }
    }
}
