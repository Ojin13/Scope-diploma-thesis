using Microsoft.Extensions.Logging;
using Scope.Application.Handlers.ProcessGrantReward;
using Scope.Domain.Entities.Events;
using Scope.Domain.Entities.Users;

namespace Scope.Application.Handlers.UploadUserEvents;

public partial class UploadUserEventsCommandHandler
{
    private async Task<List<string>> ProcessGrantRewardEventsAsync(
        List<UserEventData> events,
        User user,
        CancellationToken cancellationToken
    )
    {
        var filtered = events.Where(e => e.EventType == UserEventType.GrantReward).ToList();
        var structuredEvents = new List<GrantRewardEvent>();

        foreach (var userEvent in filtered)
        {
            try
            {
                var data = System.Text.Json.JsonSerializer.Deserialize<GrantRewardEventData>(
                    userEvent.EventData,
                    JsonOptions
                );

                if (
                    data == null
                    || (data.GoldAmount == 0 && data.ExpAmount == 0 && data.SilverAmount == 0)
                )
                {
                    logger.LogWarning(
                        "Failed to deserialize grant reward event or all amounts are zero. EventId: {EventId}, EventData: {EventData}",
                        userEvent.Id,
                        userEvent.EventData
                    );
                    continue;
                }

                structuredEvents.Add(
                    new GrantRewardEvent
                    {
                        EventId = userEvent.Id,
                        GoldAmount = data.GoldAmount,
                        ExpAmount = data.ExpAmount,
                        SilverAmount = data.SilverAmount,
                        Reason = data.Reason,
                        OccurredAt = data.OccurredAt,
                        IdempotencyKey = data.IdempotencyKey,
                    }
                );
            }
            catch (Exception ex)
            {
                logger.LogError(
                    ex,
                    "Failed to deserialize grant reward event. EventId: {EventId}, EventData: {EventData}",
                    userEvent.Id,
                    userEvent.EventData
                );
            }
        }

        if (!structuredEvents.Any())
        {
            return new List<string>();
        }

        var result = await mediator.Send(
            new ProcessGrantRewardCommand
            {
                UserId = user.Id,
                Events = structuredEvents,
                User = user,
            },
            cancellationToken
        );

        return result.SuccessfulIds;
    }
}
