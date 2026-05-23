using MediatR;

namespace Scope.Application.Handlers.Images.GetHabitBannerDownloadUrl;

public record GetHabitBannerDownloadUrlCommand(string HabitId, string Filename)
    : IRequest<GetHabitBannerDownloadUrlResult>;
