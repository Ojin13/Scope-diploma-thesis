using Scope.Application.Handlers.UpdatePremadeHabitStats;
using Scope.Domain.Entities.Events;

namespace Scope.Application.Handlers.UploadUserEvents;

public partial class UploadUserEventsCommandHandler
{
    private async Task<List<string>> ProcessPremadeHabitStatsAsync(
        List<UserEventData> events,
        CancellationToken cancellationToken
    )
    {
        return await DeserializeAndProcessEventsAsync<
            PremadeHabitChangeEventData,
            PremadeHabitEvent
        >(
            events,
            UserEventType.PremadeHabitChange,
            data => !string.IsNullOrEmpty(data.HabitId),
            (eventId, data) =>
                new PremadeHabitEvent
                {
                    EventId = eventId,
                    HabitId = data.HabitId,
                    EventType = data.IsAdded
                        ? PremadeHabitEventType.Added
                        : PremadeHabitEventType.Removed,
                },
            async (structuredEvents, ct) =>
                (
                    await mediator.Send(
                        new UpdatePremadeHabitStatsCommand { Events = structuredEvents },
                        ct
                    )
                ).SuccessfulIds,
            "premade habit change",
            cancellationToken
        );
    }
}
