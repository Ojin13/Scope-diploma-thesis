namespace Scope.Api.DTO.BugReports;

public record UploadBugReportImageResponseDto
{
    public required string SignedUrl { get; init; }
    public required string Filename { get; init; }
    public required long MaxFileSizeBytes { get; init; }
}
