namespace Scope.Domain.Entities.Inventory;

public class InventoryEntry : BaseModel
{
    public required string UserId { get; set; }
    public required string ItemId { get; set; }
}
