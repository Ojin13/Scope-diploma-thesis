using MediatR;

namespace Scope.Application.Handlers.Images.UploadWishlistItemImage;

public record UploadWishlistItemImageCommand(string WishlistItemId, string ContentType)
    : IRequest<UploadWishlistItemImageResult>;
