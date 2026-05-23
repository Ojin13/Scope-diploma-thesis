using MediatR;

namespace Scope.Application.Handlers.UpdatePremadeHabitStats;

public record UpdatePremadeHabitStatsCommand : IRequest<UpdatePremadeHabitStatsResult>
{
    public required List<PremadeHabitEvent> Events { get; init; }
}

public record PremadeHabitEvent
{
    public required string EventId { get; init; }
    public required PremadeHabitEventType EventType { get; init; }
    public required string HabitId { get; init; }
}

public enum PremadeHabitEventType
{
    Added,
    Removed,
}

public record UpdatePremadeHabitStatsResult
{
    public required List<string> SuccessfulIds { get; init; }
}
