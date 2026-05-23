namespace Scope.Api.DTO.KeyTransfer;

public record CreateKeyTransferResponseDto
{
    public required string Token { get; init; }
    public required DateTime ExpiresAt { get; init; }
}
