namespace Scope.Domain.Entities.Inventory;

public class EquippedItem : BaseModel
{
    public required string UserId { get; set; }
    public required EquipmentSlot Slot { get; set; }
    public required string ItemInstanceId { get; set; }
}
