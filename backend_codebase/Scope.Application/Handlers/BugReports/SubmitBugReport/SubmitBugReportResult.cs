namespace Scope.Application.Handlers.BugReports.SubmitBugReport;

public record SubmitBugReportResult
{
    public required string BugReportId { get; init; }
}
