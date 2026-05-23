using MediatR;

namespace Scope.Application.Handlers.GetAchievementUnlockPercentages;

public record GetAchievementUnlockPercentagesQuery
    : IRequest<GetAchievementUnlockPercentagesResult>;
