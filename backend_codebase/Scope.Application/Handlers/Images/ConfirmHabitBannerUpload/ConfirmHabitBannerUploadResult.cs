namespace Scope.Application.Handlers.Images.ConfirmHabitBannerUpload;

public record ConfirmHabitBannerUploadResult
{
    public required bool Success { get; init; }
    public required string Filename { get; init; }
}
