namespace Scope.Api.DTO.Images;

public record UploadProfilePictureResponseDto
{
    public required string SignedUrl { get; init; }

    public required string Filename { get; init; }

    public required DateTime ExpiresAt { get; init; }

    public required long MaxFileSizeBytes { get; init; }
}
