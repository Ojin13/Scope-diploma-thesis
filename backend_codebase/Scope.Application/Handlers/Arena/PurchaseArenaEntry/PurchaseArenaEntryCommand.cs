using MediatR;

namespace Scope.Application.Handlers.Arena.PurchaseArenaEntry;

public record PurchaseArenaEntryCommand : IRequest<PurchaseArenaEntryResult>
{
    public required string IdempotencyKey { get; init; }
    public required int Cost { get; init; }
}
