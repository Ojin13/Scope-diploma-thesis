using MediatR;

namespace Scope.Application.Handlers.Images.UploadHabitBanner;

public record UploadHabitBannerCommand(string HabitId, string ContentType)
    : IRequest<UploadHabitBannerResult>;
