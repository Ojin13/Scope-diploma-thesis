using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.DeleteUser;

public class DeleteUserCommandHandler(
    IUnitOfWork unitOfWork,
    IGcsStorageService gcsStorageService,
    ICurrentUserService currentUserService,
    ILogger<DeleteUserCommandHandler> logger
) : IRequestHandler<DeleteUserCommand, DeleteUserCommandResult>
{
    public async Task<DeleteUserCommandResult> Handle(
        DeleteUserCommand request,
        CancellationToken cancellationToken
    )
    {
        // Caller can only delete their own account.
        if (currentUserService.UserId != request.UserId)
        {
            throw new DomainException(
                "Cannot delete another user's account",
                403,
                ErrorCodes.Forbidden
            );
        }

        // Verify user exists.
        var user = await unitOfWork.Users.GetByIdAsync(request.UserId);
        if (user == null)
        {
            throw new DomainException("User not found", 404, ErrorCodes.UserNotFound);
        }

        // Delete user images from GCS. Failures are logged but don't abort.
        var userImagePath = $"users/{request.UserId}/";
        try
        {
            var deletedCount = await gcsStorageService.DeleteAllInFolderAsync(userImagePath);
            logger.LogInformation(
                "Deleted {Count} image(s) for user {UserId}",
                deletedCount,
                request.UserId
            );
        }
        catch (Exception ex)
        {
            // Log but do not fail; continue with the DB deletion.
            logger.LogWarning(
                ex,
                "Failed to delete GCS images for user {UserId}, continuing with deletion",
                request.UserId
            );
        }

        // Archive published premade habits before the FK cascade nulls
        // AuthorId; see PremadeHabitRepository.FindUpdatedSinceAsync for
        // why the IsArchived filter matters.
        await unitOfWork.PremadeHabits.ArchiveByAuthorIdAsync(request.UserId);

        // Cascade deletes handle related data; Firebase Auth deletion is the client's job.
        var deleted = await unitOfWork.Users.DeleteAsync(request.UserId);
        if (!deleted)
        {
            throw new DomainException(
                "Failed to delete user from database",
                500,
                ErrorCodes.DeleteFailed
            );
        }

        await unitOfWork.CompleteAsync();

        return new DeleteUserCommandResult { Success = true };
    }
}
