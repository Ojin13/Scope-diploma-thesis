using MediatR;

namespace Scope.Application.Handlers.BugReports.SubmitBugReport;

public record SubmitBugReportCommand : IRequest<SubmitBugReportResult>
{
    public required string BugReportId { get; init; }
    public required string ContactEmail { get; init; }
    public required string Description { get; init; }
    public required string LogContent { get; init; }
    public required string AppVersion { get; init; }
    public required string Platform { get; init; }
    public required string OsVersion { get; init; }
    public required string DeviceModel { get; init; }
    public List<string> ScreenshotFilenames { get; init; } = [];
}
