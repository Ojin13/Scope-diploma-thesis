using MediatR;

namespace Scope.Application.Handlers.Images.ConfirmProfilePictureUpload;

public record ConfirmProfilePictureUploadCommand(string Filename)
    : IRequest<ConfirmProfilePictureUploadResult>;
