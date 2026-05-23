using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.UploadWishlistItemImage;

// Builds a signed upload URL for a wishlist item image.
// Path is users/{userId}/wishlistItems/{filename}.
public class UploadWishlistItemImageHandler(
    IGcsStorageService gcsService,
    ICurrentUserService currentUserService,
    IUnitOfWork unitOfWork,
    ILogger<UploadWishlistItemImageHandler> logger
) : IRequestHandler<UploadWishlistItemImageCommand, UploadWishlistItemImageResult>
{
    public async Task<UploadWishlistItemImageResult> Handle(
        UploadWishlistItemImageCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to upload wishlist item image",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        if (!gcsService.IsAllowedContentType(request.ContentType))
        {
            throw new DomainException(
                $"Content type '{request.ContentType}' is not allowed",
                400,
                ErrorCodes.InvalidContentType
            );
        }

        var userId = currentUserService.UserId;

        var item = await unitOfWork.WishlistItems.GetByIdAsync(request.WishlistItemId);
        if (item == null || item.IsDeleted)
        {
            throw new DomainException("Wishlist item not found", 404, ErrorCodes.InvalidRequest);
        }

        if (item.UserId != userId)
        {
            throw new DomainException(
                "Cannot upload image for another user's wishlist item",
                403,
                ErrorCodes.Forbidden
            );
        }

        var extension = gcsService.GetFileExtension(request.ContentType);
        var uniqueId = Guid.NewGuid().ToString("N");
        var filename = $"wishlistItem_{request.WishlistItemId}_{uniqueId}{extension}";

        var folderPath = $"users/{userId}/wishlistItems/";
        var objectPath = $"{folderPath}{filename}";

        var result = await gcsService.GenerateUploadSignedUrlAsync(objectPath, request.ContentType);

        logger.LogInformation(
            "Generated wishlist item image upload URL for user {UserId}, item {ItemId}, filename {Filename}",
            userId,
            request.WishlistItemId,
            filename
        );

        return new UploadWishlistItemImageResult
        {
            SignedUrl = result.SignedUrl,
            Filename = filename,
            ExpiresAt = result.ExpiresAt,
            MaxFileSizeBytes = gcsService.MaxFileSizeBytes,
        };
    }
}
