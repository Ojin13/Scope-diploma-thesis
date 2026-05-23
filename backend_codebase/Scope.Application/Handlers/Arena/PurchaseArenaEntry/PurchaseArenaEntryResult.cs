using Scope.Application.Handlers.Arena.GetArenaCharges;

namespace Scope.Application.Handlers.Arena.PurchaseArenaEntry;

public record PurchaseArenaEntryResult
{
    public required int GoldAmount { get; init; }
    public required int SilverAmount { get; init; }
    public required GetArenaChargesResult Charges { get; init; }
}
