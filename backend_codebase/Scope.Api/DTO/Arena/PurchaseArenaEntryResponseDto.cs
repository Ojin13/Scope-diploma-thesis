namespace Scope.Api.DTO.Arena;

public record PurchaseArenaEntryResponseDto
{
    public required int GoldAmount { get; init; }
    public required int SilverAmount { get; init; }
    public required ArenaChargesDto Charges { get; init; }
}
