namespace Scope.Application.Handlers.Images.ConfirmWishlistItemImageUpload;

public record ConfirmWishlistItemImageUploadResult
{
    public required bool Success { get; init; }
    public required string Filename { get; init; }
}
