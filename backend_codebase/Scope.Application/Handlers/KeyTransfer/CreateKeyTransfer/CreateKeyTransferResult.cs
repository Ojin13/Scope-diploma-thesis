namespace Scope.Application.Handlers.KeyTransfer.CreateKeyTransfer;

public record CreateKeyTransferResult
{
    public required string Token { get; init; }
    public required DateTime ExpiresAt { get; init; }
}
