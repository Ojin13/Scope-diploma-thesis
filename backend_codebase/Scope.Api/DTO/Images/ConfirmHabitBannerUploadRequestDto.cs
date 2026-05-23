namespace Scope.Api.DTO.Images;

public record ConfirmHabitBannerUploadRequestDto
{
    public required string PremadeHabitId { get; init; }
    public required string Filename { get; init; }
}
