using MediatR;
using Microsoft.Extensions.Logging;
using Scope.Application.Repositories;

namespace Scope.Application.Handlers.UpdatePremadeHabitStats;

public class UpdatePremadeHabitStatsCommandHandler(
    IUnitOfWork unitOfWork,
    ILogger<UpdatePremadeHabitStatsCommandHandler> logger
) : IRequestHandler<UpdatePremadeHabitStatsCommand, UpdatePremadeHabitStatsResult>
{
    public async Task<UpdatePremadeHabitStatsResult> Handle(
        UpdatePremadeHabitStatsCommand request,
        CancellationToken cancellationToken
    )
    {
        var successfulIds = new List<string>();
        var habitChanges = new Dictionary<string, int>();

        foreach (var habitEvent in request.Events)
        {
            try
            {
                if (string.IsNullOrEmpty(habitEvent.HabitId))
                {
                    logger.LogWarning(
                        "Missing HabitId for premade habit event. EventId: {EventId}",
                        habitEvent.EventId
                    );
                    continue;
                }

                if (!habitChanges.ContainsKey(habitEvent.HabitId))
                {
                    habitChanges[habitEvent.HabitId] = 0;
                }

                switch (habitEvent.EventType)
                {
                    case PremadeHabitEventType.Added:
                        habitChanges[habitEvent.HabitId]++;
                        successfulIds.Add(habitEvent.EventId);
                        break;
                    case PremadeHabitEventType.Removed:
                        habitChanges[habitEvent.HabitId]--;
                        successfulIds.Add(habitEvent.EventId);
                        break;
                }
            }
            catch (Exception ex)
            {
                // Log the error but do not fail the whole batch.
                logger.LogError(
                    ex,
                    "Failed to process premade habit event. EventId: {EventId}, HabitId: {HabitId}",
                    habitEvent.EventId,
                    habitEvent.HabitId
                );
            }
        }

        var changesWithEffect = habitChanges
            .Where(kv => kv.Value != 0)
            .ToDictionary(kv => kv.Key, kv => kv.Value);

        if (changesWithEffect.Any())
        {
            try
            {
                await unitOfWork.PremadeHabits.UpdateNumberOfUsersAsync(changesWithEffect);
            }
            catch (Exception ex)
            {
                // Log the error but do not fail the whole batch.
                logger.LogError(
                    ex,
                    "Failed to update premade habit stats. Affected habit IDs: {HabitIds}",
                    string.Join(", ", changesWithEffect.Keys)
                );
            }
        }

        return new UpdatePremadeHabitStatsResult { SuccessfulIds = successfulIds };
    }
}
