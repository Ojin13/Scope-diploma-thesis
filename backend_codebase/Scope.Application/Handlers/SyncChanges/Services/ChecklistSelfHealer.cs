using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;
using Scope.Domain.Entities.Checklist;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.SyncChanges.Services;

public sealed class ChecklistSelfHealer(IUnitOfWork unitOfWork, ILogger<ChecklistSelfHealer> logger)
{
    public async Task<SelfHealResult> MaybeHealAsync(
        string userId,
        CancellationToken cancellationToken
    )
    {
        var user = await unitOfWork.Users.GetByIdAsync(userId);
        if (user == null || user.HasCompletedChecklist)
        {
            return new SelfHealResult(user, SelfHealed: false);
        }

        var totalTypeCount = Enum.GetValues<ChecklistItemType>().Length;
        var completedTypeCount = await unitOfWork.ChecklistItems.CountDistinctCompletedTypesAsync(
            userId,
            cancellationToken
        );

        if (completedTypeCount < totalTypeCount)
        {
            return new SelfHealResult(user, SelfHealed: false);
        }

        user.HasCompletedChecklist = true;
        user.UpdatedAt = DateTime.UtcNow;
        await unitOfWork.Users.UpdateRangeAsync([user]);

        logger.LogInformation(
            "Self-healed HasCompletedChecklist=true for user {UserId} (observed {CompletedCount}/{TotalCount} checklist types completed)",
            userId,
            completedTypeCount,
            totalTypeCount
        );

        return new SelfHealResult(user, SelfHealed: true);
    }
}

public sealed record SelfHealResult(User? User, bool SelfHealed);
