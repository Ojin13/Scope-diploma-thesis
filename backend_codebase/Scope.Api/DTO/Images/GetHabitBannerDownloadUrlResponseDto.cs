namespace Scope.Api.DTO.Images;

public record GetHabitBannerDownloadUrlResponseDto
{
    public required string SignedUrl { get; init; }

    public required DateTime ExpiresAt { get; init; }
}
