using MediatR;

namespace Scope.Application.Handlers.KeyTransfer.CompleteKeyTransfer;

public record CompleteKeyTransferCommand : IRequest<CompleteKeyTransferResult>
{
    public required string Token { get; init; }
    public required string UserId { get; init; }
}
