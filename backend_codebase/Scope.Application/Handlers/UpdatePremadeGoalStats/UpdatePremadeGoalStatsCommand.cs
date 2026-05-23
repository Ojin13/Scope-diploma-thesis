using MediatR;

namespace Scope.Application.Handlers.UpdatePremadeGoalStats;

public record UpdatePremadeGoalStatsCommand : IRequest<UpdatePremadeGoalStatsResult>
{
    public required List<PremadeGoalEvent> Events { get; init; }
}

public record PremadeGoalEvent
{
    public required string EventId { get; init; }
    public required PremadeGoalEventType EventType { get; init; }
    public required string GoalId { get; init; }
}

public enum PremadeGoalEventType
{
    Added,
    Removed,
}

public record UpdatePremadeGoalStatsResult
{
    public required List<string> SuccessfulIds { get; init; }
}
