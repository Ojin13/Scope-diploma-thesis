using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.ConfirmHabitBannerUpload;

// Second phase of the two phase upload, updates the DB only after the
// upload succeeds and deletes the old banner to avoid storage bloat.
public class ConfirmHabitBannerUploadHandler(
    ICurrentUserService currentUserService,
    IUnitOfWork unitOfWork,
    IGcsStorageService gcsService,
    ILogger<ConfirmHabitBannerUploadHandler> logger
) : IRequestHandler<ConfirmHabitBannerUploadCommand, ConfirmHabitBannerUploadResult>
{
    public async Task<ConfirmHabitBannerUploadResult> Handle(
        ConfirmHabitBannerUploadCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to confirm habit banner upload",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        var userId = currentUserService.UserId;
        var premadeHabitId = request.PremadeHabitId;
        var newFilename = request.Filename;

        // Check the filename pattern, this is a security check.
        if (!newFilename.StartsWith($"habit_{premadeHabitId}_"))
        {
            throw new DomainException("Invalid filename format", 400, ErrorCodes.InvalidRequest);
        }

        var premadeHabit = await unitOfWork.PremadeHabits.GetByIdAsync(premadeHabitId);
        if (premadeHabit == null)
        {
            throw new DomainException(
                "Premade habit not found",
                404,
                ErrorCodes.PremadeHabitNotFound
            );
        }

        if (premadeHabit.AuthorId != userId)
        {
            throw new DomainException(
                "User is not the author of this premade habit",
                403,
                ErrorCodes.Forbidden
            );
        }

        var oldFilename = premadeHabit.CustomBannerImageFilename;

        premadeHabit.CustomBannerImageFilename = newFilename;
        premadeHabit.UpdatedAt = DateTime.UtcNow;

        await unitOfWork.PremadeHabits.UpdateRangeAsync(new[] { premadeHabit });
        await unitOfWork.CompleteAsync();

        // Delete the old banner only after the DB update, otherwise we risk
        // leaving the habit with no picture if the DB update fails.
        if (!string.IsNullOrEmpty(oldFilename))
        {
            try
            {
                var folderPath = $"habits/{premadeHabitId}/bannerImage/";
                var oldObjectPath = $"{folderPath}{oldFilename}";
                await gcsService.DeleteObjectAsync(oldObjectPath);
            }
            catch (Exception ex)
            {
                // Old file cleanup is not critical, just log and move on.
                logger.LogWarning(ex, "Failed to delete old habit banner: {Message}", ex.Message);
            }
        }

        return new ConfirmHabitBannerUploadResult { Success = true, Filename = newFilename };
    }
}
