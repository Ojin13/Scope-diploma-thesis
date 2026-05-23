namespace Scope.Domain.Entities.KeyTransfer;

public class KeyTransferSession : BaseModel
{
    public required string Token { get; set; }
    public required string UserId { get; set; }
    public required KeyTransferStatus Status { get; set; }
    public required DateTime ExpiresAt { get; set; }
    public DateTime? CompletedAt { get; set; }
}
