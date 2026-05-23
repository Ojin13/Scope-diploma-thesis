namespace Scope.Api.DTO.Users;

public record GetEncryptedEncryptionKeyResponseDto
{
    public required string EncryptedEncryptionKey { get; init; }
}
