using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Domain.Services;

namespace Scope.Application.Handlers.Leaderboard.GetLeaderboardPage;

public class GetLeaderboardPageQueryHandler(
    IUnitOfWork unitOfWork,
    ILogger<GetLeaderboardPageQueryHandler> logger
) : IRequestHandler<GetLeaderboardPageQuery, GetLeaderboardPageResult>
{
    public async Task<GetLeaderboardPageResult> Handle(
        GetLeaderboardPageQuery request,
        CancellationToken cancellationToken
    )
    {
        var users = await unitOfWork.Users.GetLeaderboardPageAsync(request.Offset, request.Limit);

        var totalCount = await unitOfWork.Users.GetNonAnonymousUserCountAsync();

        var entries = users
            .Select(
                (user, index) =>
                    new LeaderboardEntryItem
                    {
                        Id = user.Id,
                        UserName = user.UserName,
                        Rank = request.Offset + index + 1,
                        ExpAmount = user.ExpAmount,
                        Level = ExperienceService.CalculateLevelFromExperience(user.ExpAmount),
                        AvatarClass = user.AvatarClass,
                        ProfilePictureFilename = user.ProfilePictureFilename,
                        Armor = user.Armor,
                        Strength = user.Strength,
                        Intelligence = user.Intelligence,
                        Speed = user.Speed,
                        Luck = user.Luck,
                        Vitality = user.Vitality,
                        CreatedAt = user.CreatedAt,
                    }
            )
            .ToList();

        logger.LogInformation(
            "Retrieved leaderboard page (offset: {Offset}, limit: {Limit}, returned: {Count})",
            request.Offset,
            request.Limit,
            entries.Count
        );

        return new GetLeaderboardPageResult { Entries = entries, TotalCount = totalCount };
    }
}
