using Scope.Domain.Entities.KeyTransfer;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.KeyTransfer;

public class KeyTransferSessionEntity : BaseEntity
{
    public required string Token { get; set; }

    public required string UserId { get; set; }

    public required KeyTransferStatus Status { get; set; }

    public required DateTime ExpiresAt { get; set; }

    public DateTime? CompletedAt { get; set; }

    // Navigation property
    public virtual UserEntity? User { get; set; }
}
