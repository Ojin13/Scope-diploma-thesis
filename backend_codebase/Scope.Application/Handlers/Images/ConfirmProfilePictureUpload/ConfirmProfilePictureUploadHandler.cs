using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.ConfirmProfilePictureUpload;

// Second phase of the two phase upload, updates the DB only after the
// upload succeeds and deletes the old picture to avoid storage bloat.
public class ConfirmProfilePictureUploadHandler(
    ICurrentUserService currentUserService,
    IUnitOfWork unitOfWork,
    IGcsStorageService gcsService,
    ILogger<ConfirmProfilePictureUploadHandler> logger
) : IRequestHandler<ConfirmProfilePictureUploadCommand, ConfirmProfilePictureUploadResult>
{
    public async Task<ConfirmProfilePictureUploadResult> Handle(
        ConfirmProfilePictureUploadCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to confirm profile picture upload",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        var userId = currentUserService.UserId;
        var newFilename = request.Filename;

        // Check the filename pattern, this is a security check.
        if (!newFilename.StartsWith($"profile_{userId}_"))
        {
            throw new DomainException("Invalid filename format", 400, ErrorCodes.InvalidRequest);
        }

        var user = await unitOfWork.Users.GetByIdAsync(userId);
        if (user == null)
        {
            throw new DomainException("User not found", 404, ErrorCodes.UserNotFound);
        }

        var oldFilename = user.ProfilePictureFilename;

        // Update user's ProfilePictureFilename
        user.ProfilePictureFilename = newFilename;
        user.UpdatedAt = DateTime.UtcNow;

        await unitOfWork.Users.UpdateRangeAsync(new[] { user });
        await unitOfWork.CompleteAsync();

        // Delete the old picture only after the DB update, otherwise we
        // risk leaving the user with no picture if the DB update fails.
        if (!string.IsNullOrEmpty(oldFilename))
        {
            try
            {
                var folderPath = $"users/{userId}/profilePicture/";
                var oldObjectPath = $"{folderPath}{oldFilename}";
                await gcsService.DeleteObjectAsync(oldObjectPath);
            }
            catch (Exception ex)
            {
                // Old file cleanup is not critical, just log and move on.
                logger.LogWarning(
                    ex,
                    "Failed to delete old profile picture: {Message}",
                    ex.Message
                );
            }
        }

        return new ConfirmProfilePictureUploadResult { Success = true, Filename = newFilename };
    }
}
