using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.UpdatePremadeGoalStats;

public class UpdatePremadeGoalStatsCommandHandler(
    IUnitOfWork unitOfWork,
    ILogger<UpdatePremadeGoalStatsCommandHandler> logger
) : IRequestHandler<UpdatePremadeGoalStatsCommand, UpdatePremadeGoalStatsResult>
{
    public async Task<UpdatePremadeGoalStatsResult> Handle(
        UpdatePremadeGoalStatsCommand request,
        CancellationToken cancellationToken
    )
    {
        var successfulIds = new List<string>();
        var goalChanges = new Dictionary<string, int>();

        foreach (var goalEvent in request.Events)
        {
            try
            {
                if (string.IsNullOrEmpty(goalEvent.GoalId))
                {
                    logger.LogWarning(
                        "Missing GoalId for premade goal event. EventId: {EventId}",
                        goalEvent.EventId
                    );
                    continue;
                }

                if (!goalChanges.ContainsKey(goalEvent.GoalId))
                {
                    goalChanges[goalEvent.GoalId] = 0;
                }

                switch (goalEvent.EventType)
                {
                    case PremadeGoalEventType.Added:
                        goalChanges[goalEvent.GoalId]++;
                        successfulIds.Add(goalEvent.EventId);
                        break;
                    case PremadeGoalEventType.Removed:
                        goalChanges[goalEvent.GoalId]--;
                        successfulIds.Add(goalEvent.EventId);
                        break;
                }
            }
            catch (Exception ex)
            {
                logger.LogError(
                    ex,
                    "Failed to process premade goal event. EventId: {EventId}, GoalId: {GoalId}",
                    goalEvent.EventId,
                    goalEvent.GoalId
                );
            }
        }

        var changesWithEffect = goalChanges
            .Where(kv => kv.Value != 0)
            .ToDictionary(kv => kv.Key, kv => kv.Value);

        if (changesWithEffect.Any())
        {
            try
            {
                await unitOfWork.PremadeGoals.UpdateNumberOfUsersAsync(changesWithEffect);
            }
            catch (Exception ex)
            {
                logger.LogError(
                    ex,
                    "Failed to update premade goal stats. Affected goal IDs: {GoalIds}",
                    string.Join(", ", changesWithEffect.Keys)
                );
            }
        }

        return new UpdatePremadeGoalStatsResult { SuccessfulIds = successfulIds };
    }
}
