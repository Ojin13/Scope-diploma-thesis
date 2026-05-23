namespace Scope.Application.Handlers.BugReports.UploadBugReportLog;

public record UploadBugReportLogResult
{
    public required string SignedUrl { get; init; }
    public required string Filename { get; init; }
    public required long MaxFileSizeBytes { get; init; }
}
