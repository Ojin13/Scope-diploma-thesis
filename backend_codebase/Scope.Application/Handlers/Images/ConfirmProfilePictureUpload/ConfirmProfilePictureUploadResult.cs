namespace Scope.Application.Handlers.Images.ConfirmProfilePictureUpload;

public record ConfirmProfilePictureUploadResult
{
    public required bool Success { get; init; }
    public required string Filename { get; init; }
}
