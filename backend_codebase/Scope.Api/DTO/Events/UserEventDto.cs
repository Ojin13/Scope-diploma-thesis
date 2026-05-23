using Scope.Domain.Entities.Events;

namespace Scope.Api.DTO.Events;

public record UserEventDto
{
    public required string Id { get; init; }
    public required UserEventType EventType { get; init; }
    public required string EventData { get; init; }
    public required DateTime CreatedAt { get; init; }
}
