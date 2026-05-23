using Scope.Domain.Entities.Inventory;
using Scope.Infrastructure.Entities.Users;

namespace Scope.Infrastructure.Entities.Inventory;

public class EquippedItemEntity : BaseEntity
{
    public required string UserId { get; set; }

    public required EquipmentSlot Slot { get; set; }

    public required string ItemInstanceId { get; set; }

    // Navigation properties
    public virtual UserEntity? User { get; set; }
    public virtual ItemInstanceEntity? ItemInstance { get; set; }
}
