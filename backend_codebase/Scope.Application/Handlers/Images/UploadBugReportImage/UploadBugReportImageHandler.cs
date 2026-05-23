using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.Images.UploadBugReportImage;

// Builds a signed upload URL for a bug report screenshot.
// Path is bugReports/{bugReportId}/screenshots/{filename}.
public class UploadBugReportImageHandler(
    IGcsStorageService gcsService,
    ICurrentUserService currentUserService,
    ILogger<UploadBugReportImageHandler> logger
) : IRequestHandler<UploadBugReportImageCommand, UploadBugReportImageResult>
{
    public async Task<UploadBugReportImageResult> Handle(
        UploadBugReportImageCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to upload bug report screenshot",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        var userId = currentUserService.UserId;

        if (!gcsService.IsAllowedContentType(request.ContentType))
        {
            throw new DomainException(
                $"Content type '{request.ContentType}' is not allowed",
                400,
                ErrorCodes.InvalidContentType
            );
        }

        var extension = gcsService.GetFileExtension(request.ContentType);

        var uniqueId = Guid.NewGuid().ToString("N");
        var filename = $"bugreport_{userId}_{uniqueId}{extension}";

        var objectPath = $"bugReports/{request.BugReportId}/screenshots/{filename}";

        var result = await gcsService.GenerateUploadSignedUrlAsync(objectPath, request.ContentType);

        logger.LogInformation(
            "Generated bug report image upload URL for bug report {BugReportId}, filename {Filename}",
            request.BugReportId,
            filename
        );

        return new UploadBugReportImageResult
        {
            SignedUrl = result.SignedUrl,
            Filename = filename,
            MaxFileSizeBytes = gcsService.MaxFileSizeBytes,
        };
    }
}
