using System.ComponentModel.DataAnnotations;

namespace Scope.Api.DTO.BugReports;

public record SubmitBugReportRequestDto
{
    [Required]
    public required string BugReportId { get; init; }

    [Required]
    public required string ContactEmail { get; init; }

    [Required]
    public required string Description { get; init; }

    [Required]
    public required string LogContent { get; init; }

    [Required]
    public required string AppVersion { get; init; }

    [Required]
    public required string Platform { get; init; }

    [Required]
    public required string OsVersion { get; init; }

    [Required]
    public required string DeviceModel { get; init; }

    public List<string> ScreenshotFilenames { get; init; } = [];
}
