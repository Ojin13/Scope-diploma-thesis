namespace Scope.Api.DTO.Images;

public record ConfirmProfilePictureUploadRequestDto
{
    public required string Filename { get; init; }
}
