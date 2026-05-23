namespace Scope.Application.Handlers.Images.GetHabitBannerDownloadUrl;

public record GetHabitBannerDownloadUrlResult
{
    public required string SignedUrl { get; init; }
    public required DateTime ExpiresAt { get; init; }
}
