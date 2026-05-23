using MediatR;

namespace Scope.Application.Handlers.Users.GetEncryptedEncryptionKey;

public record GetEncryptedEncryptionKeyQuery : IRequest<GetEncryptedEncryptionKeyResult>
{
    public required string UserId { get; init; }
}
