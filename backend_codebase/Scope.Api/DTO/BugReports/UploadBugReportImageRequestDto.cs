using System.ComponentModel.DataAnnotations;

namespace Scope.Api.DTO.BugReports;

public record UploadBugReportImageRequestDto
{
    [Required]
    public required string BugReportId { get; init; }

    [Required]
    public required string ContentType { get; init; }
}
