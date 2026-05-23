namespace Scope.Application.Handlers.Images.UploadHabitBanner;

public record UploadHabitBannerResult
{
    public required string SignedUrl { get; init; }
    public required string Filename { get; init; }
    public required DateTime ExpiresAt { get; init; }
    public required long MaxFileSizeBytes { get; init; }
}
