using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.ConfirmWishlistItemImageUpload;

// Second phase of the two phase upload, updates the DB only after the
// upload succeeds and deletes the old image to avoid storage bloat.
public class ConfirmWishlistItemImageUploadHandler(
    ICurrentUserService currentUserService,
    IUnitOfWork unitOfWork,
    IGcsStorageService gcsService,
    ILogger<ConfirmWishlistItemImageUploadHandler> logger
) : IRequestHandler<ConfirmWishlistItemImageUploadCommand, ConfirmWishlistItemImageUploadResult>
{
    public async Task<ConfirmWishlistItemImageUploadResult> Handle(
        ConfirmWishlistItemImageUploadCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to confirm wishlist item image upload",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        var userId = currentUserService.UserId;
        var newFilename = request.Filename;

        // Check the filename pattern, this is a security check.
        if (!newFilename.StartsWith($"wishlistItem_{request.WishlistItemId}_"))
        {
            throw new DomainException("Invalid filename format", 400, ErrorCodes.InvalidRequest);
        }

        var item = await unitOfWork.WishlistItems.GetByIdAsync(request.WishlistItemId);
        if (item == null || item.IsDeleted)
        {
            throw new DomainException("Wishlist item not found", 404, ErrorCodes.InvalidRequest);
        }

        if (item.UserId != userId)
        {
            throw new DomainException(
                "Cannot confirm image for another user's wishlist item",
                403,
                ErrorCodes.Forbidden
            );
        }

        var oldFilename = item.ImageFilename;

        item.ImageFilename = newFilename;
        item.UpdatedAt = DateTime.UtcNow;

        await unitOfWork.WishlistItems.UpdateRangeAsync(new[] { item });
        await unitOfWork.CompleteAsync();

        // Delete the old image after the DB update, non fatal if it fails.
        if (!string.IsNullOrEmpty(oldFilename))
        {
            try
            {
                var oldObjectPath = $"users/{userId}/wishlistItems/{oldFilename}";
                await gcsService.DeleteObjectAsync(oldObjectPath);
            }
            catch (Exception ex)
            {
                logger.LogWarning(
                    ex,
                    "Failed to delete old wishlist item image: {Message}",
                    ex.Message
                );
            }
        }

        return new ConfirmWishlistItemImageUploadResult { Success = true, Filename = newFilename };
    }
}
