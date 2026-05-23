namespace Scope.Api.DTO.Events;

public record UploadUserEventsResponseDto
{
    public required List<string> ConfirmedIds { get; init; }
}
