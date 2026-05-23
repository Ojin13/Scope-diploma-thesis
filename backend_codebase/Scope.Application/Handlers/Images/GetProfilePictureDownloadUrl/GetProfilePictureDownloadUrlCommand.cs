using MediatR;

namespace Scope.Application.Handlers.Images.GetProfilePictureDownloadUrl;

public record GetProfilePictureDownloadUrlCommand(string UserId, string Filename)
    : IRequest<GetProfilePictureDownloadUrlResult>;
