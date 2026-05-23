using MediatR;

namespace Scope.Application.Handlers.ArchivePublishedHabit;

public record ArchivePublishedHabitCommand : IRequest<ArchivePublishedHabitResult>
{
    public required string UserId { get; init; }
    public required string PremadeHabitId { get; init; }
}

public record ArchivePublishedHabitResult;
