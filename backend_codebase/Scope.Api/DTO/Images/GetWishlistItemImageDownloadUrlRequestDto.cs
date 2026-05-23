namespace Scope.Api.DTO.Images;

public record GetWishlistItemImageDownloadUrlRequestDto
{
    public required string UserId { get; init; }
    public required string Filename { get; init; }
}
