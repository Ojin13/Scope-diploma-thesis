using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.GetAchievementUnlockPercentages;

public class GetAchievementUnlockPercentagesQueryHandler(
    IUnitOfWork unitOfWork,
    ILogger<GetAchievementUnlockPercentagesQueryHandler> logger
) : IRequestHandler<GetAchievementUnlockPercentagesQuery, GetAchievementUnlockPercentagesResult>
{
    public async Task<GetAchievementUnlockPercentagesResult> Handle(
        GetAchievementUnlockPercentagesQuery request,
        CancellationToken cancellationToken
    )
    {
        var unlockCounts = await unitOfWork.UserAchievements.GetUnlockCountsAsync();

        // Get total non-deleted user count for percentage calculation
        var allUsers = await unitOfWork.Users.GetAllAsync();
        var totalUsers = allUsers.Count(u => !u.IsDeleted);

        if (totalUsers == 0)
        {
            logger.LogInformation("No users found, returning empty unlock percentages");
            return new GetAchievementUnlockPercentagesResult { Percentages = [] };
        }

        var percentages = unlockCounts
            .Select(kvp => new AchievementUnlockPercentageItem
            {
                AchievementDefinitionId = kvp.Key,
                UnlockPercentage = Math.Round((double)kvp.Value / totalUsers * 100, 1),
            })
            .ToList();

        return new GetAchievementUnlockPercentagesResult { Percentages = percentages };
    }
}
