using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.GetProfilePictureDownloadUrl;

// Builds the full GCS object path server side from the user id and
// filename, then returns a signed download URL.
public class GetProfilePictureDownloadUrlHandler(
    IGcsStorageService gcsService,
    ICurrentUserService currentUserService,
    ILogger<GetProfilePictureDownloadUrlHandler> logger
) : IRequestHandler<GetProfilePictureDownloadUrlCommand, GetProfilePictureDownloadUrlResult>
{
    public async Task<GetProfilePictureDownloadUrlResult> Handle(
        GetProfilePictureDownloadUrlCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to download profile picture",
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

        var objectPath = $"users/{request.UserId}/profilePicture/{request.Filename}";

        var result = await gcsService.GenerateDownloadSignedUrlAsync(objectPath);

        logger.LogInformation(
            "Generated profile picture download URL for user {UserId}",
            request.UserId
        );

        return new GetProfilePictureDownloadUrlResult
        {
            SignedUrl = result.SignedUrl,
            ExpiresAt = result.ExpiresAt,
        };
    }
}
