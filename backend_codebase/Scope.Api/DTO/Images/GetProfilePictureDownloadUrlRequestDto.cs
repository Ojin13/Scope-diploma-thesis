namespace Scope.Api.DTO.Images;

public record GetProfilePictureDownloadUrlRequestDto
{
    public required string UserId { get; init; }

    public required string Filename { get; init; }
}
