namespace Scope.Application.Handlers.Images.GetWishlistItemImageDownloadUrl;

public record GetWishlistItemImageDownloadUrlResult
{
    public required string SignedUrl { get; init; }
    public required DateTime ExpiresAt { get; init; }
}
