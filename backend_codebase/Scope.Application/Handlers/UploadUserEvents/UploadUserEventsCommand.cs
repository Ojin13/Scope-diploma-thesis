using MediatR;
using Scope.Domain.Entities.Events;

namespace Scope.Application.Handlers.UploadUserEvents;

public record UploadUserEventsCommand : IRequest<UploadUserEventsResult>
{
    public required string UserId { get; init; }
    public required List<UserEventData> Events { get; init; }
}

public record UserEventData
{
    public required string Id { get; init; }
    public required UserEventType EventType { get; init; }
    public required string EventData { get; init; }
    public required DateTime CreatedAt { get; init; }
}

public record UploadUserEventsResult
{
    public required List<string> ConfirmedIds { get; init; }
}
