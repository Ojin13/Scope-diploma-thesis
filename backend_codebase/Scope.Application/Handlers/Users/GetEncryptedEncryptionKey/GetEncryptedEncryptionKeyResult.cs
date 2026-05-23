namespace Scope.Application.Handlers.Users.GetEncryptedEncryptionKey;

public record GetEncryptedEncryptionKeyResult
{
    public required string EncryptedEncryptionKey { get; init; }
}
