using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.GetWishlistItemImageDownloadUrl;

// Builds the full GCS object path server side from the user id and
// filename, then returns a signed download URL.
public class GetWishlistItemImageDownloadUrlHandler(
    IGcsStorageService gcsService,
    ICurrentUserService currentUserService,
    ILogger<GetWishlistItemImageDownloadUrlHandler> logger
) : IRequestHandler<GetWishlistItemImageDownloadUrlCommand, GetWishlistItemImageDownloadUrlResult>
{
    public async Task<GetWishlistItemImageDownloadUrlResult> Handle(
        GetWishlistItemImageDownloadUrlCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to download wishlist item image",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        if (string.IsNullOrWhiteSpace(request.UserId))
        {
            throw new DomainException("UserId is required", 400, ErrorCodes.InvalidRequest);
        }

        if (string.IsNullOrWhiteSpace(request.Filename))
        {
            throw new DomainException("Filename is required", 400, ErrorCodes.InvalidRequest);
        }

        var objectPath = $"users/{request.UserId}/wishlistItems/{request.Filename}";

        var result = await gcsService.GenerateDownloadSignedUrlAsync(objectPath);

        logger.LogInformation(
            "Generated wishlist item image download URL for user {UserId}",
            request.UserId
        );

        return new GetWishlistItemImageDownloadUrlResult
        {
            SignedUrl = result.SignedUrl,
            ExpiresAt = result.ExpiresAt,
        };
    }
}
