using System.ComponentModel.DataAnnotations;

namespace Scope.Api.DTO.Images;

public record UploadWishlistItemImageRequestDto
{
    [Required]
    public required string WishlistItemId { get; init; }

    [Required]
    public required string ContentType { get; init; }
}
