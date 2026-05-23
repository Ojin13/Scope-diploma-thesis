namespace Scope.Api.DTO.Images;

public record ConfirmProfilePictureUploadResponseDto
{
    public required bool Success { get; init; }

    public required string Filename { get; init; }
}
