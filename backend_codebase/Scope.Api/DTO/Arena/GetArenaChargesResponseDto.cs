namespace Scope.Api.DTO.Arena;

public record GetArenaChargesResponseDto
{
    public required ArenaChargesDto Charges { get; init; }
}
