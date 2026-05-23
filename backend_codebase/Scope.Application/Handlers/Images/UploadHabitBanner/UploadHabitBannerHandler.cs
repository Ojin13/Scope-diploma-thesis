using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.UploadHabitBanner;

// Builds a signed upload URL for a habit banner. Path is
// habits/{habitId}/bannerImage/habit_{habitId}_{uniqueId}{extension}.
// Filenames carry a full GUID to keep them unique and bust CDN caches on
// updates. Only the habit author can upload or update the banner.
public class UploadHabitBannerHandler(
    IGcsStorageService gcsService,
    ICurrentUserService currentUserService,
    IUnitOfWork unitOfWork,
    ILogger<UploadHabitBannerHandler> logger
) : IRequestHandler<UploadHabitBannerCommand, UploadHabitBannerResult>
{
    public async Task<UploadHabitBannerResult> Handle(
        UploadHabitBannerCommand request,
        CancellationToken cancellationToken
    )
    {
        // Validate authentication
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to upload habit banner",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        var userId = currentUserService.UserId;
        var premadeHabitId = request.HabitId;

        // Get the premade habit to verify ownership
        var premadeHabit = await unitOfWork.PremadeHabits.GetByIdAsync(premadeHabitId);
        if (premadeHabit == null)
        {
            throw new DomainException(
                "Premade habit not found",
                404,
                ErrorCodes.PremadeHabitNotFound
            );
        }

        // Verify the user is the author of this premade habit
        if (premadeHabit.AuthorId != userId)
        {
            throw new DomainException(
                "Only the author of the premade habit can update its banner",
                403,
                ErrorCodes.Forbidden
            );
        }

        // Validate content type
        if (!gcsService.IsAllowedContentType(request.ContentType))
        {
            throw new DomainException(
                $"Content type '{request.ContentType}' is not allowed",
                400,
                ErrorCodes.InvalidContentType
            );
        }

        var extension = gcsService.GetFileExtension(request.ContentType);

        // Full GUID keeps names unique and busts CDN caches on updates.
        var uniqueId = Guid.NewGuid().ToString("N");
        var filename = $"habit_{request.HabitId}_{uniqueId}{extension}";

        var folderPath = $"habits/{request.HabitId}/bannerImage/";
        var objectPath = $"{folderPath}{filename}";

        var result = await gcsService.GenerateUploadSignedUrlAsync(objectPath, request.ContentType);

        logger.LogInformation(
            "Generated habit banner upload URL for habit {HabitId}, filename {Filename}",
            request.HabitId,
            filename
        );

        return new UploadHabitBannerResult
        {
            SignedUrl = result.SignedUrl,
            Filename = filename,
            ExpiresAt = result.ExpiresAt,
            MaxFileSizeBytes = gcsService.MaxFileSizeBytes,
        };
    }
}
