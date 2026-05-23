namespace Scope.Domain.Entities.Inventory;

public class WishlistItem : BaseModel
{
    public required string UserId { get; set; }
    public required string Name { get; set; }
    public string? Description { get; set; }
    public string? ImageFilename { get; set; }
    public required int SilverPrice { get; set; }
    public WishlistItemStatus Status { get; set; }
    public DateTime? PurchasedAt { get; set; }
}
