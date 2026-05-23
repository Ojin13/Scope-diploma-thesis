namespace Scope.Api.DTO.Users;

public record UpdateEncryptedEncryptionKeyRequestDto
{
    public required string EncryptedEncryptionKey { get; init; }
}
