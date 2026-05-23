namespace Scope.Api.DTO.Images;

public record GetProfilePictureDownloadUrlResponseDto
{
    public required string SignedUrl { get; init; }

    public required DateTime ExpiresAt { get; init; }
}
