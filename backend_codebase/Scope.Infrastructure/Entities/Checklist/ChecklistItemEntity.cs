using Scope.Domain.Entities.Checklist;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Checklist;

public class ChecklistItemEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required ChecklistItemType ItemType { get; set; }
    public required bool IsCompleted { get; set; }
    public DateTime? CompletedAtUtc { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
}
