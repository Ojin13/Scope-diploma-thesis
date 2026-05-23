using Scope.Domain.Entities.KeyTransfer;

namespace Scope.Application.Handlers.KeyTransfer.ValidateKeyTransfer;

public record ValidateKeyTransferResult
{
    public required bool Valid { get; init; }
    public KeyTransferReason? Reason { get; init; }
    public DateTime? ExpiresAt { get; init; }
}
