using MediatR;

namespace Scope.Application.Handlers.Images.ConfirmWishlistItemImageUpload;

public record ConfirmWishlistItemImageUploadCommand(string WishlistItemId, string Filename)
    : IRequest<ConfirmWishlistItemImageUploadResult>;
