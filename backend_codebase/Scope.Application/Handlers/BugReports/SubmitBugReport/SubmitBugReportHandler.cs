using System.Text;
using System.Text.Json;
using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Entities.BugReports;
using Scope.Domain.Exceptions;

namespace Scope.Application.Handlers.BugReports.SubmitBugReport;

public class SubmitBugReportHandler(
    IUnitOfWork unitOfWork,
    ICurrentUserService currentUserService,
    IGcsStorageService gcsService,
    ILogger<SubmitBugReportHandler> logger
) : IRequestHandler<SubmitBugReportCommand, SubmitBugReportResult>
{
    public async Task<SubmitBugReportResult> Handle(
        SubmitBugReportCommand request,
        CancellationToken cancellationToken
    )
    {
        if (!currentUserService.IsAuthenticated || string.IsNullOrEmpty(currentUserService.UserId))
        {
            throw new DomainException(
                "User must be authenticated to submit a bug report",
                401,
                ErrorCodes.AuthenticationRequired
            );
        }

        var userId = currentUserService.UserId;
        var bugReportId = request.BugReportId;

        // Upload log content to GCS, non fatal, we still submit the report if this fails.
        string? logFilename = null;
        if (!string.IsNullOrWhiteSpace(request.LogContent))
        {
            logFilename = await UploadLogToGcsAsync(bugReportId, request.LogContent);
        }

        string? screenshotFilenamesJson =
            request.ScreenshotFilenames.Count > 0
                ? JsonSerializer.Serialize(request.ScreenshotFilenames)
                : null;

        var bugReport = new BugReport
        {
            Id = bugReportId,
            UserId = userId,
            ContactEmail = request.ContactEmail,
            Description = request.Description,
            LogFilename = logFilename,
            AppVersion = request.AppVersion,
            Platform = request.Platform,
            OsVersion = request.OsVersion,
            DeviceModel = request.DeviceModel,
            ScreenshotFilenames = screenshotFilenamesJson,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow,
            IsDeleted = false,
        };

        await unitOfWork.BugReports.AddAsync(bugReport);
        await unitOfWork.CompleteAsync();

        logger.LogInformation(
            "Bug report {BugReportId} submitted by user {UserId}",
            bugReportId,
            userId
        );

        return new SubmitBugReportResult { BugReportId = bugReportId };
    }

    private async Task<string?> UploadLogToGcsAsync(string bugReportId, string logContent)
    {
        try
        {
            var filename = $"bugreport_log_{Guid.NewGuid():N}.txt";
            var objectPath = $"bugReports/{bugReportId}/logs/{filename}";

            using var stream = new MemoryStream(Encoding.UTF8.GetBytes(logContent));
            await gcsService.UploadAsync(objectPath, stream, "text/plain");

            return filename;
        }
        catch (Exception ex)
        {
            logger.LogWarning(
                ex,
                "Failed to upload bug report logs to GCS, submitting report without logs"
            );
            return null;
        }
    }
}
