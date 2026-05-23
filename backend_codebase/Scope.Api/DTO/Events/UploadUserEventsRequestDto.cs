namespace Scope.Api.DTO.Events;

public record UploadUserEventsRequestDto
{
    public required List<UserEventDto> Events { get; init; }
}
