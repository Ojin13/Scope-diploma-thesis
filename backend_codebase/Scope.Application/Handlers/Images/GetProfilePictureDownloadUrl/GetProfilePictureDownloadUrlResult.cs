namespace Scope.Application.Handlers.Images.GetProfilePictureDownloadUrl;

public record GetProfilePictureDownloadUrlResult
{
    public required string SignedUrl { get; init; }
    public required DateTime ExpiresAt { get; init; }
}
