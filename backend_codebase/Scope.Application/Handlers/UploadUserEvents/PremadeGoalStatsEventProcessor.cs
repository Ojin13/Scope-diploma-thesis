using Scope.Application.Handlers.UpdatePremadeGoalStats;
using Scope.Domain.Entities.Events;

namespace Scope.Application.Handlers.UploadUserEvents;

public partial class UploadUserEventsCommandHandler
{
    private async Task<List<string>> ProcessPremadeGoalStatsAsync(
        List<UserEventData> events,
        CancellationToken cancellationToken
    )
    {
        return await DeserializeAndProcessEventsAsync<PremadeGoalChangeEventData, PremadeGoalEvent>(
            events,
            UserEventType.PremadeGoalChange,
            data => !string.IsNullOrEmpty(data.GoalId),
            (eventId, data) =>
                new PremadeGoalEvent
                {
                    EventId = eventId,
                    GoalId = data.GoalId,
                    EventType = data.IsAdded
                        ? PremadeGoalEventType.Added
                        : PremadeGoalEventType.Removed,
                },
            async (structuredEvents, ct) =>
                (
                    await mediator.Send(
                        new UpdatePremadeGoalStatsCommand { Events = structuredEvents },
                        ct
                    )
                ).SuccessfulIds,
            "premade goal change",
            cancellationToken
        );
    }
}
