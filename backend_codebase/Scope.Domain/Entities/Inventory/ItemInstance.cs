namespace Scope.Domain.Entities.Inventory;

public class ItemInstance : BaseModel
{
    public required string UserId { get; set; }
    public required string Name { get; set; }
    public required string Description { get; set; }
    public required string ImagePath { get; set; }
    public string? ImageUrl { get; set; }
    public ItemType ItemType { get; set; }
    public required string BaseStats { get; set; }
    public required string BonusStats { get; set; }
    public required int BuyPrice { get; set; }
    public required int ItemLevel { get; set; }
    public ItemRarity Rarity { get; set; }
}
