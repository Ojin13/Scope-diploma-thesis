using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.ResetUser;

public class ResetUserCommandHandler(
    IUnitOfWork unitOfWork,
    IGcsStorageService gcsStorageService,
    ICurrentUserService currentUserService,
    ILogger<ResetUserCommandHandler> logger
) : IRequestHandler<ResetUserCommand, ResetUserCommandResult>
{
    public async Task<ResetUserCommandResult> Handle(
        ResetUserCommand request,
        CancellationToken cancellationToken
    )
    {
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot reset another user's account",
                403,
                ErrorCodes.Forbidden
            );
        }

        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);
        if (user == null)
        {
            throw new DomainException("User not found", 404, ErrorCodes.UserNotFound);
        }

        // Delete user images from GCS, both profile pictures and habit banners.
        var userImagePath = $"users/{request.UserId}/";
        try
        {
            var deletedCount = await gcsStorageService.DeleteAllInFolderAsync(userImagePath);
            logger.LogInformation(
                "Deleted {Count} image(s) for user {UserId} during reset",
                deletedCount,
                request.UserId
            );
        }
        catch (Exception ex)
        {
            // Log but do not fail, continue with the DB reset.
            logger.LogWarning(
                ex,
                "Failed to delete GCS images for user {UserId} during reset, continuing",
                request.UserId
            );
        }

        // Hard delete all user data and reset profile fields. Repo returns
        // the new ResetAt timestamp so the initiating client can mirror it
        // into lastResetAtUtc. Null means the row vanished between the
        // existence check and the reset, which is a race.
        var resetAtUtc = await unitOfWork.Users.ResetAsync(request.UserId);
        if (resetAtUtc == null)
        {
            throw new DomainException("Failed to reset user account", 500, ErrorCodes.ResetFailed);
        }

        await unitOfWork.CompleteAsync();

        return new ResetUserCommandResult { Success = true, ResetAtUtc = resetAtUtc };
    }
}
