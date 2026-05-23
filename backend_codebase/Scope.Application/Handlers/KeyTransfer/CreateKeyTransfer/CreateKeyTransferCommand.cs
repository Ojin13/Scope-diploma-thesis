using MediatR;

namespace Scope.Application.Handlers.KeyTransfer.CreateKeyTransfer;

public record CreateKeyTransferCommand : IRequest<CreateKeyTransferResult>
{
    public required string UserId { get; init; }
}
