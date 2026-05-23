using MediatR;

namespace Scope.Application.Handlers.Users.UpdateEncryptedEncryptionKey;

public record UpdateEncryptedEncryptionKeyCommand : IRequest<UpdateEncryptedEncryptionKeyResult>
{
    public required string UserId { get; init; }
    public required string EncryptedEncryptionKey { get; init; }
}
