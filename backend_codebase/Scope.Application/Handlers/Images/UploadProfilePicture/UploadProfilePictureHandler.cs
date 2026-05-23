using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.UploadProfilePicture;

// Builds a signed upload URL for a profile picture.
// Path is users/{userId}/profilePicture/{filename}.
public class UploadProfilePictureHandler(
    IGcsStorageService gcsService,
    ICurrentUserService currentUserService,
    ILogger<UploadProfilePictureHandler> logger
) : IRequestHandler<UploadProfilePictureCommand, UploadProfilePictureResult>
{
    public async Task<UploadProfilePictureResult> Handle(
        UploadProfilePictureCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to upload profile picture",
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
        var extension = gcsService.GetFileExtension(request.ContentType);

        // Full GUID keeps names unique and busts CDN caches on updates.
        var uniqueId = Guid.NewGuid().ToString("N");
        var filename = $"profile_{userId}_{uniqueId}{extension}";

        var folderPath = $"users/{userId}/profilePicture/";
        var objectPath = $"{folderPath}{filename}";

        var result = await gcsService.GenerateUploadSignedUrlAsync(objectPath, request.ContentType);

        // We do not touch the DB here to avoid a race, the filename is
        // confirmed through ConfirmProfilePictureUpload after the client
        // actually uploads the image.

        logger.LogInformation(
            "Generated profile picture upload URL for user {UserId}, filename {Filename}",
            userId,
            filename
        );

        return new UploadProfilePictureResult
        {
            SignedUrl = result.SignedUrl,
            Filename = filename,
            ExpiresAt = result.ExpiresAt,
            MaxFileSizeBytes = gcsService.MaxFileSizeBytes,
        };
    }
}
