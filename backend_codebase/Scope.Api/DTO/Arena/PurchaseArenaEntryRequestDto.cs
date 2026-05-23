namespace Scope.Api.DTO.Arena;

public record PurchaseArenaEntryRequestDto
{
    public required string IdempotencyKey { get; init; }
    public required int Cost { get; init; }
}
