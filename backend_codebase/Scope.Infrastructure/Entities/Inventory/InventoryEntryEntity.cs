using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Inventory;

public class InventoryEntryEntity : BaseEntity
{
    public required string UserId { get; set; }
    public required string ItemId { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual ItemInstanceEntity? Item { get; set; }
}
