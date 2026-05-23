using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.GetHabitBannerDownloadUrl;

// Builds the full GCS object path server side from the habit id and
// filename, then returns a signed download URL.
public class GetHabitBannerDownloadUrlHandler(
    IGcsStorageService gcsService,
    ICurrentUserService currentUserService,
    ILogger<GetHabitBannerDownloadUrlHandler> logger
) : IRequestHandler<GetHabitBannerDownloadUrlCommand, GetHabitBannerDownloadUrlResult>
{
    public async Task<GetHabitBannerDownloadUrlResult> Handle(
        GetHabitBannerDownloadUrlCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to download habit banner",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        if (string.IsNullOrWhiteSpace(request.HabitId))
        {
            throw new DomainException("Habit ID is required", 400, ErrorCodes.InvalidRequest);
        }

        if (string.IsNullOrWhiteSpace(request.Filename))
        {
            throw new DomainException("Filename is required", 400, ErrorCodes.InvalidRequest);
        }

        var objectPath = $"habits/{request.HabitId}/bannerImage/{request.Filename}";

        var result = await gcsService.GenerateDownloadSignedUrlAsync(objectPath);

        logger.LogInformation(
            "Generated habit banner download URL for habit {HabitId}",
            request.HabitId
        );

        return new GetHabitBannerDownloadUrlResult
        {
            SignedUrl = result.SignedUrl,
            ExpiresAt = result.ExpiresAt,
        };
    }
}
