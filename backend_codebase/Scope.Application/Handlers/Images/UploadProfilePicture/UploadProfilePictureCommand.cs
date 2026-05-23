using MediatR;

namespace Scope.Application.Handlers.Images.UploadProfilePicture;

public record UploadProfilePictureCommand(string ContentType)
    : IRequest<UploadProfilePictureResult>;
