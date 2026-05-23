using Scope.Domain.Entities.KeyTransfer;

namespace Scope.Api.DTO.KeyTransfer;

public record ValidateKeyTransferResponseDto
{
    public required bool Valid { get; init; }
    public KeyTransferReason? Reason { get; init; }
    public DateTime? ExpiresAt { get; init; }
}
