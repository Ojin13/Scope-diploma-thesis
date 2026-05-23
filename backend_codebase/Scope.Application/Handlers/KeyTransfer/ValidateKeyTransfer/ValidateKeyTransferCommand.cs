using MediatR;

namespace Scope.Application.Handlers.KeyTransfer.ValidateKeyTransfer;

public record ValidateKeyTransferCommand : IRequest<ValidateKeyTransferResult>
{
    public required string Token { get; init; }
    public required string UserId { get; init; }
}
