namespace Scope.Api.DTO.Images;

public record ConfirmWishlistItemImageUploadResponseDto
{
    public required bool Success { get; init; }
    public required string Filename { get; init; }
}
