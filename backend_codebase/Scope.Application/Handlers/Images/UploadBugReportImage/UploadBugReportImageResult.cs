namespace Scope.Application.Handlers.Images.UploadBugReportImage;

public record UploadBugReportImageResult
{
    public required string SignedUrl { get; init; }
    public required string Filename { get; init; }
    public required long MaxFileSizeBytes { get; init; }
}
