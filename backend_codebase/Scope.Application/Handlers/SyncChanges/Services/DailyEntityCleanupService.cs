using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.SyncChanges.Services;

// Hard-deletes stale daily rows (DailyShopItem, AdventureQuest, ArenaFight).
// Runs on every sync so we don't need a background job.
public sealed class DailyEntityCleanupService(
    IUnitOfWork unitOfWork,
    ILogger<DailyEntityCleanupService> logger
)
{
    public static readonly TimeSpan StaleDailyCutoff = TimeSpan.FromDays(7);

    public async Task PurgeStaleDailyRowsAsync(string userId, CancellationToken cancellationToken)
    {
        var cutoff = DateTime.UtcNow - StaleDailyCutoff;

        var deletedShopItems = await unitOfWork.DailyShopItems.HardDeleteOlderThanAsync(
            userId,
            cutoff
        );
        var deletedQuests = await unitOfWork.AdventureQuests.HardDeleteOlderThanAsync(
            userId,
            cutoff
        );
        var deletedArenaFights = await unitOfWork.ArenaFights.HardDeleteOlderThanAsync(
            userId,
            cutoff
        );

        if (deletedShopItems > 0 || deletedQuests > 0 || deletedArenaFights > 0)
        {
            logger.LogInformation(
                "Cleaned up stale daily entities for user {UserId}: {DeletedShopItems} shop items, {DeletedQuests} adventure quests, {DeletedArenaFights} arena fights",
                userId,
                deletedShopItems,
                deletedQuests,
                deletedArenaFights
            );
        }
    }
}
