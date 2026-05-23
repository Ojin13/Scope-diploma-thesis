using MediatR;

namespace Scope.Application.Handlers.Images.GetWishlistItemImageDownloadUrl;

public record GetWishlistItemImageDownloadUrlCommand(string UserId, string Filename)
    : IRequest<GetWishlistItemImageDownloadUrlResult>;
