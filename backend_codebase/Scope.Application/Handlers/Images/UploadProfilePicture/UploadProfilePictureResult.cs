namespace Scope.Application.Handlers.Images.UploadProfilePicture;

public record UploadProfilePictureResult
{
    public required string SignedUrl { get; init; }
    public required string Filename { get; init; }
    public required DateTime ExpiresAt { get; init; }
    public required long MaxFileSizeBytes { get; init; }
}
