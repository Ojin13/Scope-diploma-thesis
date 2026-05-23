namespace Scope.Api.DTO.Images;

public record ConfirmWishlistItemImageUploadRequestDto
{
    public required string WishlistItemId { get; init; }
    public required string Filename { get; init; }
}
