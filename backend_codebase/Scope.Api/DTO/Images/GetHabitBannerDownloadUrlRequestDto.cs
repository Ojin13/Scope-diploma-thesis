namespace Scope.Api.DTO.Images;

public record GetHabitBannerDownloadUrlRequestDto
{
    public required string HabitId { get; init; }

    public required string Filename { get; init; }
}
