using MediatR;

namespace Scope.Application.Handlers.Images.ConfirmHabitBannerUpload;

public record ConfirmHabitBannerUploadCommand(string PremadeHabitId, string Filename)
    : IRequest<ConfirmHabitBannerUploadResult>;
