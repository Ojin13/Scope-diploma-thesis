namespace Scope.Api.DTO.BugReports;

public record SubmitBugReportResponseDto
{
    public required string BugReportId { get; init; }
}
